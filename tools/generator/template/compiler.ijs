NB. compiler: token table -> source of a J verb whose y is an object (a locale).
NB.   {% s %} -> s            {= e =} -> out=. out , ,": (e)
NB.   text    -> out=. out , 'text'          {# c #} -> nothing
NB. The verb starts with  name=. name__y  for each name in NAMES.
NB. Generated lines end in NB. line N (template line) to read J's errors.

require 'strings'
cocurrent 'jtemplate'
coinsert 'base'

PRE   =: '';'out=. out , ,": (';'';''
SUF   =: '';')';'';''
NAMES =: ''      NB. boxed names the template gets from y; set by the caller

NB. Outputs the first lines of the verb: one per name in NAMES, then out=. ''
header=: {{ ; (,&LF)&.> (((,&'=. ') , (,&'__y'))&.> NAMES) , <'out=. ''''' }}

NB. Output the J representation of the text
textlit=: ; @ }: @ , @ ((<' , LF , ') ,.~ quote each@:(<;._2@(,&LF)))

NB. y is a one token row 
NB. Outputs:(line for the tag) ; (line for the text after it)
NB. empty lines are dropped by compile
row=: {{
  'k b r ln'=. y
  tag=. (k e. 0 1) # (>k{PRE) , b , >k{SUF
  (tag , (0 < #tag) # ' NB. line ',":ln) ; (0 < #r) # 'out=. out , ',textlit r
}}"1

NB. y is the template text
compile=: {{
  l=. , row tokenize y
  (header '') , (; (0 < #@> l) # l ,&.> LF) , 'out'
}}

cocurrent 'base'
