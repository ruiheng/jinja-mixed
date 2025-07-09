
my-jinja-mixed 插件需求文档
1. 概述
1.1 插件名称
my-jinja-mixed
1.2 目的
为 Neovim 提供一个统一的插件，支持 markdown.jinja、html.jinja 和 python.jinja 复合文件类型的语法高亮和文件类型配置，解决 Neovim 默认不支持这些混合语法的痛点。插件将复用 Neovim 内置的 markdown、html、python 和 jinja 语法高亮规则，避免重复开发，同时确保与其他插件的兼容性。
1.3 背景
Neovim 支持复合文件类型（如 markdown.jinja），但内置语法高亮和文件类型检测无法正确处理 Jinja 模板与 Markdown、HTML 或 Python 的嵌套场景。现有插件（如 HiPhish/jinja.vim 或 preservim/vim-markdown）通常只支持单一文件类型或部分混合类型，缺乏对 markdown.jinja、html.jinja 和 python.jinja 的统一支持。用户需要一个轻量、集成的解决方案。
1.4 目标用户

使用 Neovim 的开发者，涉及 Jinja 模板与 Markdown、HTML 或 Python 的混合开发。
需要高效、准确的语法高亮和文件类型配置的用户。
希望最小化插件依赖、复用 Neovim 内置功能的用户。

2. 功能需求
2.1 文件类型检测

需求：
自动检测文件扩展名为 *.md.jinja、*.html.jinja 和 *.py.jinja，分别设置为 filetype=markdown_jinja、html_jinja 和 python_jinja。
对于 *.md、*.html 和 *.py 文件，检查前 10 行内容，若包含 Jinja 标记（如 {% 或 {{），动态设置对应的复合文件类型。


实现方式：
在 ftdetect/jinja_mixed.vim 中定义 autocmd 规则。
使用 autocmd! 清除内置或其他插件的冲突检测规则。


验收标准：
打开 test.md.jinja、test.html.jinja 和 test.py.jinja，运行 :set filetype?，确认正确设置为 markdown_jinja、html_jinja 和 python_jinja。
打开包含 {% if %} 的 test.md，确认动态设置为 markdown_jinja。



2.2 语法高亮

需求：
支持 markdown.jinja、html.jinja 和 python.jinja 的嵌套语法高亮：
Markdown/HTML/Python 部分使用 Neovim 内置语法（syntax/markdown.vim、syntax/html.vim、syntax/python.vim）。
Jinja 部分（{% %}、{{ }}、{# #}）嵌入到宿主语言中，使用 syntax/jinja.vim。


确保 Jinja 标记在正确上下文中高亮：
markdown.jinja：Jinja 可出现在任意位置。
html.jinja：Jinja 可出现在 HTML 标签外或文本中。
python.jinja：Jinja 仅出现在 Python 字符串或注释中。




实现方式：
使用 runtime! syntax/<lang>.vim 加载内置语法。
使用 syntax include @Jinja syntax/jinja.vim 嵌入 Jinja 语法。
定义 syntax region（如 jinjaBlock、jinjaExpr）嵌入 Jinja 标记，设置 containedin 控制嵌套范围。
为 python.jinja 限制 Jinja 高亮于 pythonString 和 pythonComment。


验收标准：
打开测试文件，Jinja 标记（如 {{ variable }}）和宿主语言元素（如 Markdown 标题 # Heading、HTML 标签 <p>、Python 关键字 def）均正确高亮。
运行 :syn stack 检查高亮组，确认 Jinja 部分来自 jinjaExpr 或 jinjaBlock，宿主语言部分来自内置语法。



2.3 文件类型配置

需求：
为每种复合文件类型设置合适的缩进、注释和其他配置：
markdown_jinja：2 空格缩进，Markdown 风格注释（#）。
html_jinja：2 空格缩进，HTML 风格注释（<!-- -->）。
python_jinja：4 空格缩进，Python 风格注释（#）。




实现方式：
在 ftplugin/<filetype>.vim 中定义 setlocal 选项。
使用 b:did_ftplugin 防止重复加载。


验收标准：
打开测试文件，运行 :set shiftwidth? commentstring?，确认符合预期。
输入注释（如 <!-- 或 #），确认格式正确。



2.4 Treesitter 支持（可选）

需求：
如果用户启用 nvim-treesitter，支持 markdown_jinja、html_jinja 和 python_jinja 的 Treesitter 注入。
Jinja 标记在 Markdown 内联、HTML 文本和 Python 字符串/注释中正确高亮。


实现方式：
在 queries/injections.scm 中定义注入规则，匹配 {% %} 和 {{ }}。
依赖 Treesitter 的 markdown、html、python 和 jinja 解析器。


验收标准：
配置 Treesitter 后，运行 :TSBufEnable highlight，确认高亮与传统语法一致。
运行 :TSHighlightCapturesUnderCursor，确认 Jinja 标记被正确解析。



2.5 兼容性和优先级

需求：
确保插件优先于 Neovim 内置语法和文件类型检测（如 syntax/markdown.vim）。
避免与其他插件（如 preservim/vim-markdown、HiPhish/jinja.vim）冲突。


实现方式：
使用 autocmd! 清除内置 autocmd。
将语法文件放入 after/syntax/ 或通过包管理器设置高优先级。
支持禁用其他插件的干扰（如 let g:vim_markdown_no_default_mappings = 1）。


验收标准：
运行 :scriptnames，确认插件脚本在内置脚本之后加载。
安装其他插件（如 vim-markdown），确认无高亮或配置冲突。



3. 非功能需求
3.1 性能

插件应支持大文件（>1000 行）的高亮和编辑，无明显延迟。
避免过多 :syntax 规则或复杂 autocmd。

3.2 兼容性

支持 Neovim 0.7+（推荐 0.9+）。
假设 syntax/jinja.vim 可用（内置或通过插件如 HiPhish/jinja.vim）。
支持 nvim-treesitter（可选）。

3.3 可维护性

代码模块化，分为 ftdetect、syntax 和 ftplugin。
提供清晰注释，说明每个文件的作用。
支持扩展其他混合类型（如 yaml.jinja）。

3.4 安装方式

支持手动安装（pack/*/start/）和包管理器（如 vim-plug、lazy.nvim）。
提供安装说明和示例配置。

4. 实现约束

复用内置语法：不得重复定义 markdown、html、python 或 jinja 的语法规则，使用 runtime! 和 syntax include。
最小依赖：仅依赖 Neovim 内置功能和 syntax/jinja.vim（如需额外插件，需文档说明）。
避免冲突：通过 autocmd!、unlet b:current_syntax 等确保优先级。
文件结构：my-jinja-mixed/
├── ftdetect/jinja_mixed.vim
├── syntax/markdown_jinja.vim
├── syntax/html_jinja.vim
├── syntax/python_jinja.vim
├── ftplugin/markdown_jinja.vim
├── ftplugin/html_jinja.vim
├── ftplugin/python_jinja.vim
└── queries/injections.scm



5. 测试计划
5.1 测试文件

创建以下测试文件：
test.md.jinja：包含 Markdown 标题、列表和 Jinja 块（{% if %}、{{ variable }}）。
test.html.jinja：包含 HTML 标签和 Jinja 循环（{% for %}）。
test.py.jinja：包含 Python 字符串模板，嵌入 Jinja 表达式。



5.2 测试用例

文件类型检测：
打开测试文件，运行 :set filetype?，验证正确设置。
打开包含 Jinja 的 test.md，确认动态设置为 markdown_jinja。


语法高亮：
检查 Jinja 标记和宿主语言元素的高亮。
运行 :syn stack，确认高亮组来源。


文件类型配置：
运行 :set shiftwidth? commentstring?，验证配置。
输入注释，确认格式正确。


Treesitter（可选）：
启用 Treesitter，运行 :TSBufEnable highlight，验证高亮。
检查 :TSHighlightCapturesUnderCursor。


兼容性：
安装 preservim/vim-markdown，确认无冲突。
运行 :scriptnames，验证加载顺序。



5.3 性能测试

打开 5000 行混合文件，测试高亮和滚动性能。
使用 :syntime on 测量语法规则耗时。

6. 交付物

插件代码（my-jinja-mixed/ 目录）。
README.md：包含安装说明、配置示例和测试指南。
示例测试文件（test.md.jinja 等）。
本需求文档。

7. 风险和缓解措施

风险：syntax/jinja.vim 不可用。
缓解：文档说明需安装 HiPhish/jinja.vim。


风险：与其他插件冲突。
缓解：提供禁用其他插件的配置示例。


风险：Treesitter 解析器缺失。
缓解：将 Treesitter 支持设为可选，提供传统语法高亮。



8. 未来扩展

支持更多混合类型（如 yaml.jinja、json.jinja）。
添加实时预览功能（如将 markdown.jinja 渲染为 HTML）。
集成 LSP 支持，处理 Jinja 变量补全。

9. 版本历史

v1.0（2025-07-08）：初始版本，支持 markdown.jinja、html.jinja 和 python.jinja。
