# == completion ==

{{if .posix}}
if [[ -d ~/.local/share/zsh/site-functions ]]; then
    fpath=(~/.local/share/zsh/site-functions $fpath)
fi
{{end}}

{{if .mac}}
# HOMEBREW_PREFIX は sh.d/01-export_mac.sh で設定する
for _brew_fpath in "${HOMEBREW_PREFIX}/share/zsh-completions" "${HOMEBREW_PREFIX}/share/zsh/site-functions"; do
    if [[ -d $_brew_fpath ]]; then
        fpath=($_brew_fpath $fpath)
    fi
done
unset _brew_fpath
{{end}}

# zsh-completions は compinit より前に fpath に足す（zsh 自体の補完を優先するので後ろに足す）
if [[ -d "{{.dotfiles}}/submodules/zsh-completions/src" ]]; then
    fpath+=("{{.dotfiles}}/submodules/zsh-completions/src")
fi

autoload -Uz compinit

compinit

zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'
zstyle ':completion:*' group-name ''
zstyle ':completion:*:descriptions' format '%F{{"{"}}{{.color}}{{"}"}}Completing %B%d%b%f'
zstyle ':completion:*:default' menu select=1  # 補完候補のカーソル選択を有効に

# 補完候補の色づけ（mac では coreutils を入れたときだけ dircolors がある）
if (( $+commands[dircolors] )); then
    eval "$(dircolors -b)"
fi

zstyle ':completion:*:default' list-colors ${(s.:.)LS_COLORS}
