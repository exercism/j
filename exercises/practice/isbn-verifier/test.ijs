load 'isbn-verifier.ijs'


is_valid_test_01_ignore=: 0
test_is_valid_test_01  =: monad define
  Description=: 'valid isbn'

  isbn    =. '3-598-21508-8'
  expected=. 1
  assert expected -: isvalid '3-598-21508-8'
)

is_valid_test_02_ignore=: 1 NB. Change this value to 0 to run this test
test_is_valid_test_02  =: monad define
  Description=: 'invalid isbn check digit'

  isbn    =. '3-598-21508-9'
  expected=. 0
  assert expected -: isvalid '3-598-21508-9'
)

is_valid_test_03_ignore=: 1 NB. Change this value to 0 to run this test
test_is_valid_test_03  =: monad define
  Description=: 'valid isbn with a check digit of 10'

  isbn    =. '3-598-21507-X'
  expected=. 1
  assert expected -: isvalid '3-598-21507-X'
)

is_valid_test_04_ignore=: 1 NB. Change this value to 0 to run this test
test_is_valid_test_04  =: monad define
  Description=: 'check digit is a character other than X'

  isbn    =. '3-598-21507-A'
  expected=. 0
  assert expected -: isvalid '3-598-21507-A'
)

is_valid_test_05_ignore=: 1 NB. Change this value to 0 to run this test
test_is_valid_test_05  =: monad define
  Description=: 'invalid check digit in isbn is not treated as zero'

  isbn    =. '4-598-21507-B'
  expected=. 0
  assert expected -: isvalid '4-598-21507-B'
)

is_valid_test_06_ignore=: 1 NB. Change this value to 0 to run this test
test_is_valid_test_06  =: monad define
  Description=: 'invalid character in isbn is not treated as zero'

  isbn    =. '3-598-P1581-X'
  expected=. 0
  assert expected -: isvalid '3-598-P1581-X'
)

is_valid_test_07_ignore=: 1 NB. Change this value to 0 to run this test
test_is_valid_test_07  =: monad define
  Description=: 'X is only valid as a check digit'

  isbn    =. '3-598-2X507-9'
  expected=. 0
  assert expected -: isvalid '3-598-2X507-9'
)

is_valid_test_08_ignore=: 1 NB. Change this value to 0 to run this test
test_is_valid_test_08  =: monad define
  Description=: 'only one check digit is allowed'

  isbn    =. '3-598-21508-96'
  expected=. 0
  assert expected -: isvalid '3-598-21508-96'
)

is_valid_test_09_ignore=: 1 NB. Change this value to 0 to run this test
test_is_valid_test_09  =: monad define
  Description=: 'X is not substituted by the value 10'

  isbn    =. '3-598-2X507-5'
  expected=. 0
  assert expected -: isvalid '3-598-2X507-5'
)

is_valid_test_10_ignore=: 1 NB. Change this value to 0 to run this test
test_is_valid_test_10  =: monad define
  Description=: 'valid isbn without separating dashes'

  isbn    =. '3598215088'
  expected=. 1
  assert expected -: isvalid '3598215088'
)

is_valid_test_11_ignore=: 1 NB. Change this value to 0 to run this test
test_is_valid_test_11  =: monad define
  Description=: 'isbn without separating dashes and X as check digit'

  isbn    =. '359821507X'
  expected=. 1
  assert expected -: isvalid '359821507X'
)

is_valid_test_12_ignore=: 1 NB. Change this value to 0 to run this test
test_is_valid_test_12  =: monad define
  Description=: 'isbn without check digit and dashes'

  isbn    =. '359821507'
  expected=. 0
  assert expected -: isvalid '359821507'
)

is_valid_test_13_ignore=: 1 NB. Change this value to 0 to run this test
test_is_valid_test_13  =: monad define
  Description=: 'too long isbn and no dashes'

  isbn    =. '3598215078X'
  expected=. 0
  assert expected -: isvalid '3598215078X'
)

is_valid_test_14_ignore=: 1 NB. Change this value to 0 to run this test
test_is_valid_test_14  =: monad define
  Description=: 'too short isbn'

  isbn    =. '00'
  expected=. 0
  assert expected -: isvalid '00'
)

is_valid_test_15_ignore=: 1 NB. Change this value to 0 to run this test
test_is_valid_test_15  =: monad define
  Description=: 'isbn without check digit'

  isbn    =. '3-598-21507'
  expected=. 0
  assert expected -: isvalid '3-598-21507'
)

is_valid_test_16_ignore=: 1 NB. Change this value to 0 to run this test
test_is_valid_test_16  =: monad define
  Description=: 'check digit of X should not be used for 0'

  isbn    =. '3-598-21515-X'
  expected=. 0
  assert expected -: isvalid '3-598-21515-X'
)

is_valid_test_17_ignore=: 1 NB. Change this value to 0 to run this test
test_is_valid_test_17  =: monad define
  Description=: 'empty isbn'

  isbn    =. ''
  expected=. 0
  assert expected -: isvalid ''
)

is_valid_test_18_ignore=: 1 NB. Change this value to 0 to run this test
test_is_valid_test_18  =: monad define
  Description=: 'input is 9 characters'

  isbn    =. '134456729'
  expected=. 0
  assert expected -: isvalid '134456729'
)

is_valid_test_19_ignore=: 1 NB. Change this value to 0 to run this test
test_is_valid_test_19  =: monad define
  Description=: 'invalid characters are not ignored after checking length'

  isbn    =. '3132P34035'
  expected=. 0
  assert expected -: isvalid '3132P34035'
)

is_valid_test_20_ignore=: 1 NB. Change this value to 0 to run this test
test_is_valid_test_20  =: monad define
  Description=: 'invalid characters are not ignored before checking length'

  isbn    =. '3598P215088'
  expected=. 0
  assert expected -: isvalid '3598P215088'
)

is_valid_test_21_ignore=: 1 NB. Change this value to 0 to run this test
test_is_valid_test_21  =: monad define
  Description=: 'input is too long but contains a valid isbn'

  isbn    =. '98245726788'
  expected=. 0
  assert expected -: isvalid '98245726788'
)
