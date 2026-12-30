" Go. gopls is the language server; golint was archived in 2021 and gopls
" replaces it. :make runs `go build` through the bundled compiler plugin, so
" errors land in quickfix; tests stay on vim-test (`go test`).
compiler go
call lang#Undo('setlocal makeprg< errorformat< | unlet! b:current_compiler')
call lang#Lsp()

call lang#Ale({
      \ 'linters': ['gopls', 'govet', 'golangci-lint'],
      \ 'fixers': ['goimports'],
      \ })
