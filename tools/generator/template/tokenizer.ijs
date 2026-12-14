NB. tokenizer built on the sequential machine
NB. Outputs a table: kind ; body ; text-after-the-tag ; line
NB. kinds are: 0 {% stmt %}   1 {= out =}   2 {# comment #}   3 text
cocurrent 'jtemplate'

START=: '{%';'{=';'{#'
END  =: '%}';'=}';'#}'
WS   =: TAB,CRLF,' '
trim =: #~ (+./\ *. +./\.)@(-.@e.&WS)

m=: 256$ 0               NB. X other
m=: 1  (a. i. WS)} m     NB. S whitespace (TAB,CR,LF,' ')
m=: 2  (123)} m          NB. { open curly bracket
m=: 3  (125)} m          NB. } close curly bracket
m=: 4  (35)} m           NB. # pound sign
m=: 5  (37)} m           NB. % percent sign
m=: 6  (61)} m           NB. = equal sign
m=: 7  (39)} m           NB. ' quote


NB.          X    S    {    }    #    %    =    '
s=: 1 8 2 $ 1 1  1 1  2 1  1 1  1 1  1 1  1 1  1 1  NB.  0 start
s=: s,8 2 $ 1 0  1 0  2 2  1 0  1 0  1 0  1 0  1 0  NB.  1 text
s=: s,8 2 $ 1 0  1 0  2 2  1 0  7 0  5 0  3 0  1 0  NB.  2 text after {
s=: s,8 2 $ 3 0  3 0  3 0  3 0  3 0  3 0  4 0 11 0  NB.  3 in {=
s=: s,8 2 $ 3 0  3 0  3 0  9 0  3 0  3 0  4 0 11 0  NB.  4 in {= after =
s=: s,8 2 $ 5 0  5 0  5 0  5 0  5 0  6 0  5 0 10 0  NB.  5 in {%
s=: s,8 2 $ 5 0  5 0  5 0  9 0  5 0  6 0  5 0 10 0  NB.  6 in {% after %
s=: s,8 2 $ 7 0  7 0  7 0  7 0  8 0  7 0  7 0  7 0  NB.  7 in {#
s=: s,8 2 $ 7 0  7 0  7 0  9 0  8 0  7 0  7 0  7 0  NB.  8 in {# after #
s=: s,8 2 $ 1 2  1 2  2 2  1 2  1 2  1 2  1 2  1 2  NB.  9 tag closed
s=: s,8 2 $10 0 10 0 10 0 10 0 10 0 10 0 10 0  5 0  NB. 10 in {% string
s=: s,8 2 $11 0 11 0 11 0 11 0 11 0 11 0 11 0  3 0  NB. 11 in {= string

NB. marker chars for the skeleton: block tag ({% %} {# #}), out tag ({= =})
'BLK OUT'=: MARKS=: a.{~1 2

kind  =: START i. 2 {.&.> ]                         NB. tokens -> 0 1 2 tag, 3 text
istag =: 3 > kind                                   NB. tokens -> 1 where a tag
lines =: 1 + 0 , }: @ (+/\) @ (+/@(LF&=)S:0)        NB. tokens -> line where each starts

NB. y is the skeleton string
NB. a line holding only a block-tag marker loses its blanks and newline
standalone=: {{
  ls=. (_1 |.!.1 LF = y) <;.1 y
  ; (<BLK) (I. (<,BLK) -:"0 trim each ls)} ls
}}

tokenize=: {{)m
  if. 0 = #y do. 1 4 $ 3;'';'';1 return. end.
  toks    =. (0;s;m) ;: y 
  tagmask =. istag toks
  tags    =. tagmask # toks
  kinds   =. kind tags
  taglines=. tagmask # lines toks

  unclosed=. -. ((_2 {.each tags) -:"0 (kinds { END)) *. 4 <: #&> tags   NB. closer missing
  if. 1 e. unclosed do. ('unterminated tag at line ' , ": taglines {~ unclosed i. 1) 13!:8 (3) end.

  bodies  =. (2 }. _2 }. ])each tags
  skeleton=. BLK , standalone ; (kinds { BLK;OUT;BLK) (I. tagmask)} toks
  after   =. }.each (skeleton e. MARKS) <;.1 skeleton   NB. text after each tag 
  (<"0 ] 3 , kinds) ,. ((<'') , bodies) ,. after ,. <"0 ] 1 , taglines
}}

cocurrent 'base'
