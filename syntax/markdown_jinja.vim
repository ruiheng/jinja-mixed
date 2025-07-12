" Syntax highlighting for Markdown + Jinja files
" Use existing syntax files to avoid reinventing the wheel

if exists('b:current_syntax')
  finish
endif

" Prevent any potential echo/display commands during syntax loading
let s:save_more = &more
let s:save_cmdheight = &cmdheight
set nomore
" WORKAROUND: Set cmdheight=3 to prevent display bug
" Issue: With cmdheight=1, some hidden message during syntax loading
" gets truncated and displays as file's first line content when using :e
" Root cause: Likely Neovim bug or plugin side effect during reload
set cmdheight=3

" Load existing markdown syntax first
silent! runtime syntax/markdown.vim

" Then load jinja syntax to add Jinja highlighting  
silent! runtime syntax/jinja.vim

" Restore settings
let &more = s:save_more
let &cmdheight = s:save_cmdheight

let b:current_syntax = 'markdown_jinja'