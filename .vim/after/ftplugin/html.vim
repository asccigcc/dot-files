" <:> only where angle brackets really pair. Globally, % and matchparen
" tripped over Ruby's =>, -> and <<. Also reaches eruby buffers, whose
" ftplugin sources the html ones.
setlocal matchpairs+=<:>
call lang#Undo('setlocal matchpairs<')
