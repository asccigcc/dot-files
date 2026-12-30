" Ruby. Also runs inside eruby buffers: Vim's eruby ftplugin sources the ruby
" ones, and eruby.vim then overrides what does not fit templates.

" Folds are computed (g:ruby_fold in .vimrc) but start open.
setlocal foldlevel=99
call lang#Undo('setlocal foldlevel<')

" rubocop lints and fixes, but fixing stays manual on <Leader>\ -- its
" autocorrect is style-opinionated and project-dependent, so running it on
" save turns one-line edits into large diffs in any repo whose .rubocop.yml
" disagrees with yours. --server (rubocop 1.31+) keeps it resident, skipping
" ~1s of boot per lint.
call lang#Ale({
      \ 'linters': ['rubocop'],
      \ 'fixers': ['rubocop'],
      \ 'fix_on_save': 0,
      \ 'ruby_rubocop_options': '--server',
      \ })

nnoremap <buffer> <Leader>bp orequire 'pry'; binding.pry<Esc>^
call lang#UndoMap('<Leader>bp')
