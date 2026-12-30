" ERB templates. Vim's eruby ftplugin has already run the ruby and html ones
" (and so ruby.vim / html.vim here), so set every ALE option explicitly
" rather than inherit rubocop, which does not understand templates.
call lang#Ale({'linters': ['erb'], 'fixers': []})

" vim-surround wrappers: ys{motion}= gives <%= %>, ys{motion}- gives <% %>.
let b:surround_{char2nr('=')} = "<%= \r %>"
let b:surround_{char2nr('-')} = "<% \r %>"
call lang#Undo('unlet! b:surround_' . char2nr('=') . ' b:surround_' . char2nr('-'))

" binding.pry from ruby.vim is not valid outside <% %>.
silent! nunmap <buffer> <Leader>bp
