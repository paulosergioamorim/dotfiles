" Vim's own defaults: filetype indent, incremental search, mouse, scrolloff
source $VIMRUNTIME/defaults.vim

" --- interface ---
set number
set relativenumber
colorscheme habamax

" --- indentation: 4 spaces ---
set tabstop=4
set shiftwidth=4
set expandtab
set autoindent

" --- search: case only matters when there is an uppercase letter ---
set ignorecase
set smartcase

" --- persistent undo, kept out of the project folders ---
set undofile
set undodir=~/.vim/undo
call mkdir(expand(&undodir), 'p', 0o700)
