load 'series.ijs'

slices_test_01_ignore=: 0
test_slices_test_01  =: monad define
  Description=: 'slices of one from one'

  series      =. ,'1'
  slice_length=. 1
  expected    =. ,:,'1'
  assert expected -: slice_length slices series
)

slices_test_02_ignore=: 1 NB. Change this value to 0 to run this test
test_slices_test_02  =: monad define
  Description=: 'slices of one from two'

  series      =. '12'
  slice_length=. 1
  expected    =. '1',:'2'
  assert expected -: slice_length slices series
)

slices_test_03_ignore=: 1 NB. Change this value to 0 to run this test
test_slices_test_03  =: monad define
  Description=: 'slices of two'

  series      =. '35'
  slice_length=. 2
  expected    =. ,:'35'
  assert expected -: slice_length slices series
)

slices_test_04_ignore=: 1 NB. Change this value to 0 to run this test
test_slices_test_04  =: monad define
  Description=: 'slices of two overlap'

  series      =. '9142'
  slice_length=. 2
  expected    =. '91','14',:'42'
  assert expected -: slice_length slices series
)

slices_test_05_ignore=: 1 NB. Change this value to 0 to run this test
test_slices_test_05  =: monad define
  Description=: 'slices can include duplicates'

  series      =. '777777'
  slice_length=. 3
  expected    =. '777','777','777',:'777'
  assert expected -: slice_length slices series
)

slices_test_06_ignore=: 1 NB. Change this value to 0 to run this test
test_slices_test_06  =: monad define
  Description=: 'slices of a long series'

  series      =. '918493904243'
  slice_length=. 5
  expected    =. '91849','18493','84939','49390','93904','39042','90424',:'04243'
  assert expected -: slice_length slices series
)

slices_test_07_ignore=: 1 NB. Change this value to 0 to run this test
slices_test_07_expect=: 'domain error'
test_slices_test_07  =: monad define
  Description=: 'slice length is too large'

  series      =. '12345'
  slice_length=. 6
  assert 0 = # slice_length slices series
)

slices_test_08_ignore=: 1 NB. Change this value to 0 to run this test
slices_test_08_expect=: 'domain error'
test_slices_test_08  =: monad define
  Description=: 'slice length is way too large'

  series      =. '12345'
  slice_length=. 42
  assert 0 = # slice_length slices series
)

slices_test_09_ignore=: 1 NB. Change this value to 0 to run this test
slices_test_09_expect=: 'domain error'
test_slices_test_09  =: monad define
  Description=: 'slice length cannot be zero'

  series      =. '12345'
  slice_length=. 0
  assert 0 = # slice_length slices series
)

slices_test_10_ignore=: 1 NB. Change this value to 0 to run this test
slices_test_10_expect=: 'domain error'
test_slices_test_10  =: monad define
  Description=: 'slice length cannot be negative'

  series      =. '123'
  slice_length=. _1
  assert 0 = # slice_length slices series
)

slices_test_11_ignore=: 1 NB. Change this value to 0 to run this test
slices_test_11_expect=: 'domain error'
test_slices_test_11  =: monad define
  Description=: 'empty series is invalid'

  series      =. ''
  slice_length=. 1
  assert 0 = # slice_length slices series
)

