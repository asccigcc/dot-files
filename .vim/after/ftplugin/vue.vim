call lang#Ale({'fixers': lang#IfInstalled('prettier', ['prettier'])})

setlocal matchpairs+=<:>
call lang#Undo('setlocal matchpairs<')
