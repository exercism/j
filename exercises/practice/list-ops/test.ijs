load 'list-ops.ijs'

append_test_01_ignore=: 0
test_append_test_01  =: monad define
    Description=: 'empty lists'

  list1   =. 0$00
  list2   =. 0$00
  expected=. 0$00
  assert expected -: list1 append list2
)

append_test_02_ignore=: 1 NB. Change this value to 0 to run this test
test_append_test_02  =: monad define
    Description=: 'list to empty list'

  list1   =. 0$00
  list2   =. 1 2 3 4
  expected=. 1 2 3 4
  assert expected -: list1 append list2
)

append_test_03_ignore=: 1 NB. Change this value to 0 to run this test
test_append_test_03  =: monad define
    Description=: 'empty list to list'

  list1   =. 1 2 3 4
  list2   =. 0$00
  expected=. 1 2 3 4
  assert expected -: list1 append list2
)

append_test_04_ignore=: 1 NB. Change this value to 0 to run this test
test_append_test_04  =: monad define
    Description=: 'non-empty lists'

  list1   =. 1 2
  list2   =. 2 3 4 5
  expected=. 1 2 2 3 4 5
  assert expected -: list1 append list2
)

concat_test_05_ignore=: 1 NB. Change this value to 0 to run this test
test_concat_test_05  =: monad define
    Description=: 'empty list'

  lists   =. 0$00
  expected=. 0$00
  assert expected -: concat lists
)

concat_test_06_ignore=: 1 NB. Change this value to 0 to run this test
test_concat_test_06  =: monad define
    Description=: 'list of lists'

  lists   =. 1 2;(,3);(0$00);4 5 6
  expected=. 1 2 3 4 5 6
  assert expected -: concat lists
)

concat_test_07_ignore=: 1 NB. Change this value to 0 to run this test
test_concat_test_07  =: monad define
    Description=: 'list of nested lists'

  lists   =. (<(,1);,2),(<,<,3),(<,<0$00),<,<4 5 6
  expected=. (,1);(,2);(,3);(0$00);4 5 6
  assert expected -: concat lists
)

filter_test_08_ignore=: 1 NB. Change this value to 0 to run this test
test_filter_test_08  =: monad define
    Description=: 'empty list'

  list    =. 0$00
  expected=. 0$00
  assert expected -: (2&|) filter list
)

filter_test_09_ignore=: 1 NB. Change this value to 0 to run this test
test_filter_test_09  =: monad define
    Description=: 'non-empty list'

  list    =. 1 2 3 5
  expected=. 1 3 5
  assert expected -: (2&|) filter list
)

length_test_10_ignore=: 1 NB. Change this value to 0 to run this test
test_length_test_10  =: monad define
    Description=: 'empty list'

  list    =. 0$00
  expected=. 0
  assert expected -: length list
)

length_test_11_ignore=: 1 NB. Change this value to 0 to run this test
test_length_test_11  =: monad define
    Description=: 'non-empty list'

  list    =. 1 2 3 4
  expected=. 4
  assert expected -: length list
)

map_test_12_ignore=: 1 NB. Change this value to 0 to run this test
test_map_test_12  =: monad define
    Description=: 'empty list'

  list    =. 0$00
  expected=. 0$00
  assert expected -: >: map list
)

map_test_13_ignore=: 1 NB. Change this value to 0 to run this test
test_map_test_13  =: monad define
    Description=: 'non-empty list'

  list    =. 1 3 5 7
  expected=. 2 4 6 8
  assert expected -: >: map list
)

foldl_test_14_ignore=: 1 NB. Change this value to 0 to run this test
test_foldl_test_14  =: monad define
    Description=: 'empty list'

  list    =. 0$00
  initial =. 2
  expected=. 2
  assert expected -: initial * foldl list
)

foldl_test_15_ignore=: 1 NB. Change this value to 0 to run this test
test_foldl_test_15  =: monad define
    Description=: 'direction independent function applied to non-empty list'

  list    =. 1 2 3 4
  initial =. 5
  expected=. 15
  assert expected -: initial + foldl list
)

foldl_test_16_ignore=: 1 NB. Change this value to 0 to run this test
test_foldl_test_16  =: monad define
    Description=: 'direction dependent function applied to non-empty list'

  list    =. 1 2 3 4
  initial =. 24
  expected=. 64
  assert expected -: initial %~ foldl list
)

foldr_test_17_ignore=: 1 NB. Change this value to 0 to run this test
test_foldr_test_17  =: monad define
    Description=: 'empty list'

  list    =. 0$00
  initial =. 2
  expected=. 2
  assert expected -: initial * foldr list
)

foldr_test_18_ignore=: 1 NB. Change this value to 0 to run this test
test_foldr_test_18  =: monad define
    Description=: 'direction independent function applied to non-empty list'

  list    =. 1 2 3 4
  initial =. 5
  expected=. 15
  assert expected -: initial + foldr list
)

foldr_test_19_ignore=: 1 NB. Change this value to 0 to run this test
test_foldr_test_19  =: monad define
    Description=: 'direction dependent function applied to non-empty list'

  list    =. 1 2 3 4
  initial =. 24
  expected=. 9
  assert expected -: initial %~ foldr list
)

reverse_test_20_ignore=: 1 NB. Change this value to 0 to run this test
test_reverse_test_20  =: monad define
    Description=: 'empty list'

  list    =. 0$00
  expected=. 0$00
  assert expected -: reverse list
)
reverse_test_21_ignore=: 1 NB. Change this value to 0 to run this test
test_reverse_test_21  =: monad define
    Description=: 'non-empty even-length list'

  list    =. 1 3 5 7
  expected=. 7 5 3 1
  assert expected -: reverse list
)
reverse_test_22_ignore=: 1 NB. Change this value to 0 to run this test
test_reverse_test_22  =: monad define
    Description=: 'non-empty odd-length list'

  list    =. 1 3 5 7 9 11 13
  expected=. 13 11 9 7 5 3 1
  assert expected -: reverse list
)
reverse_test_23_ignore=: 1 NB. Change this value to 0 to run this test
test_reverse_test_23  =: monad define
    Description=: 'list of lists is not flattened'

  list    =. 1 2;(,3);(0$00);4 5 6
  expected=. 4 5 6;(0$00);(,3);1 2
  assert expected -: reverse list
)
