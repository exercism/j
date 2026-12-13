load 'flatten-array.ijs'

flatten_test_01_ignore=: 0
test_flatten_test_01  =: monad define
  Description=: 'empty'

  array   =. 0$00
  expected=. 0$00
  assert expected -: flatten array
)

flatten_test_02_ignore=: 1 NB. Change this value to 0 to run this test
test_flatten_test_02  =: monad define
  Description=: 'no nesting'

  array   =. 0 1 2
  expected=. 0 1 2
  assert expected -: flatten array
)

flatten_test_03_ignore=: 1 NB. Change this value to 0 to run this test
test_flatten_test_03  =: monad define
  Description=: 'flattens a nested array'

  array   =. ,<,<0$00
  expected=. 0$00
  assert expected -: flatten array
)

flatten_test_04_ignore=: 1 NB. Change this value to 0 to run this test
test_flatten_test_04  =: monad define
  Description=: 'flattens array with just integers present'

  array   =. 1;2 3 4 5 6 7;8
  expected=. 01+i.8
  assert expected -: flatten array
)

flatten_test_05_ignore=: 1 NB. Change this value to 0 to run this test
test_flatten_test_05  =: monad define
  Description=: '5 level nesting'

  array   =. (<0),(<2),(<(<2 3),(<8),(<100),(<4),<,<,<,50),<_2
  expected=. 0 2 2 3 8 100 4 50 _2
  assert expected -: flatten array
)

flatten_test_06_ignore=: 1 NB. Change this value to 0 to run this test
test_flatten_test_06  =: monad define
  Description=: '5 level nesting with multiple nested arrays'

  array   =. (<1),(<(<2),(<,<,3),(<(<4),<,<,5),(<6),<7),<8
  expected=. 01+i.8
  assert expected -: flatten array
)

flatten_test_07_ignore=: 1 NB. Change this value to 0 to run this test
test_flatten_test_07  =: monad define
  Description=: 'null values are omitted from the final result'

  array   =. 1;2;0$00
  expected=. 1 2
  assert expected -: flatten array
)

flatten_test_08_ignore=: 1 NB. Change this value to 0 to run this test
test_flatten_test_08  =: monad define
  Description=: 'consecutive null values at the front of the array are omitted from the final result'

  array   =. (0$00);(0$00);3
  expected=. ,3
  assert expected -: flatten array
)

flatten_test_09_ignore=: 1 NB. Change this value to 0 to run this test
test_flatten_test_09  =: monad define
  Description=: 'consecutive null values in the middle of the array are omitted from the final result'

  array   =. 1;(0$00);(0$00);4
  expected=. 1 4
  assert expected -: flatten array
)

flatten_test_10_ignore=: 1 NB. Change this value to 0 to run this test
test_flatten_test_10  =: monad define
  Description=: '4 level nested array with null values'

  array   =. (<0),(<2),(<(<2 3),(<8),(<,<,100),(<0$00),<,<,<0$00),<_2
  expected=. 0 2 2 3 8 100 _2
  assert expected -: flatten array
)

flatten_test_11_ignore=: 1 NB. Change this value to 0 to run this test
test_flatten_test_11  =: monad define
  Description=: 'all values in nested array are null'

  array   =. (<0$00),(<,<,<,<0$00),(<0$00),(<0$00),(<(<(0$00);0$00),<0$00),<0$00
  expected=. 0$00
  assert expected -: flatten array
)

