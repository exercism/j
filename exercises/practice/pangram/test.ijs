load 'pangram.ijs'


is_pangram_test_01_ignore=: 0
test_is_pangram_test_01  =: monad define
  Description=: 'empty sentence'

  sentence=. ''
  expected=. 0
  assert expected -: is_pangram ''
)

is_pangram_test_02_ignore=: 1 NB. Change this value to 0 to run this test
test_is_pangram_test_02  =: monad define
  Description=: 'perfect lower case'

  sentence=. 'abcdefghijklmnopqrstuvwxyz'
  expected=. 1
  assert expected -: is_pangram 'abcdefghijklmnopqrstuvwxyz'
)

is_pangram_test_03_ignore=: 1 NB. Change this value to 0 to run this test
test_is_pangram_test_03  =: monad define
  Description=: 'only lower case'

  sentence=. 'the quick brown fox jumps over the lazy dog'
  expected=. 1
  assert expected -: is_pangram 'the quick brown fox jumps over the lazy dog'
)

is_pangram_test_04_ignore=: 1 NB. Change this value to 0 to run this test
test_is_pangram_test_04  =: monad define
  Description=: 'missing the letter ''x'''

  sentence=. 'a quick movement of the enemy will jeopardize five gunboats'
  expected=. 0
  assert expected -: is_pangram 'a quick movement of the enemy will jeopardize five gunboats'
)

is_pangram_test_05_ignore=: 1 NB. Change this value to 0 to run this test
test_is_pangram_test_05  =: monad define
  Description=: 'missing the letter ''h'''

  sentence=. 'five boxing wizards jump quickly at it'
  expected=. 0
  assert expected -: is_pangram 'five boxing wizards jump quickly at it'
)

is_pangram_test_06_ignore=: 1 NB. Change this value to 0 to run this test
test_is_pangram_test_06  =: monad define
  Description=: 'with underscores'

  sentence=. 'the_quick_brown_fox_jumps_over_the_lazy_dog'
  expected=. 1
  assert expected -: is_pangram 'the_quick_brown_fox_jumps_over_the_lazy_dog'
)

is_pangram_test_07_ignore=: 1 NB. Change this value to 0 to run this test
test_is_pangram_test_07  =: monad define
  Description=: 'with numbers'

  sentence=. 'the 1 quick brown fox jumps over the 2 lazy dogs'
  expected=. 1
  assert expected -: is_pangram 'the 1 quick brown fox jumps over the 2 lazy dogs'
)

is_pangram_test_08_ignore=: 1 NB. Change this value to 0 to run this test
test_is_pangram_test_08  =: monad define
  Description=: 'missing letters replaced by numbers'

  sentence=. '7h3 qu1ck brown fox jumps ov3r 7h3 lazy dog'
  expected=. 0
  assert expected -: is_pangram '7h3 qu1ck brown fox jumps ov3r 7h3 lazy dog'
)

is_pangram_test_09_ignore=: 1 NB. Change this value to 0 to run this test
test_is_pangram_test_09  =: monad define
  Description=: 'mixed case and punctuation'

  sentence=. '"Five quacking Zephyrs jolt my wax bed."'
  expected=. 1
  assert expected -: is_pangram '"Five quacking Zephyrs jolt my wax bed."'
)

is_pangram_test_10_ignore=: 1 NB. Change this value to 0 to run this test
test_is_pangram_test_10  =: monad define
  Description=: 'a-m and A-M are 26 different characters but not a pangram'

  sentence=. 'abcdefghijklm ABCDEFGHIJKLM'
  expected=. 0
  assert expected -: is_pangram 'abcdefghijklm ABCDEFGHIJKLM'
)
