NB. suite.ijs - turn boxed data from canocical-data.json into numbered locales locales.
NB. Every field the json has becomes a name inside a locale
NB. *lit names hold J representation of the values.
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
  expectlit =: 5!:6 <'y'
  expobject =: isobject y
  expnames  =: 0$a:
  expvals   =: 0$a:
  expectlits=: 0$a:
  errmsg    =: ''
  if. expobject do.
    'expnames expvals'=: key_val y
    (expnames)=. expvals                      NB. an error object defines the name `error`
    expectlits=: lit (expnames)               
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
