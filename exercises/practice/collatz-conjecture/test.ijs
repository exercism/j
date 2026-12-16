load 'collatz-conjecture.ijs'


steps_test_01_ignore=: 0
test_steps_test_01  =: monad define
  Description=: 'zero steps for one'

  number  =. 1
  expected=. 0
  assert expected -: steps 1
)

steps_test_02_ignore=: 1 NB. Change this value to 0 to run this test
test_steps_test_02  =: monad define
  Description=: 'divide if even'

  number  =. 16
  expected=. 4
  assert expected -: steps 16
)

steps_test_03_ignore=: 1 NB. Change this value to 0 to run this test
test_steps_test_03  =: monad define
  Description=: 'even and odd steps'

  number  =. 12
  expected=. 9
  assert expected -: steps 12
)

steps_test_04_ignore=: 1 NB. Change this value to 0 to run this test
test_steps_test_04  =: monad define
  Description=: 'large number of even and odd steps'

  number  =. 1000000
  expected=. 152
  assert expected -: steps 1000000
)

steps_test_05_ignore=: 1 NB. Change this value to 0 to run this test
steps_test_05_expect=: 'domain error'
test_steps_test_05  =: monad define
  Description=: 'zero is an error'

  number  =. 0
  expected=. _1
  assert expected -: steps 0
)

steps_test_06_ignore=: 1 NB. Change this value to 0 to run this test
steps_test_06_expect=: 'domain error'
test_steps_test_06  =: monad define
  Description=: 'negative value is an error'

  number  =. _15
  expected=. _1
  assert expected -: steps _15
)
