load 'game-of-life.ijs'

tick_test_01_ignore=: 0
test_tick_test_01  =: monad define
  Description=: 'empty matrix'

  matrix  =. 0 0$0
  expected=. 0 0$0
  assert expected -: tick matrix
)

tick_test_02_ignore=: 1 NB. Change this value to 0 to run this test
test_tick_test_02  =: monad define
  Description=: 'live cells with zero live neighbors die'

  matrix  =. 0 0 0 , 0 1 0 ,: 0 0 0
  expected=. 0 0 0 , 0 0 0 ,: 0 0 0
  assert expected -: tick matrix
)

tick_test_03_ignore=: 1 NB. Change this value to 0 to run this test
test_tick_test_03  =: monad define
  Description=: 'live cells with only one live neighbor die'

  matrix  =. 0 0 0 , 0 1 0 ,: 0 1 0
  expected=. 0 0 0 , 0 0 0 ,: 0 0 0
  assert expected -: tick matrix
)

tick_test_04_ignore=: 1 NB. Change this value to 0 to run this test
test_tick_test_04  =: monad define
  Description=: 'live cells with two live neighbors stay alive'

  matrix  =. 1 0 1 , 1 0 1 ,: 1 0 1
  expected=. 0 0 0 , 1 0 1 ,: 0 0 0
  assert expected -: tick matrix
)

tick_test_05_ignore=: 1 NB. Change this value to 0 to run this test
test_tick_test_05  =: monad define
  Description=: 'live cells with three live neighbors stay alive'

  matrix  =. 0 1 0 , 1 0 0 ,: 1 1 0
  expected=. 0 0 0 , 1 0 0 ,: 1 1 0
  assert expected -: tick matrix
)

tick_test_06_ignore=: 1 NB. Change this value to 0 to run this test
test_tick_test_06  =: monad define
  Description=: 'dead cells with three live neighbors become alive'

  matrix  =. 1 1 0 , 0 0 0 ,: 1 0 0
  expected=. 0 0 0 , 1 1 0 ,: 0 0 0
  assert expected -: tick matrix
)

tick_test_07_ignore=: 1 NB. Change this value to 0 to run this test
test_tick_test_07  =: monad define
  Description=: 'live cells with four or more neighbors die'

  matrix  =. 1 1 1 , 1 1 1 ,: 1 1 1
  expected=. 1 0 1 , 0 0 0 ,: 1 0 1
  assert expected -: tick matrix
)

tick_test_08_ignore=: 1 NB. Change this value to 0 to run this test
test_tick_test_08  =: monad define
  Description=: 'bigger matrix'

  matrix  =. 1 1 0 1 1 0 0 0 , 1 0 1 1 0 0 0 0 , 1 1 1 0 0 1 1 1 , 0 0 0 0 0 1 1 0 , 1 0 0 0 1 1 0 0 , 1 1 0 0 0 1 1 1 , 0 0 1 0 1 0 0 1 ,: 1 0 0 0 0 0 1 1
  expected=. 1 1 0 1 1 0 0 0 , 0 0 0 0 0 1 1 0 , 1 0 1 1 1 1 0 1 , 1 0 0 0 0 0 0 1 , 1 1 0 0 1 0 0 1 , 1 1 0 1 0 0 0 1 , 1 0 0 0 0 0 0 0 ,: 0 0 0 0 0 0 1 1
  assert expected -: tick matrix
)

