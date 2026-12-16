NB. suite.ijs - turn boxed data from canonical-data.json into numbered locales.
NB. Every field the json has becomes a name inside a locale
NB. *lit names hold J representation of the values.
cocurrent 'jsonobject'

isobject=:  ((0 < L.) *. (2 = #@$))
key_val=: <"1@|:
NB. a value -> its J literal, as a person would write it:
NB.   strings as quoted text, also UTF-8 ('it''s', ,'a')
NB.   lists of strings with ; ('wink';'jump', ,<'wink')
NB.   an empty list as ''
NB.   anything else as 5!:6 writes it (1 2 3, 2 2$1 2 3 4)
isstring=: (0 = L.) *. (2 = 3!:0) *. 1 >: #@$
lit=: {{
  if. isstring y do. (',' #~ (1 = #$y) *. 1 = #y) , quote y return. end.   NB. 'a' alone is an atom
  if. (1 = #$y) *. 0 = #y do. '''''' return. end.
  if. (1 = #$y) *. (1 = L. y) *. *./ isstring&> y do.
    if. 1 = #y do. ',<' , lit 0 {:: y else. ';' joinstring lit each y end. return.
  end.
  5!:6 <'y'
}}

cocurrent 'input'
coinsert 'jsonobject'
create=:{{
  'argnames args'=: key_val y
  argslit=: lit each args
  ''
}}

destroy=: {{
  codestroy''
}}


cocurrent 'expected'
coinsert 'jsonobject'
NB. TODO: remove duplication of values in the case expected: error: ...
create=:{{
  expectlit =: lit y
  'expnames expvals expectlits'=: 3 # < 0$a:
  errmsg    =: ''
  if. isobject y do.
    'expnames expvals'=: key_val y
    expectlits=: lit each expvals
  end.

  if. iserror=: (<'error') e. expnames do.
    errmsg=: > expvals {~ expnames i. <'error'
  end.
  ''
}}

destroy=: {{
  codestroy''
}}


cocurrent 'test'
create=: {{
  t=. |:y
  ({.t)=: {:t
  descriptionlit=: lit_jsonobject_ description
  i=: input conew 'input'
  e=: expected conew 'expected'
  coinsert i , e
  ''
}}

destroy=: {{
  destroy__i ''
  destroy__e ''
  codestroy''
}}


cocurrent 'testsuite'

NB. Each test gets order: its position in tests, from 1, counting all groups
create=: {{
  'name tests'=: y
  suite=: coname ''
  solutionfile=: quote name , '.ijs'
  groups=: (conew&'test' every) each tests
  tests=: (<S:0) groups
  (>: i. # tests) {{ order__y=: x }}"0 tests
  ''
}}

destroy=: {{
  NB. TODO: destroy each test also
  codestroy''
}}


cocurrent 'base'
