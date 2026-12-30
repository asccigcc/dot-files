" Helpers shared by ~/.vim/after/ftplugin/*.vim, so each language file stays a
" short list of declarations. Autoloaded: nothing here is read until the first
" buffer of a configured filetype opens, so Vim startup never pays for it.
"
" Everything a language file sets is registered in b:undo_ftplugin, which Vim
" runs before applying a new filetype -- so `:set ft=...` on an open buffer
" never leaves the previous language's linters or maps behind.

" Append a command to b:undo_ftplugin. The base ftplugin has usually set it
" already by the time after/ runs, so this extends rather than replaces it.
function! lang#Undo(cmd) abort
  let l:undo = get(b:, 'undo_ftplugin', '')
  let b:undo_ftplugin = empty(l:undo) ? a:cmd : l:undo . ' | ' . a:cmd
endfunction

" Register removal of a buffer-local normal-mode map. Wrapped in execute
" because :nunmap, like :autocmd, reads a following '|' as part of itself.
function! lang#UndoMap(lhs) abort
  call lang#Undo('execute "silent! nunmap <buffer> ' . a:lhs . '"')
endfunction

" Set buffer-local ALE options: {'linters': ['ruff']} becomes b:ale_linters.
" Buffer-local values win over the g:ale_* defaults in .vimrc.
function! lang#Ale(options) abort
  for [l:name, l:value] in items(a:options)
    let b:ale_{l:name} = l:value
    call lang#Undo('unlet! b:ale_' . l:name)
  endfor
endfunction

" A tool list, or nothing when its executable is missing -- so a machine
" without e.g. prettier does not try to run it on every save.
function! lang#IfInstalled(executable, tools) abort
  return executable(a:executable) ? a:tools : []
endfunction

" Language-server navigation and <Tab> completion (supertab 'context' falls
" through to this omnifunc). Hover is on gh because K is the global 5k motion.
function! lang#Lsp() abort
  setlocal omnifunc=ale#completion#OmniFunc
  nnoremap <buffer> <silent> gd :ALEGoToDefinition<CR>
  nnoremap <buffer> <silent> gr :ALEFindReferences<CR>
  nnoremap <buffer> <silent> gh :ALEHover<CR>
  call lang#Undo('setlocal omnifunc<')
  call map(['gd', 'gr', 'gh'], 'lang#UndoMap(v:val)')
endfunction

" Re-lint as you type in this buffer only. g:ale_lint_on_text_changed is
" global-only (ALE reads it once when wiring its autocmds) and stays 'never'
" for rubocop's sake, so this goes through ALE's public ale#Queue() instead,
" debounced by ale_lint_delay. Meant for language servers and fast linters,
" which keep the file in memory and answer in milliseconds.
function! lang#LintAsYouType() abort
  augroup lang_lint_as_you_type
    autocmd! * <buffer>
    autocmd TextChanged,TextChangedI <buffer>
          \ call ale#Queue(ale#Var(str2nr(expand('<abuf>')), 'lint_delay'))
  augroup END
  " Wrapped in execute: a bare :autocmd takes any following '|' as part of
  " its own command, which would swallow the rest of b:undo_ftplugin.
  call lang#Undo('execute "autocmd! lang_lint_as_you_type * <buffer>"')
endfunction

" Project root for clangd. ALE starts an LSP only once it finds a root, and
" for C that means compile_commands.json, .git, configure, Makefile or
" CMakeLists.txt -- a loose .c file outside any project got no diagnostics at
" all. Keep ALE's detection and fall back to the file's own directory.
function! lang#ClangdRoot(buffer) abort
  let l:root = ale#c#FindProjectRoot(a:buffer)
  return empty(l:root) ? fnamemodify(bufname(a:buffer), ':p:h') : l:root
endfunction
