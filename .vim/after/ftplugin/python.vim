" Python. ruff lints and formats -- a canonical formatter, so on save.
" basedpyright is the language server: type errors, completion, gd/gr/gh.
" It is a pyright fork speaking the same protocol, so ALE's pyright adapter
" drives it; the adapter also points it at the project's .venv python, so
" imports in uv-managed projects resolve. Install: uv tool install basedpyright
call lang#Lsp()
call lang#LintAsYouType()

call lang#Ale({
      \ 'linters': ['ruff', 'pyright'],
      \ 'fixers': ['ruff_format', 'ruff'],
      \ 'python_pyright_executable': 'basedpyright-langserver',
      \ })

" Same key as binding.pry in ruby.vim. breakpoint() (3.7+) honours
" PYTHONBREAKPOINT, so ipdb/pdbpp or =0 need no edit to the inserted line.
nnoremap <buffer> <Leader>bp obreakpoint()<Esc>^
call lang#UndoMap('<Leader>bp')
