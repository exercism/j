load 'yacht.ijs'


score_test_01_ignore=: 0
test_score_test_01  =: monad define
  Description=: 'Yacht'

  dice    =. 5 5 5 5 5
  category=. 'yacht'
  expected=. 50
  assert expected -: 'yacht' score 5 5 5 5 5
)

score_test_02_ignore=: 1 NB. Change this value to 0 to run this test
test_score_test_02  =: monad define
  Description=: 'Not Yacht'

  dice    =. 1 3 3 2 5
  category=. 'yacht'
  expected=. 0
  assert expected -: 'yacht' score 1 3 3 2 5
)

score_test_03_ignore=: 1 NB. Change this value to 0 to run this test
test_score_test_03  =: monad define
  Description=: 'Ones'

  dice    =. 1 1 1 3 5
  category=. 'ones'
  expected=. 3
  assert expected -: 'ones' score 1 1 1 3 5
)

score_test_04_ignore=: 1 NB. Change this value to 0 to run this test
test_score_test_04  =: monad define
  Description=: 'Ones, out of order'

  dice    =. 3 1 1 5 1
  category=. 'ones'
  expected=. 3
  assert expected -: 'ones' score 3 1 1 5 1
)

score_test_05_ignore=: 1 NB. Change this value to 0 to run this test
test_score_test_05  =: monad define
  Description=: 'No ones'

  dice    =. 4 3 6 5 5
  category=. 'ones'
  expected=. 0
  assert expected -: 'ones' score 4 3 6 5 5
)

score_test_06_ignore=: 1 NB. Change this value to 0 to run this test
test_score_test_06  =: monad define
  Description=: 'Twos'

  dice    =. 2 3 4 5 6
  category=. 'twos'
  expected=. 2
  assert expected -: 'twos' score 2 3 4 5 6
)

score_test_07_ignore=: 1 NB. Change this value to 0 to run this test
test_score_test_07  =: monad define
  Description=: 'Fours'

  dice    =. 1 4 1 4 1
  category=. 'fours'
  expected=. 8
  assert expected -: 'fours' score 1 4 1 4 1
)

score_test_08_ignore=: 1 NB. Change this value to 0 to run this test
test_score_test_08  =: monad define
  Description=: 'Yacht counted as threes'

  dice    =. 3 3 3 3 3
  category=. 'threes'
  expected=. 15
  assert expected -: 'threes' score 3 3 3 3 3
)

score_test_09_ignore=: 1 NB. Change this value to 0 to run this test
test_score_test_09  =: monad define
  Description=: 'Yacht of 3s counted as fives'

  dice    =. 3 3 3 3 3
  category=. 'fives'
  expected=. 0
  assert expected -: 'fives' score 3 3 3 3 3
)

score_test_10_ignore=: 1 NB. Change this value to 0 to run this test
test_score_test_10  =: monad define
  Description=: 'Fives'

  dice    =. 1 5 3 5 3
  category=. 'fives'
  expected=. 10
  assert expected -: 'fives' score 1 5 3 5 3
)

score_test_11_ignore=: 1 NB. Change this value to 0 to run this test
test_score_test_11  =: monad define
  Description=: 'Sixes'

  dice    =. 2 3 4 5 6
  category=. 'sixes'
  expected=. 6
  assert expected -: 'sixes' score 2 3 4 5 6
)

score_test_12_ignore=: 1 NB. Change this value to 0 to run this test
test_score_test_12  =: monad define
  Description=: 'Full house two small, three big'

  dice    =. 2 2 4 4 4
  category=. 'full_house'
  expected=. 16
  assert expected -: 'full_house' score 2 2 4 4 4
)

score_test_13_ignore=: 1 NB. Change this value to 0 to run this test
test_score_test_13  =: monad define
  Description=: 'Full house three small, two big'

  dice    =. 5 3 3 5 3
  category=. 'full_house'
  expected=. 19
  assert expected -: 'full_house' score 5 3 3 5 3
)

score_test_14_ignore=: 1 NB. Change this value to 0 to run this test
test_score_test_14  =: monad define
  Description=: 'Two pair is not a full house'

  dice    =. 2 2 4 4 5
  category=. 'full_house'
  expected=. 0
  assert expected -: 'full_house' score 2 2 4 4 5
)

score_test_15_ignore=: 1 NB. Change this value to 0 to run this test
test_score_test_15  =: monad define
  Description=: 'Four of a kind is not a full house'

  dice    =. 1 4 4 4 4
  category=. 'full_house'
  expected=. 0
  assert expected -: 'full_house' score 1 4 4 4 4
)

score_test_16_ignore=: 1 NB. Change this value to 0 to run this test
test_score_test_16  =: monad define
  Description=: 'Yacht is not a full house'

  dice    =. 2 2 2 2 2
  category=. 'full_house'
  expected=. 0
  assert expected -: 'full_house' score 2 2 2 2 2
)

score_test_17_ignore=: 1 NB. Change this value to 0 to run this test
test_score_test_17  =: monad define
  Description=: 'Four of a Kind'

  dice    =. 6 6 4 6 6
  category=. 'four_of_a_kind'
  expected=. 24
  assert expected -: 'four_of_a_kind' score 6 6 4 6 6
)

score_test_18_ignore=: 1 NB. Change this value to 0 to run this test
test_score_test_18  =: monad define
  Description=: 'Yacht can be scored as Four of a Kind'

  dice    =. 3 3 3 3 3
  category=. 'four_of_a_kind'
  expected=. 12
  assert expected -: 'four_of_a_kind' score 3 3 3 3 3
)

score_test_19_ignore=: 1 NB. Change this value to 0 to run this test
test_score_test_19  =: monad define
  Description=: 'Full house is not Four of a Kind'

  dice    =. 3 3 3 5 5
  category=. 'four_of_a_kind'
  expected=. 0
  assert expected -: 'four_of_a_kind' score 3 3 3 5 5
)

score_test_20_ignore=: 1 NB. Change this value to 0 to run this test
test_score_test_20  =: monad define
  Description=: 'Little Straight'

  dice    =. 3 5 4 1 2
  category=. 'little_straight'
  expected=. 30
  assert expected -: 'little_straight' score 3 5 4 1 2
)

score_test_21_ignore=: 1 NB. Change this value to 0 to run this test
test_score_test_21  =: monad define
  Description=: 'Little Straight as Big Straight'

  dice    =. 1 2 3 4 5
  category=. 'big_straight'
  expected=. 0
  assert expected -: 'big_straight' score 1 2 3 4 5
)

score_test_22_ignore=: 1 NB. Change this value to 0 to run this test
test_score_test_22  =: monad define
  Description=: 'Four in order but not a little straight'

  dice    =. 1 1 2 3 4
  category=. 'little_straight'
  expected=. 0
  assert expected -: 'little_straight' score 1 1 2 3 4
)

score_test_23_ignore=: 1 NB. Change this value to 0 to run this test
test_score_test_23  =: monad define
  Description=: 'No pairs but not a little straight'

  dice    =. 1 2 3 4 6
  category=. 'little_straight'
  expected=. 0
  assert expected -: 'little_straight' score 1 2 3 4 6
)

score_test_24_ignore=: 1 NB. Change this value to 0 to run this test
test_score_test_24  =: monad define
  Description=: 'Minimum is 1, maximum is 5, but not a little straight'

  dice    =. 1 1 3 4 5
  category=. 'little_straight'
  expected=. 0
  assert expected -: 'little_straight' score 1 1 3 4 5
)

score_test_25_ignore=: 1 NB. Change this value to 0 to run this test
test_score_test_25  =: monad define
  Description=: 'Big Straight'

  dice    =. 4 6 2 5 3
  category=. 'big_straight'
  expected=. 30
  assert expected -: 'big_straight' score 4 6 2 5 3
)

score_test_26_ignore=: 1 NB. Change this value to 0 to run this test
test_score_test_26  =: monad define
  Description=: 'Big Straight as little straight'

  dice    =. 6 5 4 3 2
  category=. 'little_straight'
  expected=. 0
  assert expected -: 'little_straight' score 6 5 4 3 2
)

score_test_27_ignore=: 1 NB. Change this value to 0 to run this test
test_score_test_27  =: monad define
  Description=: 'No pairs but not a big straight'

  dice    =. 6 5 4 3 1
  category=. 'big_straight'
  expected=. 0
  assert expected -: 'big_straight' score 6 5 4 3 1
)

score_test_28_ignore=: 1 NB. Change this value to 0 to run this test
test_score_test_28  =: monad define
  Description=: 'Choice'

  dice    =. 3 3 5 6 6
  category=. 'choice'
  expected=. 23
  assert expected -: 'choice' score 3 3 5 6 6
)

score_test_29_ignore=: 1 NB. Change this value to 0 to run this test
test_score_test_29  =: monad define
  Description=: 'Yacht as choice'

  dice    =. 2 2 2 2 2
  category=. 'choice'
  expected=. 10
  assert expected -: 'choice' score 2 2 2 2 2
)
