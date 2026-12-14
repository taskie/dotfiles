set ignorecase
set smartcase
set incsearch

set expandtab
set tabstop=4
set softtabstop=4
set shiftwidth=4

set backspace=indent,eol,start

set mouse=a

" ヤンクはクリップボードと共有しない（デフォルト値はビルドによって違うので空にする）
set clipboard=

set wildmenu wildmode=list:full

set showmatch
set matchtime=1

set cursorline
highlight StatusLine term=none cterm=none ctermfg=black ctermbg=gray
" カーソル行は暗い灰色にする（暗い背景の端末向け）
highlight CursorLine term=none cterm=none ctermfg=none ctermbg=236

" Esc の後にキーコードを待つ時間（.vimrc があると defaults.vim の設定は効かない）
set ttimeout ttimeoutlen=50

set completeopt=menu
set autowrite

" ファイルタイプ別の設定とインデントを有効にする
filetype plugin indent on
