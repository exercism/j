load 'secret-handshake.ijs'


commands_test_01_ignore=: 0
test_commands_test_01  =: monad define
  Description=: 'wink for 1'

  number  =. 1
  expected=. ,<'wink'
  assert expected -:&, commands 1
)

commands_test_02_ignore=: 1 NB. Change this value to 0 to run this test
test_commands_test_02  =: monad define
  Description=: 'double blink for 10'

  number  =. 2
  expected=. ,<'double blink'
  assert expected -:&, commands 2
)

commands_test_03_ignore=: 1 NB. Change this value to 0 to run this test
test_commands_test_03  =: monad define
  Description=: 'close your eyes for 100'

  number  =. 4
  expected=. ,<'close your eyes'
  assert expected -:&, commands 4
)

commands_test_04_ignore=: 1 NB. Change this value to 0 to run this test
test_commands_test_04  =: monad define
  Description=: 'jump for 1000'

  number  =. 8
  expected=. ,<'jump'
  assert expected -:&, commands 8
)

commands_test_05_ignore=: 1 NB. Change this value to 0 to run this test
test_commands_test_05  =: monad define
  Description=: 'combine two actions'

  number  =. 3
  expected=. 'wink';'double blink'
  assert expected -:&, commands 3
)

commands_test_06_ignore=: 1 NB. Change this value to 0 to run this test
test_commands_test_06  =: monad define
  Description=: 'reverse two actions'

  number  =. 19
  expected=. 'double blink';'wink'
  assert expected -:&, commands 19
)

commands_test_07_ignore=: 1 NB. Change this value to 0 to run this test
test_commands_test_07  =: monad define
  Description=: 'reversing one action gives the same action'

  number  =. 24
  expected=. ,<'jump'
  assert expected -:&, commands 24
)

commands_test_08_ignore=: 1 NB. Change this value to 0 to run this test
test_commands_test_08  =: monad define
  Description=: 'reversing no actions still gives no actions'

  number  =. 16
  expected=. ''
  assert expected -:&, commands 16
)

commands_test_09_ignore=: 1 NB. Change this value to 0 to run this test
test_commands_test_09  =: monad define
  Description=: 'all possible actions'

  number  =. 15
  expected=. 'wink';'double blink';'close your eyes';'jump'
  assert expected -:&, commands 15
)

commands_test_10_ignore=: 1 NB. Change this value to 0 to run this test
test_commands_test_10  =: monad define
  Description=: 'reverse all possible actions'

  number  =. 31
  expected=. 'jump';'close your eyes';'double blink';'wink'
  assert expected -:&, commands 31
)

commands_test_11_ignore=: 1 NB. Change this value to 0 to run this test
test_commands_test_11  =: monad define
  Description=: 'do nothing for zero'

  number  =. 0
  expected=. ''
  assert expected -:&, commands 0
)
