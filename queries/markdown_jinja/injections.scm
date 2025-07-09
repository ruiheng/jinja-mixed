;; Treesitter injection queries for Markdown + Jinja files

;; Inject jinja into text content (but not in code blocks)
((text) @injection.content
  (#lua-match? @injection.content "{{.-}}")
  (#set! injection.language "jinja"))

((text) @injection.content
  (#lua-match? @injection.content "{%.-%%}")
  (#set! injection.language "jinja"))

((text) @injection.content
  (#lua-match? @injection.content "{#.-#}")
  (#set! injection.language "jinja"))

;; Inject jinja in inline content
((inline) @injection.content
  (#lua-match? @injection.content "{{.-}}")
  (#set! injection.language "jinja"))

((inline) @injection.content
  (#lua-match? @injection.content "{%.-%%}")
  (#set! injection.language "jinja"))

((inline) @injection.content
  (#lua-match? @injection.content "{#.-#}")
  (#set! injection.language "jinja"))