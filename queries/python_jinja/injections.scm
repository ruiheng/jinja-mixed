;; Treesitter injection queries for Python + Jinja files
;; Only inject jinja in strings and comments for Python

;; Inject jinja into string literals
((string_content) @injection.content
  (#lua-match? @injection.content "{{.-}}")
  (#set! injection.language "jinja"))

((string_content) @injection.content
  (#lua-match? @injection.content "{%.-%%}")
  (#set! injection.language "jinja"))

((string_content) @injection.content
  (#lua-match? @injection.content "{#.-#}")
  (#set! injection.language "jinja"))

;; Inject jinja into comments
((comment) @injection.content
  (#lua-match? @injection.content "{{.-}}")
  (#set! injection.language "jinja"))

((comment) @injection.content
  (#lua-match? @injection.content "{%.-%%}")
  (#set! injection.language "jinja"))

((comment) @injection.content
  (#lua-match? @injection.content "{#.-#}")
  (#set! injection.language "jinja"))