"colorscheme slate
"colorscheme evening
colorscheme sorbet

set number
set relativenumber
set autoindent
set smartindent
set tabstop=4
set shiftwidth=4
set expandtab
set scrolloff=8
set colorcolumn=120
set incsearch
set guicursor=""
set hidden

" search down into subfolders
set path+=**

" display matching files with tab complete
set wildmenu

" create tags using `maketags` command
command! Maketags !ctags -R .

" Move code blocks up and down
vnoremap J :m '>+1<CR>gv=gv
vnoremap K :m '<-2<CR>gv=gv

" map the leader key
let mapleader = " "

" disable highlighting for matched parenthesis
let loaded_matchparen=1

" open up netrw file explorer
nnoremap <Leader>pv :Ex<CR>

" go to the next file in the buffer
nnoremap <Leader>b :bn<CR>

" paste to clipboard
vnoremap <Leader>y "+y

" multiple indents
vnoremap > >gv
vnoremap < <gv

" remap control-c to escape
inoremap <C-c> <Esc>

" to display whitespace uncomment the below line
"set list
" show trailing whitespace
set listchars=tab:»·,trail:◘

" Matching parens etc. (lately I don't like this feature)
inoremap ( ()<Left>
"inoremap { {}<Left>
inoremap [ []<Left>
inoremap " ""<Left>
inoremap ' ''<Left>
"inoremap {<CR> {<CR>}<Esc>O
inoremap {<CR> {<CR>}<Esc>

" turn a one line if-statement into a bracketed e.g.:
"
"     if (something) x = 4;
"                    ^
"                    |
"        move cursor here and use macro
nnoremap {{ DA{<CR>}<Esc>O<C-r>"<Esc>

" Start interactive EasyAlign in visual mode (e.g. vipga)
xmap ga <Plug>(EasyAlign)

" Start interactive EasyAlign for a motion/text object (e.g. gaip)
nmap ga <Plug>(EasyAlign)

" comment and uncomment
augroup visual_commenting
    autocmd!
    autocmd FileType c,cpp,java,glsl  let b:comment_symbol = '//'
    autocmd FileType vim              let b:comment_symbol = '"'
    autocmd FileType sh,python        let b:comment_symbol = '#'
    autocmd FileType tex              let b:comment_symbol = '%'
    autocmd BufEnter * silent! vnoremap <silent> <C-_> :<C-u>keepp '<,'>s@^@\=b:comment_symbol<CR>
    autocmd BufEnter * silent! exec 'vnoremap <silent> <C-?> :<C-u>keepp ''<,''>s@^' . b:comment_symbol . '@<CR>'
augroup END

" project-specific .viminfo
set exrc
set secure
if has("viminfo")
  let s:marker_file = getcwd() . '/.vimproject'
  " only write the .viminfo file if this is an actual project
  if filereadable(s:marker_file)
    let &viminfofile = getcwd() . '/.viminfo'
  endif
endif
