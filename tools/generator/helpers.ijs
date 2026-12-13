NB. helpers every template can call: the lines each test needs, values and calls.
NB. They read the names suite.ijs gives a test. generate.ijs puts this locale in
NB. the path of the template engine.

require 'strings'
cocurrent 'jhelpers'
coinsert 'jsonobject'      NB. isobject, lit

NB. text
NB. _____________________________________________________________________

UC=: a. {~ 65 + i.26

snake=: {{ tolower '_' joinstring (1 , }. y e. UC) <;.1 '_' (I. y e. '- ')} y }}

pad2=: , @: ('r<0>2.0'&(8!:2))

NB. lines every test needs
NB. _____________________________________________________________________
NB. y is the test in all of them


NB. Outputs the base of the test's names: leap_year_test_04
testid  =: {{ (snake property__y) , '_test_' , pad2 order__y }}

NB. Outputs the name of the test verb: test_leap_year_test_04
testname=: 'test_' , testid

NB. Outputs the ignore line
NB.   leap_year_test_01_ignore=: 0
NB.   leap_year_test_02_ignore=: 1 NB. Change this value to 0 to run this test
ignoreline=: {{ (testid y) , '_ignore=: ' , ('0';'1 NB. Change this value to 0 to run this test') {::~ 1 < order__y }}

NB. Outputs the Description line the test runner needs: Description=: 'year divisible by 4'
descriptionline=: {{ '  Description=: ' , descriptionlit__y }}

NB. values
NB. _____________________________________________________________________
NB. TODO: revisit the layout of the generated lines. assignlines indents by two spaces
NB.   Decide on one rule for every helper: either the helpers follow the track's style (two spaces inside a test), 
NB.   or the template controls all layout. If the template should control it, a multi-line helper needs a way to indent every line, not only the first.


NB. monad case: y is the test. Outputs its input and expected value as assignments:
NB.   a plain expected value is assigned to expected, an object gives one line per key,
NB.   a test that expects an error assigns its input only
NB. dyad case: x are the names, y are the literals (boxed, same length), for values built in the template
NB. Outputs one line per name, '  name=. literal', copulas aligned, no trailing LF
assignlines=: {{
  if. iserror__y do. argnames__y assignlines argslit__y
  elseif. isobject expected__y do. (argnames__y , expnames__y) assignlines argslit__y , expectlits__y
  else. (argnames__y , <'expected') assignlines argslit__y , <expectlit__y
  end.
  :
  if. 0 = #x do. '' return. end.
  pad=. (>./ #&> x) {.&.> x
  }: ; <@(LF ,~ '  ' , >@{. , '=. ' , >@{:)"1 pad ,. y
}}

NB. calls
NB. _____________________________________________________________________
NB. Helper verbs to format how the `property` is translated to J (monad or dyad)
NB. monad case: y is the test
NB. dyad case: x is the verb's name, y is the test
NB. Inputs are taken in json order; an input left of the verb is parenthesized:
NB.   asmonad     leapYear 2015, or total '' when there is no input
NB.   asdyad      (2 2$'RCGG') plants 'Alice'
NB.   asdyadswap  the same with the two inputs exchanged
NB.   asboxes     verb (a);(b);(c), any number of inputs as one boxed list

NB. x is the helper's name, y is the test
NB. Signals an error for a call with the wrong number of inputs
callfail=: {{ (x , ': ' , property__y , ' has ' , (": # argslit__y) , ' inputs') 13!:8 (3) }}

asmonad=: {{
  property__y asmonad y
  :
  a=. argslit__y
  if. 1 < #a do. 'asmonad' callfail y end.
  x , ' ' , > {. a , <''''''
}}

asdyad=: {{
  property__y asdyad y
  :
  a=. argslit__y
  if. 2 ~: #a do. 'asdyad' callfail y end.
  '(' , (> {. a) , ') ' , x , ' ' , > {: a
}}

asdyadswap=: {{
  property__y asdyadswap y
  :
  a=. |. argslit__y
  if. 2 ~: #a do. 'asdyadswap' callfail y end.
  '(' , (> {. a) , ') ' , x , ' ' , > {: a
}}

asboxes=: {{
  property__y asboxes y
  :
  x , ' ' , ';' joinstring '(' ,each argslit__y ,each ')'
}}

cocurrent 'base'
