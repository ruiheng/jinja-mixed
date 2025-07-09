;; Treesitter injection queries for Jinja mixed files
;; This file provides Treesitter support for Jinja templates within markdown, html, and python

;; Jinja blocks in markdown
((inline) @injection.content
  (#lua-match? @injection.content "{{.*}}")
  (#set! injection.language "jinja"))

((inline) @injection.content
  (#lua-match? @injection.content "{%.*%}")
  (#set! injection.language "jinja"))

((inline) @injection.content
  (#lua-match? @injection.content "{#.*#}")
  (#set! injection.language "jinja"))

;; Jinja blocks in HTML
((text) @injection.content
  (#lua-match? @injection.content "{{.*}}")
  (#set! injection.language "jinja"))

((text) @injection.content
  (#lua-match? @injection.content "{%.*%}")
  (#set! injection.language "jinja"))

((text) @injection.content
  (#lua-match? @injection.content "{#.*#}")
  (#set! injection.language "jinja"))

;; Jinja blocks in HTML attributes
((attribute_value) @injection.content
  (#lua-match? @injection.content "{{.*}}")
  (#set! injection.language "jinja"))

((attribute_value) @injection.content
  (#lua-match? @injection.content "{%.*%}")
  (#set! injection.language "jinja"))

;; Jinja blocks in Python strings
((string_content) @injection.content
  (#lua-match? @injection.content "{{.*}}")
  (#set! injection.language "jinja"))

((string_content) @injection.content
  (#lua-match? @injection.content "{%.*%}")
  (#set! injection.language "jinja"))

((string_content) @injection.content
  (#lua-match? @injection.content "{#.*#}")
  (#set! injection.language "jinja"))

;; Jinja blocks in Python comments
((comment) @injection.content
  (#lua-match? @injection.content "{{.*}}")
  (#set! injection.language "jinja"))

((comment) @injection.content
  (#lua-match? @injection.content "{%.*%}")
  (#set! injection.language "jinja"))

((comment) @injection.content
  (#lua-match? @injection.content "{#.*#}")
  (#set! injection.language "jinja"))