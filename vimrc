" $VIMRUNTIME refers to the versioned system directory where Vim stores its
" system runtime files -- /usr/share/vim/vim<version>.
"
" Vim will load $VIMRUNTIME/defaults.vim if the user does not have a vimrc.
" This happens after /etc/vim/vimrc(.local) are loaded, so it will override
" any settings in these files.
"
" If you don't want that to happen, uncomment the below line to prevent
" defaults.vim from being loaded.
" let g:skip_defaults_vim = 1
"
" If you would rather _use_ default.vim's settings, but have the system or
" user vimrc override its settings, then uncomment the line below.
" source $VIMRUNTIME/defaults.vim

" All Debian-specific settings are defined in $VIMRUNTIME/debian.vim and
" sourced by the call to :runtime you can find below.  If you wish to change
" any of those settings, you should do it in this file or
" /etc/vim/vimrc.local, since debian.vim will be overwritten everytime an
" upgrade of the vim packages is performed. It is recommended to make changes
" after sourcing debian.vim so your settings take precedence.

runtime! debian.vim

" Uncomment the next line to make Vim more Vi-compatible
" NOTE: debian.vim sets 'nocompatible'.  Setting 'compatible' changes
" numerous options, so any other options should be set AFTER changing
" 'compatible'.
"set compatible

" Vim5 and later versions support syntax highlighting. Uncommenting the next
" line enables syntax highlighting by default.
if has("syntax")
  syntax on
endif

autocmd BufNewFile, BufRead *.md set filetype=markdown
" If using a dark background within the editing area and syntax highlighting
" turn on this option as well
set background=dark

" Uncomment the following to have Vim jump to the last position when
" reopening a file
"au BufReadPost * if line("'\"") > 1 && line("'\"") <= line("$") | exe "normal! g'\"" | endif

" Uncomment the following to have Vim load indentation rules and plugins
" according to the detected filetype.
"filetype plugin indent on

" The following are commented out as they cause vim to behave a lot
" differently from regular Vi. They are highly recommended though.
set showcmd		" Show (partial) command in status line.
set showmatch		" Show matching brackets.
set ignorecase		" Do case insensitive matching
set smartcase		" Do smart case matching
set incsearch		" Incremental search
set autowrite		" Automatically save before commands like :next and :make
set hidden		" Hide buffers when they are abandoned
set mouse=a		" Enable mouse usage (all modes)
set hlsearch    " automatically highlight all matching searchs when using / or ?

"text wrapping commands
set number
set textwidth=0
set wrapmargin=0
set wrap
set linebreak
set columns=80
set breakindent

"auto complete commands
filetype plugin on
filetype on
set omnifunc=syntaxcomplete#Complete
au FileType java setl ofu=javacomplete#Complete
au FileType python setl ofu=python3complete#Complete
au FileType c setl ofu=ccomplete#Complete
set dictionary=/usr/share/dict/words
set dictionary=/usr/share/dict/words.pre-dictionaries-common
set complete+=k

" Use width 4 tabstops and replace tab character with 4 spaces
set tabstop=4 shiftwidth=4 expandtab
"set spell

" Source a global configuration file if available
if filereadable("/etc/vim/vimrc.local")
  source /etc/vim/vimrc.local
endif

" _______________________
" Theme / Color Scheme
" _______________________

colorscheme torte
hi Comment ctermfg=63 " Brighten up comment colors
hi Search ctermfg=LightYellow " Search color


" _______________________
" Aliases 
" _______________________

cmap w!! w !sudo tee > /dev/null %
nnoremap <CR> :set nohlsearch<CR><CR>

set relativenumber
set tags=./tags;,tags
set shortmess-=S
