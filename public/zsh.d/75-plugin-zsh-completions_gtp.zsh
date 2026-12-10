# zsh-completions は 35-zsh-comp_gtp.zsh で compinit より前に fpath に足す

# 【zsh】g=git, d=docker,k=kubectlのような一文字aliasに補完をキかせる - Qiita 
# https://qiita.com/2357gi/items/e4744ccecccf0bfb7137

compdef g=git

{{if .cargo}}
compdef c=cargo
{{end}}

{{if .systemctl}}
compdef sctl=systemctl
compdef uctl=systemctl
{{end}}
