call lang#Ale({
      \ 'linters': lang#IfInstalled('eslint', ['eslint']),
      \ 'fixers': lang#IfInstalled('prettier', ['prettier']),
      \ })

nnoremap <buffer> <Leader>db odebugger;<Esc>^
call lang#UndoMap('<Leader>db')
