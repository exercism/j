NB. load 'tools/generator/test_class.ijs'
NB. context 'all-your-base'
NB. context 'dnd-character'

cocurrent 'jsonobject'

isobject=:  ((0 < L.) *. (2 = #@$))
key_val=: <"1@|:
lit=: <@(5!:6)


cocurrent 'input'
coinsert 'jsonobject'
create=:{{
  'argnames args'=: key_val y
  (argnames)=. args
  argslit=: lit (argnames)
  ''
}}

destroy=: {{
  codestroy''
}}

cocurrent 'expected'
coinsert 'jsonobject'
NB. TODO: remove duplication of values in the case expected: error: ...
create=:{{
  expnames  =: ''
  expvals   =: ''
  errmsg    =: ''
  expectlit =: ,lit <'y'                     NB. literal of the whole value
  if. isobject y do.
    'expnames expvals'=: key_val y
    (expnames)=. expvals                      NB. an error object defines the name `error`
    expectlit=: lit (expnames)                NB. one literal per key
  end.

  if. iserror=: (<'error') e. expnames do. 
    errmsg=: (error)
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

create=: {{
  'name tests'=: y
  groups=: (conew&'test' every) each tests
  tests=: (<S:0) groups
  ''
}}

destroy=: {{
  NB. destroy each test also
  codestroy''
}}

cocurrent 'base'
load 'tools/generator/test_data.ijs'
context=: {{
  (test_data y) conew 'testsuite'
  :
  (x test_data y) conew 'testsuite'
}}


