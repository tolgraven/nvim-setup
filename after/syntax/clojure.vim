"zs/ze = start/end of hl matching? so dont keep matching rest of same word or something whatever
"\w word ch, \+ = multiple

"forward /slash as in foo/bar. works only if no dots in name?...
syntax match clojureRecede "\w\+/\ze\w\+"

" syntax match clojureRecede ".\(-\|/\|\.\|,\)."
syntax match clojureRecede "\w\+\zs\.\ze\w\+"
syntax match clojureRecede ","
syntax match clojureRecede "_"
syntax match clojureRecede "this"
" guess issue is that - and / are also functions?
syntax match clojureRecede "\w\+\zs-\ze\w\+"
syntax match clojureRecede "\w\+\zs/\ze\w\+"

syntax match clojureRecede "\w\+\zs#\ze\w\+"
" syntax match clojureRecede "\w\+\zs\,\ze\w\+"
"recede for: ns names in fns, before /. comma, throwaway arg _, this

" syntax match clojureStandout ".\(#\|!\)."
syntax match clojureStandout "\w\+\zs!\ze\s"
syntax match clojureStandout "\zs!\ze."
" syntax match clojureStandout "\zs#\ze."

syntax match clojureInteropFn "\.\w*"
highlight link clojureInteropFn clojureMacro
" highlight interop as macro (because they are)
syntax match clojureInteropVar "\.-\w*" containedin=clojureInteropFn
" containedin so match doesnt 'drown' in InteropFn which is same but 'broader'...
highlight link clojureInteropVar clojureVariable

" syntax match clojureArrowHead contained ">" conceal cchar=
" syntax match clojureArrowTail contained "-" conceal cchar=
" syntax match clojureArrowFull "->" contains=clojureArrowHead,clojureArrowTail
" highlight link clojureArrowFull              clojureMacro

" syntax match clojureDoubleArrowHead contained ">" conceal cchar=
" syntax match clojureDoubleArrowTail contained "-" conceal cchar=
" syntax match clojureDoubleArrowFull "->>" contains=clojureArrowHead,clojureArrowHead,clojureDoubleArrowTail
" syntax match hsLRDArrowHead contained ">" conceal cchar=
" syntax match hsLRDArrowTail contained "=" conceal cchar=?
" syntax match hsLRDArrowFull "=>" contains=hsLRDArrowHead,hsLRDArrowTail

" for use with fork of async-clj-highlight?
" function! s:syntax_keyword(dict)
" 	for key in keys(a:dict)
" 		execute 'syntax keyword' key join(a:dict[key], ' ')
" 	endfor
" endfunction

"COMMENT FORM matcher, bigup original author! WARNING: KNOWN deficiencies:
"Consecutive #_ macros:                    (list #_#_ 1 2 3) ;; => (3)
"Bracket literals in #_ regions:           #_[\a \[ \] \b ]
"Compound forms after reader metachars:    #_'(α β γ)
"Atomic forms after reader metachars + ws: #_' foo
syntax match  clojureCommentAtom            /\v#_[ \t\r\n ]*[^()\[\]{} \t\r\n]+/
syntax region clojureCommentListContained   start=/(/  end=/)/ contains=clojureCommentListContained,clojureCommentVectorContained,clojureCommentMapContained,clojureCommentStringContained contained
syntax region clojureCommentVectorContained start=/\[/ end=/]/ contains=clojureCommentListContained,clojureCommentVectorContained,clojureCommentMapContained,clojureCommentStringContained contained
syntax region clojureCommentMapContained    start=/{/  end=/}/ contains=clojureCommentListContained,clojureCommentVectorContained,clojureCommentMapContained,clojureCommentStringContained contained
syntax region clojureCommentStringContained start=/"/  skip=/\v\\\\|\\"/ end=/"/ contained
syntax region clojureCommentList matchgroup=clojureCommentDelimiter start=/\v#_[ \t\r\n ]*\(/ end=/)/ contains=clojureCommentListContained,clojureCommentVectorContained,clojureCommentMapContained,clojureCommentStringContained
syntax region clojureCommentVector matchgroup=clojureCommentDelimiter start=/\v#_[ \t\r\n ]*\[/ end=/]/ contains=clojureCommentListContained,clojureCommentVectorContained,clojureCommentMapContained,clojureCommentStringContained
syntax region clojureCommentMap matchgroup=clojureCommentDelimiter start=/\v#_[ \t\r\n ]*\{/ end=/}/ contains=clojureCommentListContained,clojureCommentVectorContained,clojureCommentMapContained,clojureCommentStringContained
syntax region clojureCommentString matchgroup=clojureCommentDelimiter start=/\v#_[ \t\r\n ]*"/ skip=/\v\\\\|\\"/ end=/"/
" highlight link clojureCommentDelimiter       clojureComment "set special in Bruvbox...
highlight link clojureCommentAtom            clojureComment
highlight link clojureCommentListContained   clojureComment
highlight link clojureCommentVectorContained clojureComment
highlight link clojureCommentMapContained    clojureComment
highlight link clojureCommentStringContained clojureComment
highlight link clojureCommentList            clojureComment
highlight link clojureCommentVector          clojureComment
highlight link clojureCommentMap             clojureComment
highlight link clojureCommentString          clojureComment
