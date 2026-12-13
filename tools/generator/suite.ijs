NB. suite.ijs - turn boxed data from canonical-data.json into numbered locales.
NB. Every field the json has becomes a name inside a locale
NB. *lit names hold J representation of the values.
cocurrent 'jsonobject'

isobject=:  ((0 < L.) *. (2 = #@$))
key_val=: <"1@|:
lit=: {{ 5!:6 <'y' }}      NB. a value -> its J literal: 1 2 3 -> '1 2 3'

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
  descriptionlit=: 5!:6 <'description' 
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
