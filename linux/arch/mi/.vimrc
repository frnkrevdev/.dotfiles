filetype plugin indent on
call plug#begin('~/.vim/plugged')

" Auto two parentheses, braces, backtick, square brackets, single/double quotes
Plug 'jiangmiao/auto-pairs'

" Integrated file explorer
Plug 'preservim/nerdtree'

" Switch panes across vim and tmux (<C-h,j,k,l>)
Plug 'christoomey/vim-tmux-navigator'

call plug#end()


" ======= ORIGINAL SETTINGS =======
set nocompatible
syntax on
set number
set relativenumber
set cursorline
set tabstop=4 shiftwidth=4 softtabstop=4 expandtab
set autoindent
set smartindent

" Title modify
let &titlestring= expand('%:t') . ' (' . substitute(getcwd(), $HOME, '~', '') . ') - VIM'
set title
" Status bar
set laststatus=2
" Color coding
set t_Co=256
" Disable auto comment when entering new line 
autocmd FileType * setlocal formatoptions-=c formatoptions-=r formatoptions-=o

" Syntax Highlighting
hi Keyword cterm=bold
hi Type cterm=bold ctermfg=Green
hi Statement cterm=bold
hi Function ctermfg=208
hi Identifier ctermfg=Cyan
hi PreProc cterm=bold ctermfg=Blue
hi String cterm=bold ctermfg=Magenta
hi Constant cterm=bold
" ===============================


" ======= CUSTOMS (C/C++) =======
"
" C/C++ Highlighting
hi cFormat cterm=bold ctermfg=Red
hi cSpecial cterm=bold ctermfg=Red
hi cSpecialCharacter cterm=bold ctermfg=Red
hi cCommentStart ctermfg=208
hi cCommentL cterm=bold ctermfg=234 ctermbg=208
hi cComment cterm=bold ctermfg=208		"Dark Orange
hi cStructure cterm=bold ctermfg=Cyan
hi cppStructure cterm=bold ctermfg=202    "True orange

" C/C++ Multiline comment (edited)
"autocmd FileType c,cpp setlocal formatoptions+=croql comments=s1:/*,mb:*,ex:*/

" Build and Run (C/C++)
autocmd FileType c   setlocal makeprg=gcc\ -std=c17\ -Wall\ -Wextra\ -g\ %\ -o\ %<
autocmd FileType cpp setlocal makeprg=g++\ -std=c++20\ -Wall\ -Wextra\ -g\ %\ -o\ %<

" Show compiler errors in quickfix window
set errorformat=%f:%l:%c:\ %m

" Keybindings
" Map <F5> to compile and run
nnoremap <F5> :w<CR>:make<CR>:cwindow<CR>:!./%<<CR>
" Map <F6> to just compile
nnoremap <F6> :w<CR>:make<CR>:cwindow<CR>
" Map <F7> to just run
nnoremap <F7> :!./%<<CR>
"
" ==============================



" KEYBINDINGS

" VIM
" Creating cursor space
nnoremap <C-e> 12<C-e>
" F2 paste
nnoremap <F2> :set paste<CR>"+p:set nopaste<CR>
inoremap <F2> <C-o>:set paste<CR><C-o>"+p<C-o>:set nopaste<CR>

" NERDTree
nnoremap <C-b> :NERDTreeToggle<CR>
