load 'knapsack.ijs'


maximum_value_test_01_ignore=: 0
test_maximum_value_test_01  =: monad define
  Description=: 'no items'

  maximumWeight=. 100
  items        =. ''
  expected     =. 0
  assert expected -: 100 maximum_value ''
)

maximum_value_test_02_ignore=: 1 NB. Change this value to 0 to run this test
test_maximum_value_test_02  =: monad define
  Description=: 'one item, too heavy'

  maximumWeight=. 10
  items        =. 100 1
  expected     =. 0
  assert expected -: 10 maximum_value 100 1
)

maximum_value_test_03_ignore=: 1 NB. Change this value to 0 to run this test
test_maximum_value_test_03  =: monad define
  Description=: 'five items (cannot be greedy by weight)'

  maximumWeight=. 10
  items        =. 2 5, 2 5, 2 5, 2 5 ,: 10 21
  expected     =. 21
  assert expected -: 10 maximum_value 2 5, 2 5, 2 5, 2 5 ,: 10 21
)

maximum_value_test_04_ignore=: 1 NB. Change this value to 0 to run this test
test_maximum_value_test_04  =: monad define
  Description=: 'five items (cannot be greedy by value)'

  maximumWeight=. 10
  items        =. 2 20, 2 20, 2 20, 2 20 ,: 10 50
  expected     =. 80
  assert expected -: 10 maximum_value 2 20, 2 20, 2 20, 2 20 ,: 10 50
)

maximum_value_test_05_ignore=: 1 NB. Change this value to 0 to run this test
test_maximum_value_test_05  =: monad define
  Description=: 'example knapsack'

  maximumWeight=. 10
  items        =. 5 10, 4 40, 6 30 ,: 4 50
  expected     =. 90
  assert expected -: 10 maximum_value 5 10, 4 40, 6 30 ,: 4 50
)

maximum_value_test_06_ignore=: 1 NB. Change this value to 0 to run this test
test_maximum_value_test_06  =: monad define
  Description=: '8 items'

  maximumWeight=. 104
  items        =. 25 350, 35 400, 45 450, 5 20, 25 70, 3 8, 2 5 ,: 2 5
  expected     =. 900
  assert expected -: 104 maximum_value 25 350, 35 400, 45 450, 5 20, 25 70, 3 8, 2 5 ,: 2 5
)

maximum_value_test_07_ignore=: 1 NB. Change this value to 0 to run this test
test_maximum_value_test_07  =: monad define
  Description=: '15 items'

  maximumWeight=. 750
  items        =. 70 135, 73 139, 77 149, 80 150, 82 156, 87 163, 90 173, 94 184, 98 192, 106 201, 110 210, 113 214, 115 221, 118 229 ,: 120 240
  expected     =. 1458
  assert expected -: 750 maximum_value 70 135, 73 139, 77 149, 80 150, 82 156, 87 163, 90 173, 94 184, 98 192, 106 201, 110 210, 113 214, 115 221, 118 229 ,: 120 240
)
