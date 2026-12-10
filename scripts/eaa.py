#!/usr/bin/env python3
"""eaa: East Asian Ambiguous の文字の幅を、libc の wcwidth で調べて出力する。

Unicode の East Asian Width が A（Ambiguous）の文字は、環境によって半角幅にも全角幅にも
なる。端末エミュレーターや tmux、シェルの多くは libc の wcwidth で幅を決めるので、この
スクリプトは A の文字それぞれについて wcwidth が返す幅を調べ、同じ幅が続く範囲にまとめて
出力する。

出力の形式:

- -j/--json（デフォルト）: 調べた環境と、範囲ごとの幅。wcwidth が -1（表示できない文字）を
  返した範囲もそのまま出す。
- -e/--emacs: Emacs の char-width-table を wcwidth に合わせる Emacs Lisp。言語環境を設定した
  後で読み込む。日本語などの言語環境は、曖昧幅の文字を全角幅にする文字幅表を重ねるので、
  それを外して基本の表の上に重ねる。Emacs 30 の cjk-ambiguous-chars-are-wide は使わない。
  Emacs の一覧には ※ ○ ¤ · などが入っておらず、nil にしても日本語環境ではこれらが全角幅
  のまま残るため。wcwidth が -1 の文字は Emacs の幅のままにする。

Unicode の版は Python の unicodedata（unicodedata.unidata_version）で、幅は libc とロケール
で決まる。glibc の UTF-8 ロケールはどれも同じ幅の表を使う。
"""

from __future__ import annotations

import argparse
import ctypes
import ctypes.util
import json
import locale
import os
import platform
import sys
import unicodedata
from collections.abc import Callable
from pathlib import Path

UTF8_LOCALES = ("C.UTF-8", "en_US.UTF-8", "ja_JP.UTF-8", "UTF-8")
# (最初のコードポイント, 最後のコードポイント, 幅)
Range = tuple[int, int, int]


def libc_name() -> str:
    try:
        glibc = os.confstr("CS_GNU_LIBC_VERSION")
    except (ValueError, OSError):
        glibc = None
    if glibc:
        return glibc
    if sys.platform == "darwin":
        return f"macOS {platform.mac_ver()[0]} libc"
    name, version = platform.libc_ver()
    return f"{name} {version}".strip() or "unknown libc"


def load_wcwidth(locale_name: str | None) -> tuple[str, Callable[[int], int]]:
    """ロケールを設定し、その名前と、コードポイントを受け取る wcwidth を返す。"""
    if ctypes.sizeof(ctypes.c_wchar) < 4:
        sys.exit("eaa: wchar_t が 32 ビットの環境でしか動かない")
    candidates = (locale_name,) if locale_name else UTF8_LOCALES
    for name in candidates:
        try:
            locale.setlocale(locale.LC_CTYPE, name)
            break
        except locale.Error:
            continue
    else:
        sys.exit(f"eaa: ロケールを設定できない（{', '.join(candidates)}）")
    libc = ctypes.CDLL(ctypes.util.find_library("c"))
    libc.wcwidth.argtypes = [ctypes.c_wchar]
    libc.wcwidth.restype = ctypes.c_int
    return name, lambda c: libc.wcwidth(chr(c))


def ambiguous_ranges(wcwidth: Callable[[int], int]) -> list[Range]:
    ranges: list[list[int]] = []
    for c in range(0x110000):
        if 0xD800 <= c <= 0xDFFF or unicodedata.east_asian_width(chr(c)) != "A":
            continue
        width = wcwidth(c)
        if ranges and c == ranges[-1][1] + 1 and width == ranges[-1][2]:
            ranges[-1][1] = c
        else:
            ranges.append([c, c, width])
    return [(a, b, w) for a, b, w in ranges]


def render_json(meta: dict[str, str], ranges: list[Range]) -> str:
    lines = ["{"]
    lines += [
        f"  {json.dumps(k)}: {json.dumps(v, ensure_ascii=False)},"
        for k, v in meta.items()
    ]
    lines.append('  "ranges": [')
    items = [json.dumps({"first": a, "last": b, "width": w}) for a, b, w in ranges]
    lines += [f"    {item}," for item in items[:-1]] + [
        f"    {item}" for item in items[-1:]
    ]
    lines += ["  ]", "}"]
    return "\n".join(lines) + "\n"


def render_emacs(meta: dict[str, str], ranges: list[Range]) -> str:
    by_width: dict[int, list[str]] = {}
    for a, b, w in ranges:
        if w >= 0:
            by_width.setdefault(w, []).append(f"(#x{a:04X} . #x{b:04X})")
    groups = []
    for width, items in sorted(by_width.items()):
        rows = ["     " + " ".join(items[i : i + 3]) for i in range(0, len(items), 3)]
        groups.append(f"({width}\n" + "\n".join(rows) + ")")
    origin = "、".join(
        [f"Unicode {meta['unicode_version']}", meta["libc"], meta["locale"]]
    )
    return f"""\
;;; East Asian Ambiguous の文字の幅を、libc の wcwidth に合わせる設定
;;; scripts/eaa.py --emacs で生成（{origin}）。
;;; 言語環境を設定した後で読み込む。

(defconst east-asian-ambiguous-widths
  '({"\n    ".join(groups)})
  "East Asian Ambiguous の文字の幅。各要素は (幅 範囲...)。")

;; 言語環境が重ねた文字幅表を外して、基本の表の上に重ねる
(while (char-table-parent char-width-table)
  (setq char-width-table (char-table-parent char-width-table)))
(let ((table (make-char-table nil)))
  (dolist (entry east-asian-ambiguous-widths)
    (dolist (range (cdr entry))
      (set-char-table-range table range (car entry))))
  (optimize-char-table table)
  (set-char-table-parent table char-width-table)
  (setq char-width-table table))
"""


def main() -> int:
    parser = argparse.ArgumentParser(
        description="East Asian Ambiguous の文字の幅を、libc の wcwidth で調べて出力する。"
    )
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument(
        "-j",
        "--json",
        dest="render",
        action="store_const",
        const=render_json,
        help="JSON で出力する（デフォルト）",
    )
    mode.add_argument(
        "-e",
        "--emacs",
        dest="render",
        action="store_const",
        const=render_emacs,
        help="Emacs Lisp で出力する",
    )
    parser.set_defaults(render=render_json)
    parser.add_argument(
        "-o",
        "--output",
        type=Path,
        help="出力先のファイル（デフォルト: 標準出力）",
    )
    parser.add_argument(
        "--locale",
        help=f"wcwidth に使うロケール（デフォルト: {', '.join(UTF8_LOCALES)} のうち最初にあるもの）",
    )
    parser.add_argument(
        "--check",
        action="store_true",
        help="書き換えずに、-o のファイルが最新かどうかだけを調べる（古ければ終了コード 1）",
    )
    args = parser.parse_args()
    if args.check and args.output is None:
        parser.error("--check には -o が要る")

    locale_name, wcwidth = load_wcwidth(args.locale)
    meta = {
        "east_asian_width": "A",
        "unicode_version": unicodedata.unidata_version,
        "libc": libc_name(),
        "locale": locale_name,
    }
    ranges = ambiguous_ranges(wcwidth)
    text = args.render(meta, ranges)

    if args.output is None:
        sys.stdout.write(text)
        return 0
    current = args.output.read_text(encoding="utf-8") if args.output.exists() else None
    if args.check:
        if current == text:
            return 0
        print(f"{args.output}: 古い", file=sys.stderr)
        return 1
    if current != text:
        args.output.write_text(text, encoding="utf-8")
    return 0


if __name__ == "__main__":
    sys.exit(main())
