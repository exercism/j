NB. Brute force: weigh every letter by its place values, then try every
NB. assignment of distinct digits and keep the ones that sum to zero.

NB. tokens -> boxed words, and +1 left of '==', _1 right of it
parse=: 3 : 0
  tok=. ;: y
  isw=. (tok e. <,'+') +: tok e. <,'='
  sign=. 1 - 2 * +./\ tok = <,'='
  (isw # tok) ; isw # sign
)

NB. all assignments of distinct digits to y letters, one per row.
NB. A. numbers the permutations of i.10 in lexicographic order, so those
NB. sharing their first y digits form blocks of !10-y: take one per block
kperms=: ] {."1 (i.10) A.~ ([: ! 10 - ]) * [: (i.) (!10) % [: ! 10 - ]

solve=: 3 : 0
  'words sign'=. parse y
  letters=. ~. ; words
  w=. sign +/ . * > 10&#."1@(letters =/ ]) each words  NB. SEND -> 1000 100 10 1 0 0 0 0
  lead=. letters i. ~. {.&> (#~ 1 < #&>) words         NB. first letters of numbers
  cand=. kperms # letters
  sol=. cand #~ (0 = cand +/ . * w) *. */"1 ] 0 ~: lead {"1 cand
  if. 0 = # sol do. '' ; i. 0 else. letters ; {. sol end.
)
