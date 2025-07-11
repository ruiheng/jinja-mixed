" Syntax highlighting for Markdown + Jinja files
" Use existing syntax files to avoid reinventing the wheel

if exists('b:current_syntax')
  finish
endif

" Load existing markdown syntax first
runtime! syntax/markdown.vim

" Then load jinja syntax to add Jinja highlighting  
runtime! syntax/jinja.vim

let b:current_syntax = 'markdown_jinja'