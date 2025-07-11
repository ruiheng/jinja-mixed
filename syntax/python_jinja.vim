" Syntax highlighting for Python + Jinja files
" Use existing syntax files to avoid reinventing the wheel

if exists('b:current_syntax')
  finish
endif

" Load existing python syntax first
runtime! syntax/python.vim

" Then load jinja syntax to add Jinja highlighting  
runtime! syntax/jinja.vim

let b:current_syntax = 'python_jinja'