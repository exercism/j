load 'saddle-points.ijs'

saddle_points_test_01_ignore=: 0
test_saddle_points_test_01  =: monad define
    Description=: 'Can identify single saddle point'

  matrix  =. 9 8 7 , 5 3 2 ,: 6 6 7
  expected=. 1 2 $ 1 0
  assert (/:~ expected) -: /:~ saddle_points matrix
)

saddle_points_test_02_ignore=: 1 NB. Change this value to 0 to run this test
test_saddle_points_test_02  =: monad define
    Description=: 'Can identify that empty matrix has no saddle points'

  matrix  =. 1 0 $ 0
  expected=. 0 2 $ 0
  assert (/:~ expected) -: /:~ saddle_points matrix
)

saddle_points_test_03_ignore=: 1 NB. Change this value to 0 to run this test
test_saddle_points_test_03  =: monad define
    Description=: 'Can identify lack of saddle points when there are none'

  matrix  =. 1 2 3 , 3 1 2 ,: 2 3 1
  expected=. 0 2 $ 0
  assert (/:~ expected) -: /:~ saddle_points matrix
)

saddle_points_test_04_ignore=: 1 NB. Change this value to 0 to run this test
test_saddle_points_test_04  =: monad define
    Description=: 'Can identify multiple saddle points in a column'

  matrix  =. 4 5 4 , 3 5 5 ,: 1 5 4
  expected=. 3 2 $ 0 1 1 1 2 1
  assert (/:~ expected) -: /:~ saddle_points matrix
)

saddle_points_test_05_ignore=: 1 NB. Change this value to 0 to run this test
test_saddle_points_test_05  =: monad define
    Description=: 'Can identify multiple saddle points in a row'

  matrix  =. 6 7 8 , 5 5 5 ,: 7 5 6
  expected=. 3 2 $ 1 0 1 1 1 2
  assert (/:~ expected) -: /:~ saddle_points matrix
)

saddle_points_test_06_ignore=: 1 NB. Change this value to 0 to run this test
test_saddle_points_test_06  =: monad define
    Description=: 'Can identify saddle point in bottom right corner'

  matrix  =. 8 7 9 , 6 7 6 ,: 3 2 5
  expected=. 1 2 $ 2 2
  assert (/:~ expected) -: /:~ saddle_points matrix
)

saddle_points_test_07_ignore=: 1 NB. Change this value to 0 to run this test
test_saddle_points_test_07  =: monad define
    Description=: 'Can identify saddle points in a non square matrix'

  matrix  =. 3 1 3 ,: 3 2 4
  expected=. 2 2 $ 0 2 0 0
  assert (/:~ expected) -: /:~ saddle_points matrix
)

saddle_points_test_08_ignore=: 1 NB. Change this value to 0 to run this test
test_saddle_points_test_08  =: monad define
    Description=: 'Can identify that saddle points in a single column matrix are those with the minimum value'

  matrix  =. 4 1 $ 2 1 4 1
  expected=. 2 2 $ 1 0 3 0
  assert (/:~ expected) -: /:~ saddle_points matrix
)

saddle_points_test_09_ignore=: 1 NB. Change this value to 0 to run this test
test_saddle_points_test_09  =: monad define
    Description=: 'Can identify that saddle points in a single row matrix are those with the maximum value'

  matrix  =. ,: 2 5 3 5
  expected=. 2 2 $ 0 1 0 3
  assert (/:~ expected) -: /:~ saddle_points matrix
)

