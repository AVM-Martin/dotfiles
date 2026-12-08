" Don't try to be vi compatible
set nocompatible
set noswapfile

" Helps force plugins to load correctly when it is turned back on below
" filetype off

" vim-plug: Automatically run PlugInstall if there are missing plugins
" See https://github.com/junegunn/vim-plug/wiki/tips#automatic-installation-of-missing-plugins
autocmd VimEnter * if len(filter(values(g:plugs), '!isdirectory(v:val.dir)'))
\|   PlugInstall --sync | source $MYVIMRC
\| endif


" vim-plug: Conditional activation
" See https://github.com/junegunn/vim-plug/wiki/tips#conditional-activation
function! Cond(cond, ...)
  let opts = get(a:000, 0, {})
  return a:cond ? opts : extend(opts, { 'on': [], 'for': [] })
endfunction


" TODO: Load plugins here (pathogen or vundle)
call plug#begin('~/.local/share/nvim/plugged')
  Plug 'junegunn/vim-plug'

  Plug 'preservim/nerdcommenter'
  Plug 'preservim/nerdtree'

  Plug 'tpope/vim-sensible'
  Plug 'editorconfig/editorconfig-vim'

  Plug 'fatih/vim-go', Cond(executable('go'))
call plug#end()

" The caveat is that you should *never* use PlugUpgrade, and you'll have to restart Vim after vim-plug is updated
" See https://github.com/junegunn/vim-plug/wiki/faq#shouldnt-vim-plug-update-itself-on-plugupdate-like-vundle
delc PlugUpgrade

" Turn on syntax highlighting
syntax on

" For plugins to load correctly
filetype plugin indent on

" TODO: Pick a leader key
" let mapleader = ","

" Security
" set modelines=0

" Show line numbers
set number
set relativenumber

" Show file stats
" set ruler

" Blink cursor on error instead of beeping (grr)
" set visualbell

" Encoding
set encoding=utf-8

" Whitespace
set wrap
" set textwidth=79
" set formatoptions=tcqrn1
" set tabstop=2
" set shiftwidth=2
" set softtabstop=2
" set expandtab
" set noshiftround

" Cursor motion
" set scrolloff=3
" set backspace=indent,eol,start
" set matchpairs+=<:> " use % to jump between pairs
" runtime! macros/matchit.vim

" Move up/down editor lines
" nnoremap j gj
" nnoremap k gk

" Allow hidden buffers
" set hidden

" Rendering
" set ttyfast

" Status bar
" set laststatus=2

" Last line
" set showmode
" set showcmd

" Searching
" nnoremap / /\v
" vnoremap / /\v
" set hlsearch
" set incsearch
" set ignorecase
" set smartcase
" set showmatch
" map <leader><space> :let @/=''<cr> " clear search

" Remap help key.
" inoremap <F1> <ESC>:set invfullscreen<CR>a
" nnoremap <F1> :set invfullscreen<CR>
" vnoremap <F1> :set invfullscreen<CR>

" Textmate holdouts

" Formatting
" map <leader>q gqip

" Visualize tabs and newlines
" set listchars=tab:▸\ ,eol:¬
" Uncomment this to enable by default:
" set list " To enable by default
" Or use your leader key + l to toggle on/off
" map <leader>l :set list!<CR> " Toggle tabs and EOL

" Color scheme
set background=dark
silent! colorscheme vim
