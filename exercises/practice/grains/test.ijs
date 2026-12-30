load 'grains.ijs'

square_test_01_ignore=: 0
test_square_test_01  =: monad define
  Description=: 'grains on square 1'

  assert 1 -:!.0 square 1
)

square_test_02_ignore=: 1 NB. Change this value to 0 to run this test
test_square_test_02  =: monad define
  Description=: 'grains on square 2'

  assert 2 -:!.0 square 2
)

square_test_03_ignore=: 1 NB. Change this value to 0 to run this test
test_square_test_03  =: monad define
  Description=: 'grains on square 3'

  assert 4 -:!.0 square 3
)

square_test_04_ignore=: 1 NB. Change this value to 0 to run this test
test_square_test_04  =: monad define
  Description=: 'grains on square 4'

  assert 8 -:!.0 square 4
)

square_test_05_ignore=: 1 NB. Change this value to 0 to run this test
test_square_test_05  =: monad define
  Description=: 'grains on square 16'

  assert 32768 -:!.0 square 16
)

square_test_06_ignore=: 1 NB. Change this value to 0 to run this test
test_square_test_06  =: monad define
  Description=: 'grains on square 32'

  assert 2147483648 -:!.0 square 32
)

square_test_07_ignore=: 1 NB. Change this value to 0 to run this test
test_square_test_07  =: monad define
  Description=: 'grains on square 64'

  assert 9223372036854775808x -:!.0 square 64
)

square_test_08_ignore=: 1 NB. Change this value to 0 to run this test
square_test_08_expect=: 'domain error'
test_square_test_08  =: monad define
  Description=: 'square 0 is invalid'

  assert 0 -: square 0
)

square_test_09_ignore=: 1 NB. Change this value to 0 to run this test
square_test_09_expect=: 'domain error'
test_square_test_09  =: monad define
  Description=: 'negative square is invalid'

  assert 0 -: square _1
)

square_test_10_ignore=: 1 NB. Change this value to 0 to run this test
square_test_10_expect=: 'domain error'
test_square_test_10  =: monad define
  Description=: 'square greater than 64 is invalid'

  assert 0 -: square 65
)

total_test_11_ignore=: 1 NB. Change this value to 0 to run this test
test_total_test_11  =: monad define
  Description=: 'returns the total number of grains on the board'

  assert 18446744073709551615x -:!.0 total ''
)

