# extract

function extract() {
    case "$1" in
        *.tar.gz|*.tgz|*.tar.bz2|*.tbz|*.tbz2|*.tar.xz|*.txz|*.tar.zst|*.tzst)
            # tar は圧縮形式を自分で判別する
            tar xvf "$1" ;;
        *.zip)
            unzip "$1" ;;
        *.7z)
            # Homebrew の sevenzip は 7zz、Linux の 7zip や p7zip は 7z
            local cmd
            for cmd in 7zz 7z 7za; do
                if (( $+commands[$cmd] )); then
                    "$cmd" x "$1"
                    return
                fi
            done
            print -u2 -- 'extract: 7-Zip（7zz、7z、7za）が見つからない'
            return 1 ;;
        *)
            print -u2 -- "extract: 対応していない形式: $1"
            return 1 ;;
    esac
}

alias -s {gz,tgz,bz2,tbz,tbz2,xz,txz,zst,tzst,zip,7z}=extract

# mkcd

function mkcd() {
    mkdir -p "$1" && cd "$1"
}
