filetype plugin indent on
call plug#begin('~/.vim/plugged')

" Autocomplete engine (CoC.nvim)
Plug 'neoclide/coc.nvim', {'branch': 'release'}
Plug 'jiangmiao/auto-pairs'
Plug 'preservim/nerdtree'
Plug 'christoomey/vim-tmux-navigator'

call plug#end()


"ORIGINAL SETTINGS
set nocompatible
syntax on
set number
set relativenumber
"set cursorline
set tabstop=4 shiftwidth=4 expandtab
set autoindent
set smartindent
"Title modify
let &titlestring= expand('%:t') . ' (' . substitute(getcwd(), $HOME, '~', '') . ') - VIM'
set title
"Status bar
set laststatus=2
"Color coding
set t_Co=256

"Syntax Highlighting
hi Keyword cterm=bold
hi Type cterm=bold ctermfg=Green
hi Statement cterm=bold
hi Function ctermfg=208
hi Identifier ctermfg=Cyan
hi PreProc cterm=bold ctermfg=Blue
hi String cterm=bold ctermfg=Magenta
hi Constant cterm=bold

"C/C++ Highlighting
hi cFormat cterm=bold ctermfg=Red
hi cSpecial cterm=bold ctermfg=Red
hi cSpecialCharacter cterm=bold ctermfg=Red
hi cCommentStart ctermfg=208
hi cCommentL cterm=bold ctermfg=208
hi cComment cterm=bold ctermfg=208		"Dark Orange
hi cStructure cterm=bold ctermfg=Cyan
hi cppStructure cterm=bold ctermfg=202    "True orange

"CUSTOMS
"C/C++ Multiline comment
autocmd FileType c,cpp setlocal formatoptions+=croql comments=s1:/*,mb:*,ex:*/

"KEYBINDINGS
"NERDTree
nnoremap <C-b> :NERDTreeToggle<CR>
