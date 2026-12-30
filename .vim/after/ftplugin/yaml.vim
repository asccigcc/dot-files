call lang#Ale({
      \ 'linters': ['yamllint'],
      \ 'fixers': lang#IfInstalled('prettier', ['prettier']),
      \ })
