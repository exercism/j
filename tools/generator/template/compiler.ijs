NB. compiler: token table -> source of a J verb whose y is the testsuite.
NB.   {% s %} -> s            {= e =} -> out=. out , ,": (e)
NB.   text    -> out=. out , 'text'          {# c #} -> nothing
NB. Generated lines end in NB. line N (template line) to read J's errors.

require 'strings'
cocurrent 'jtemplate'
coinsert 'base'

PRE   =: '';'out=. out , ,": (';'';''
SUF   =: '';')';'';''
HEADER=: LF joinstring 'suite=. y';'name=. name__y';'tests=. tests__y';'groups=. groups__y';'solutionfile=. quote name , ''.ijs''';'out=. ''''';''

NB. Output the J representation of the text
lit=: ; @ }: @ , @ ((<' , LF , ') ,.~ quote each@:(<;._2@(,&LF)))

NB. y is a one token row 
NB. Outputs:(line for the tag) ; (line for the text after it)
NB. empty lines are dropped by compile
row=: {{
  'k b r ln'=. y
  tag=. (k e. 0 1) # (>k{PRE) , b , >k{SUF
  (tag , (0 < #tag) # ' NB. line ',":ln) ; (0 < #r) # 'out=. out , ',lit r
}}"1

NB. y is the template text
compile=: {{
  l=. , row tokenize y
  HEADER , (; (0 < #@> l) # l ,&.> LF) , 'out'
}}

cocurrent 'base'
