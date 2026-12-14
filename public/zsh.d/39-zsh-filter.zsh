# == filter ==

# 最近ナウイpecoを試してみたメモ | Futurismo
# https://futurismo.biz/archives/2514/

function filter-find-file () {
    # -o: エディタの標準入力を端末にする
    command ls | $FILTER | xargs -o ${=EDITOR}
    zle reset-prompt
}

zle -N filter-find-file

bindkey '^x^f' filter-find-file

function filter-select-history() {
    local selected
    selected=$(fc -lnr 1 | awk '!seen[$0]++' | "$FILTER" --query "$LBUFFER" --no-sort)
    # キャンセルしたとき（出力が空）は、入力中のコマンドラインを残す
    if [[ -n $selected ]]; then
        BUFFER=$selected
        CURSOR=${#BUFFER}
    fi
    zle redisplay
}

zle -N filter-select-history

bindkey '^r' filter-select-history

# fzf 0.48 からは、Ctrl-R（履歴）と Ctrl-T（ファイル）を fzf のキーバインドに任せる。複数行のコマンドも
# そのまま戻る。sk を使う環境と古い fzf では、上の filter-select-history のまま
if [[ ${FILTER:t} == fzf(|-tmux) ]] && _fzf_zsh=$(fzf --zsh 2>/dev/null); then
    [[ ${FILTER:t} == fzf-tmux ]] && FZF_TMUX=1
    # Alt-C（cd）は割り当てない（M-c は capitalize-word のまま。cd 先は cdf で選ぶ）
    FZF_ALT_C_COMMAND=''
    eval "$_fzf_zsh"
fi
unset _fzf_zsh
