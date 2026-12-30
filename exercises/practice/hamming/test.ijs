load 'hamming.ijs'


distance_test_01_ignore=: 0
test_distance_test_01  =: monad define
  Description=: 'empty strands'

  strand1 =. ''
  strand2 =. ''
  expected=. 0
  assert expected -: ('') distance ''
)

distance_test_02_ignore=: 1 NB. Change this value to 0 to run this test
test_distance_test_02  =: monad define
  Description=: 'single letter identical strands'

  strand1 =. ,'A'
  strand2 =. ,'A'
  expected=. 0
  assert expected -: (,'A') distance ,'A'
)

distance_test_03_ignore=: 1 NB. Change this value to 0 to run this test
test_distance_test_03  =: monad define
  Description=: 'single letter different strands'

  strand1 =. ,'G'
  strand2 =. ,'T'
  expected=. 1
  assert expected -: (,'G') distance ,'T'
)

distance_test_04_ignore=: 1 NB. Change this value to 0 to run this test
test_distance_test_04  =: monad define
  Description=: 'long identical strands'

  strand1 =. 'GGACTGAAATCTG'
  strand2 =. 'GGACTGAAATCTG'
  expected=. 0
  assert expected -: ('GGACTGAAATCTG') distance 'GGACTGAAATCTG'
)

distance_test_05_ignore=: 1 NB. Change this value to 0 to run this test
test_distance_test_05  =: monad define
  Description=: 'long different strands'

  strand1 =. 'GGACGGATTCTG'
  strand2 =. 'AGGACGGATTCT'
  expected=. 9
  assert expected -: ('GGACGGATTCTG') distance 'AGGACGGATTCT'
)

distance_test_06_ignore=: 1 NB. Change this value to 0 to run this test
distance_test_06_expect=: 'length error'
test_distance_test_06  =: monad define
  Description=: 'disallow first strand longer'

  strand1=. 'AATG'
  strand2=. 'AAA'
  ('AATG') distance 'AAA'
)

distance_test_07_ignore=: 1 NB. Change this value to 0 to run this test
distance_test_07_expect=: 'length error'
test_distance_test_07  =: monad define
  Description=: 'disallow second strand longer'

  strand1=. 'ATA'
  strand2=. 'AGTG'
  ('ATA') distance 'AGTG'
)

distance_test_08_ignore=: 1 NB. Change this value to 0 to run this test
distance_test_08_expect=: 'length error'
test_distance_test_08  =: monad define
  Description=: 'disallow empty first strand'

  strand1=. ''
  strand2=. ,'G'
  ('') distance ,'G'
)

distance_test_09_ignore=: 1 NB. Change this value to 0 to run this test
distance_test_09_expect=: 'length error'
test_distance_test_09  =: monad define
  Description=: 'disallow empty second strand'

  strand1=. ,'G'
  strand2=. ''
  (,'G') distance ''
)
