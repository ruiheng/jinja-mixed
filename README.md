# my-jinja-mixed

A Neovim plugin that provides unified syntax highlighting and file type support for Jinja mixed files: `markdown.jinja`, `html.jinja`, and `python.jinja`.

## Features

- **File Type Detection**: Automatic detection for `.md.jinja`, `.html.jinja`, and `.py.jinja` files
- **Dynamic Content Detection**: Detects Jinja templates in regular `.md`, `.html`, and `.py` files
- **Syntax Highlighting**: Embedded Jinja syntax highlighting within host languages
- **Proper Configuration**: Appropriate indentation and comment settings for each file type
- **Treesitter Support**: Optional modern syntax highlighting with nvim-treesitter
- **Lightweight**: Reuses Neovim's built-in syntax files, no heavy dependencies

## Installation

### Using [lazy.nvim](https://github.com/folke/lazy.nvim)

```lua
{
  "your-username/my-jinja-mixed",
  ft = { "markdown_jinja", "html_jinja", "python_jinja" },
  config = function()
    -- Optional: disable conflicting plugins
    vim.g.vim_markdown_no_default_mappings = 1
  end
}
```

### Using [vim-plug](https://github.com/junegunn/vim-plug)

```vim
Plug 'your-username/my-jinja-mixed'
```

### Manual Installation

```bash
git clone https://github.com/your-username/my-jinja-mixed.git ~/.config/nvim/pack/plugins/start/my-jinja-mixed
```

## Requirements

- Neovim 0.7+ (0.9+ recommended)
- `syntax/jinja.vim` available (install [HiPhish/jinja.vim](https://github.com/HiPhish/jinja.vim) if needed)
- Optional: [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) for enhanced highlighting

## Usage

### File Types

The plugin automatically detects and sets the following file types:

- `*.md.jinja` → `markdown_jinja`
- `*.html.jinja` → `html_jinja`
- `*.py.jinja` → `python_jinja`

### Dynamic Detection

For regular files, the plugin checks the first 10 lines for Jinja syntax:

```markdown
<!-- Regular .md file with Jinja content -->
# Welcome {{ user.name }}!

This file will be automatically detected as markdown_jinja.
```

### Syntax Highlighting

Each file type provides appropriate syntax highlighting:

- **markdown_jinja**: Jinja templates can appear anywhere in Markdown
- **html_jinja**: Jinja templates in HTML tags, attributes, and text content
- **python_jinja**: Jinja templates limited to Python strings and comments

### Configuration Settings

Each file type has optimized settings:

- **markdown_jinja**: 2-space indentation, `#` comments
- **html_jinja**: 2-space indentation, `<!-- -->` comments
- **python_jinja**: 4-space indentation, `#` comments

## Examples

### Markdown with Jinja

```markdown
# {{ page_title }}

{% if user.is_authenticated %}
Welcome back, {{ user.name }}!
{% else %}
Please [login]({{ login_url }}).
{% endif %}

{% for post in recent_posts %}
- [{{ post.title }}]({{ post.url }})
{% endfor %}
```

### HTML with Jinja

```html
<!DOCTYPE html>
<html>
<head>
    <title>{{ page_title }}</title>
</head>
<body>
    <h1>{{ heading }}</h1>
    {% if messages %}
    <div class="messages">
        {% for message in messages %}
        <div class="alert alert-{{ message.type }}">
            {{ message.text }}
        </div>
        {% endfor %}
    </div>
    {% endif %}
</body>
</html>
```

### Python with Jinja

```python
# Configuration with Jinja variables
CONFIG = {
    'database_url': "{{ database_url }}",
    'secret_key': "{{ secret_key }}",
    'debug': {{ debug | lower }},
}

def generate_template():
    return """
    Welcome {{ user.name }}!
    
    {% if user.is_premium %}
    You have access to premium features.
    {% endif %}
    """
```

## Treesitter Support

The plugin provides full Treesitter support with injection queries for all three mixed file types. If you have `nvim-treesitter` installed:

```lua
require('nvim-treesitter.configs').setup {
  highlight = {
    enable = true,
  },
  -- Ensure these parsers are installed
  ensure_installed = { "markdown", "markdown_inline", "html", "python", "jinja" },
}
```

### Treesitter vs Traditional Syntax

The plugin supports both highlighting systems and will automatically use the best available option:

- **Treesitter** (preferred): More accurate parsing, better performance, modern approach
- **Traditional syntax** (fallback): Used when Treesitter is not available or disabled

**Default behavior:**
- If `nvim-treesitter` is installed and parsers are available → Treesitter highlighting
- If Treesitter is not available → Traditional syntax highlighting
- Both can work together (Treesitter for structure, traditional for fallback)

**Manual control:**

```vim
" Force disable Treesitter (use traditional syntax only)
:TSBufDisable highlight

" Re-enable Treesitter
:TSBufEnable highlight

" Check current status
:TSBufToggle highlight
```

**Configuration for automatic Treesitter:**

```lua
-- Ensure treesitter is enabled for jinja mixed files
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "markdown_jinja", "html_jinja", "python_jinja" },
  callback = function()
    if vim.fn.exists(":TSBufEnable") == 2 then
      vim.cmd("TSBufEnable highlight")
    end
  end,
})
```

## Testing

Test the plugin with the provided test files:

```bash
# Test file type detection
nvim test.md.jinja
:set filetype?  # Should show markdown_jinja

# Test syntax highlighting
nvim test.html.jinja
:echo synIDattr(synID(line('.'), col('.'), 0), 'name')  # Check syntax group under cursor

# Test configuration
nvim test.py.jinja
:set shiftwidth? commentstring?  # Should show 4 and '#\ %s'
```

## Troubleshooting

### File type not detected correctly

If files aren't detected as the correct mixed type, check:

1. Ensure the plugin is loaded in your runtime path
2. Check for conflicts with other plugins:
   ```vim
   :scriptnames  " Check loading order
   ```

### Jinja syntax not found

If you get errors about `jinja.vim` not being found, install a Jinja syntax plugin:

```lua
-- lazy.nvim
{ "HiPhish/jinja.vim" }
```

### Conflicts with existing jinja.vim

This plugin is designed to work with HiPhish/jinja.vim. If you have conflicts:

1. Ensure this plugin loads after jinja.vim
2. The plugin uses an `after/ftdetect` directory to override jinja.vim's detection

### Only seeing Jinja syntax highlighting

If you only see Jinja syntax but not the host language (markdown/html/python):

1. Check that the base syntax files are available:
   ```vim
   :runtime! syntax/markdown.vim
   :runtime! syntax/html.vim  
   :runtime! syntax/python.vim
   ```

2. Manually set the filetype:
   ```vim
   :set filetype=markdown_jinja
   ```

### Performance issues

For large files, you may want to disable some syntax features:

```lua
-- Disable syntax sync for better performance
vim.cmd('syntax sync minlines=50')
```

### Debugging syntax highlighting

To debug syntax highlighting issues:

```vim
" Check current syntax groups
:echo synIDattr(synID(line('.'), col('.'), 0), 'name')

" List all syntax groups
:syn list

" Check filetype
:set filetype?
```

## Contributing

1. Fork the repository
2. Create a feature branch
3. Add tests for new functionality
4. Submit a pull request

## License

This project is licensed under the MIT License. See the LICENSE file for details.

## Related Projects

- [HiPhish/jinja.vim](https://github.com/HiPhish/jinja.vim) - Base Jinja syntax highlighting
- [preservim/vim-markdown](https://github.com/preservim/vim-markdown) - Enhanced Markdown support
- [nvim-treesitter/nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) - Modern syntax highlighting