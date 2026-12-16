load 'matching-brackets.ijs'


is_paired_test_01_ignore=: 0
test_is_paired_test_01  =: monad define
  Description=: 'paired square brackets'

  value   =. '[]'
  expected=. 1
  assert expected -: is_paired '[]'
)

is_paired_test_02_ignore=: 1 NB. Change this value to 0 to run this test
test_is_paired_test_02  =: monad define
  Description=: 'empty string'

  value   =. ''
  expected=. 1
  assert expected -: is_paired ''
)

is_paired_test_03_ignore=: 1 NB. Change this value to 0 to run this test
test_is_paired_test_03  =: monad define
  Description=: 'unpaired brackets'

  value   =. '[['
  expected=. 0
  assert expected -: is_paired '[['
)

is_paired_test_04_ignore=: 1 NB. Change this value to 0 to run this test
test_is_paired_test_04  =: monad define
  Description=: 'wrong ordered brackets'

  value   =. '}{'
  expected=. 0
  assert expected -: is_paired '}{'
)

is_paired_test_05_ignore=: 1 NB. Change this value to 0 to run this test
test_is_paired_test_05  =: monad define
  Description=: 'wrong closing bracket'

  value   =. '{]'
  expected=. 0
  assert expected -: is_paired '{]'
)

is_paired_test_06_ignore=: 1 NB. Change this value to 0 to run this test
test_is_paired_test_06  =: monad define
  Description=: 'paired with whitespace'

  value   =. '{ }'
  expected=. 1
  assert expected -: is_paired '{ }'
)

is_paired_test_07_ignore=: 1 NB. Change this value to 0 to run this test
test_is_paired_test_07  =: monad define
  Description=: 'partially paired brackets'

  value   =. '{[])'
  expected=. 0
  assert expected -: is_paired '{[])'
)

is_paired_test_08_ignore=: 1 NB. Change this value to 0 to run this test
test_is_paired_test_08  =: monad define
  Description=: 'simple nested brackets'

  value   =. '{[]}'
  expected=. 1
  assert expected -: is_paired '{[]}'
)

is_paired_test_09_ignore=: 1 NB. Change this value to 0 to run this test
test_is_paired_test_09  =: monad define
  Description=: 'several paired brackets'

  value   =. '{}[]'
  expected=. 1
  assert expected -: is_paired '{}[]'
)

is_paired_test_10_ignore=: 1 NB. Change this value to 0 to run this test
test_is_paired_test_10  =: monad define
  Description=: 'paired and nested brackets'

  value   =. '([{}({}[])])'
  expected=. 1
  assert expected -: is_paired '([{}({}[])])'
)

is_paired_test_11_ignore=: 1 NB. Change this value to 0 to run this test
test_is_paired_test_11  =: monad define
  Description=: 'unopened closing brackets'

  value   =. '{[)][]}'
  expected=. 0
  assert expected -: is_paired '{[)][]}'
)

is_paired_test_12_ignore=: 1 NB. Change this value to 0 to run this test
test_is_paired_test_12  =: monad define
  Description=: 'unpaired and nested brackets'

  value   =. '([{])'
  expected=. 0
  assert expected -: is_paired '([{])'
)

is_paired_test_13_ignore=: 1 NB. Change this value to 0 to run this test
test_is_paired_test_13  =: monad define
  Description=: 'paired and wrong nested brackets'

  value   =. '[({]})'
  expected=. 0
  assert expected -: is_paired '[({]})'
)

is_paired_test_14_ignore=: 1 NB. Change this value to 0 to run this test
test_is_paired_test_14  =: monad define
  Description=: 'paired and wrong nested brackets but innermost are correct'

  value   =. '[({}])'
  expected=. 0
  assert expected -: is_paired '[({}])'
)

is_paired_test_15_ignore=: 1 NB. Change this value to 0 to run this test
test_is_paired_test_15  =: monad define
  Description=: 'paired and incomplete brackets'

  value   =. '{}['
  expected=. 0
  assert expected -: is_paired '{}['
)

is_paired_test_16_ignore=: 1 NB. Change this value to 0 to run this test
test_is_paired_test_16  =: monad define
  Description=: 'too many closing brackets'

  value   =. '[]]'
  expected=. 0
  assert expected -: is_paired '[]]'
)

is_paired_test_17_ignore=: 1 NB. Change this value to 0 to run this test
test_is_paired_test_17  =: monad define
  Description=: 'early unexpected brackets'

  value   =. ')()'
  expected=. 0
  assert expected -: is_paired ')()'
)

is_paired_test_18_ignore=: 1 NB. Change this value to 0 to run this test
test_is_paired_test_18  =: monad define
  Description=: 'early mismatched brackets'

  value   =. '{)()'
  expected=. 0
  assert expected -: is_paired '{)()'
)

is_paired_test_19_ignore=: 1 NB. Change this value to 0 to run this test
test_is_paired_test_19  =: monad define
  Description=: 'math expression'

  value   =. '(((185 + 223.85) * 15) - 543)/2'
  expected=. 1
  assert expected -: is_paired '(((185 + 223.85) * 15) - 543)/2'
)

is_paired_test_20_ignore=: 1 NB. Change this value to 0 to run this test
test_is_paired_test_20  =: monad define
  Description=: 'complex latex expression'

  value   =. '\left(\begin{array}{cc} \frac{1}{3} & x\\ \mathrm{e}^{x} &... x^2 \end{array}\right)'
  expected=. 1
  assert expected -: is_paired '\left(\begin{array}{cc} \frac{1}{3} & x\\ \mathrm{e}^{x} &... x^2 \end{array}\right)'
)
