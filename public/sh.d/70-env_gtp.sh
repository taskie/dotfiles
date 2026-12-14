{{if .tfenv}}
export PATH="${HOME}/.tfenv/bin:${PATH}"
{{end}}

{{if .phpenv}}
export PATH="${HOME}/.phpenv/bin:${PATH}"
eval "$(phpenv init -)"
{{end}}

{{if .rbenv}}
export PATH="${HOME}/.rbenv/bin:${PATH}"
eval "$(rbenv init -)"
{{end}}

{{if .sdkman}}
export SDKMAN_DIR="${HOME}/.sdkman"
[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ] && . "${HOME}/.sdkman/bin/sdkman-init.sh"
{{end}}

{{if .nvm}}
export NVM_DIR="${HOME}/.nvm"
. "${NVM_DIR}/nvm.sh"
{{end}}

{{if .go}}
export PATH="${HOME}/go/bin:${PATH}"
{{end}}

{{if .cargo}}
export PATH="${HOME}/.cargo/bin:${PATH}"
{{end}}

{{if .pyenv}}
export PYENV_ROOT="${HOME}/.pyenv"
export PATH="${PYENV_ROOT}/bin:${PATH}"
eval "$(pyenv init --path)"
if command -v pyenv 1>/dev/null 2>&1; then
    eval "$(pyenv init -)"
fi
{{end}}

{{if .poetry}}
export PATH="${HOME}/.poetry/bin:${PATH}"
{{end}}

# .local/bin
export PATH="${HOME}/.local/bin:${PATH}"
# 元の値が空のときに末尾を空要素にしない（ld.so は空要素をカレントディレクトリとして扱う）
export LD_LIBRARY_PATH="${HOME}/.local/lib64:${HOME}/.local/lib${LD_LIBRARY_PATH:+:${LD_LIBRARY_PATH}}"
export PKG_CONFIG_PATH="${HOME}/.local/lib64/pkgconfig:${HOME}/.local/lib/pkgconfig${PKG_CONFIG_PATH:+:${PKG_CONFIG_PATH}}"

{{if .mise}}
export PATH="${HOME}/.local/share/mise/shims:${PATH}"
{{end}}
