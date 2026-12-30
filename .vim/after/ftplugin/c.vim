" C, and C++ too: Vim's cpp ftplugin sources the c ones, this file included,
" so there is deliberately no cpp.vim. *.h is typed as C (g:c_syntax_for_h in
" .vimrc).
"
" clangd is the language server: diagnostics as you type, completion, gd/gr/gh.
" It needs compile_commands.json (or compile_flags.txt) to know a project's
" include paths and flags; without one it guesses, and your own headers show
" up as 'file not found'.
call lang#Lsp()
call lang#LintAsYouType()

" clang-format stays manual on <Leader>\: with no .clang-format in the repo it
" applies LLVM style and reflows the whole file.
call lang#Ale({
      \ 'linters': ['clangd'],
      \ 'fixers': ['clang-format'],
      \ 'fix_on_save': 0,
      \ 'root': {'clangd': function('lang#ClangdRoot')},
      \ })
