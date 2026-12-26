set nocompatible
set tabstop=8
let s:root = fnamemodify(expand('<sfile>:p'), ':h:h')
execute 'set runtimepath^=' . fnameescape(s:root)
runtime plugin/Tabular.vim
runtime after/plugin/TabularMaps.vim

let s:macro = [
      \ '#define M(v) do { \',
      \ '    if (v) { \',
      \ '        process(v); \',
      \ '    } \',
      \ '} while (0)']
call setline(1, s:macro)
1,5Tabularize /\\$/
let s:aligned = getline(1, 5)
call assert_equal(map(copy(s:macro), 'matchstr(v:val, "^\\s*")'),
      \ map(copy(s:aligned), 'matchstr(v:val, "^\\s*")'))
let s:columns = map(s:aligned[0:3], 'stridx(v:val, "\\")')
call assert_equal(repeat([s:columns[0]], 4), s:columns)
call assert_equal('} while (0)', s:aligned[4])
1,5Tabularize /\\$/
call assert_equal(s:aligned, getline(1, 5))

let s:arguments = [
      \ 'int a = call(this, longer, 0);',
      \ '        call(longName, shorter, 0);',
      \ '        untouched']
enew!
call setline(1, s:arguments)
1,3GTabularize argument_list
call assert_equal([
      \ 'int a = call(this,     longer,  0);',
      \ '        call(longName, shorter, 0);',
      \ '        untouched'], getline(1, 3))

let s:tabs = ["  foo = a", "  \tbar = b"]
call tabular#TabularizeStrings(s:tabs, '=')
call assert_equal("  \t", matchstr(s:tabs[1], '^\s*'))
call assert_equal(strdisplaywidth(matchstr(s:tabs[0], '^.\{-}\ze=')),
      \ strdisplaywidth(matchstr(s:tabs[1], '^.\{-}\ze=')))

if !empty(v:errors)
  for error in v:errors
    echomsg error
  endfor
  cquit
endif
qa!
