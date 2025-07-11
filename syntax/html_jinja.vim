" Syntax highlighting for HTML + Jinja files
" Use existing syntax files to avoid reinventing the wheel

if exists('b:current_syntax')
  finish
endif

" Load existing html syntax first
runtime! syntax/html.vim

" Then load jinja syntax to add Jinja highlighting  
runtime! syntax/jinja.vim

let b:current_syntax = 'html_jinja'