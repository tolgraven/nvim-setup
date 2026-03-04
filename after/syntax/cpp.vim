" . dot member
syntax match cppSymbol "\w\+\zs\.\ze\w\+"
"" ^ means nothing?
" MATH + - * = / direct or w whitespace = standout
syntax match cppSymbol "\w\+\zs+\ze\w\+"
syntax match cppSymbol "\w\+\zs\-\ze\w\+"
syntax match cppSymbol "\w\+\zs\*\ze\w\+"
syntax match cppSymbol "\w\+\zs\=\ze\w\+"
syntax match cppSymbol "\s\+\zs+\ze\s\+"
syntax match cppSymbol "\s\+\zs\-\ze\s\+"
syntax match cppSymbol "\s\+\zs\*\ze\s\+"
syntax match cppSymbol "\s\+\zs\=\ze\s\+"
" syntax match cppSymbol "+\|-\|/\|*"
"" comparison
syntax match cppComparison "||"
syntax match cppComparison "&&"
syntax match cppComparison "=="
syntax match cppComparison "!="
syntax match cppComparison "<="
syntax match cppComparison ">="
syntax match cppComparison ">"
syntax match cppComparison "<"


highlight link cppComparison Operator
highlight link cppSymbol Operator

" brackets
syntax match cppRecede "\w\+\zs\<\ze\w\+"
syntax match cppRecede "\w\+\zs\>\ze\s\+"

" deref pointer:
syntax match cppRecede "\s\+\zs\*\ze\w\+"
" define pointer:
syntax match cppRecede "\w\+\zs&\ze\s\+"
" deref address:
syntax match cppRecede "\s\+\zs\*\ze\w\+"
" define reference
syntax match cppRecede "\w\+\zs&\ze\s\+"
"
" syntax match cppRecede "\w\+\zs&\ze"

" for all I know these are causing buncha slowdowns?
" just that like everything was (underneath real) matched as cppSymbol
" sounds sketchy
" nvm cBlock lol.

"   syntax match cppPointerDeref    '&|*'
"   syntax match cppPunctuation     "\<|\>(|)|[|]|{|}|,|-"
"   hi! link cppPunctuation         BruvboxFgHard
"   hi! link cppPointerDeref        BruvboxFg4
"
" Nice conditional highlight yo. good to expand to how some syntactically
" struggling masses use it, too.
" syntax match cppTernary "\w\|\d\|()\+\zs:\ze\s\+"
" syntax match cppTernary "\w\|\d\|()\+\zs?\ze\s\+"
" syntax match cppTernary "\w\|\d\|()\+\zs?\ze\s"
" syntax match cppTernary "\w\|\d\|()\+\zs:\ze\s\+"
" syntax match cppTernary "\w\|\d\+\zs?\ze\s\+"
" syntax match cppTernary "\w\|\d\+\zs?\ze\s\+\w\|\d\+\zs:\ze\s\+"
