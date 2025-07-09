;; Treesitter injection queries for HTML + Jinja files

;; Inject jinja into HTML text content
((text) @injection.content
  (#lua-match? @injection.content "{{.-}}")
  (#set! injection.language "jinja"))

((text) @injection.content
  (#lua-match? @injection.content "{%.-%%}")
  (#set! injection.language "jinja"))

((text) @injection.content
  (#lua-match? @injection.content "{#.-#}")
  (#set! injection.language "jinja"))

;; Inject jinja into HTML attribute values
((attribute_value) @injection.content
  (#lua-match? @injection.content "{{.-}}")
  (#set! injection.language "jinja"))

((attribute_value) @injection.content
  (#lua-match? @injection.content "{%.-%%}")
  (#set! injection.language "jinja"))

;; Inject jinja into quoted strings
((quoted_attribute_value) @injection.content
  (#lua-match? @injection.content "{{.-}}")
  (#set! injection.language "jinja"))

((quoted_attribute_value) @injection.content
  (#lua-match? @injection.content "{%.-%%}")
  (#set! injection.language "jinja"))