load 'crypto-square.ijs'


ciphertext_test_01_ignore=: 0
test_ciphertext_test_01  =: monad define
  Description=: 'empty plaintext results in an empty ciphertext'

  plaintext=. ''
  expected =. ''
  assert expected -: ciphertext ''
)

ciphertext_test_02_ignore=: 1 NB. Change this value to 0 to run this test
test_ciphertext_test_02  =: monad define
  Description=: 'normalization results in empty plaintext'

  plaintext=. '... --- ...'
  expected =. ''
  assert expected -: ciphertext '... --- ...'
)

ciphertext_test_03_ignore=: 1 NB. Change this value to 0 to run this test
test_ciphertext_test_03  =: monad define
  Description=: 'Lowercase'

  plaintext=. ,'A'
  expected =. ,'a'
  assert expected -: ciphertext ,'A'
)

ciphertext_test_04_ignore=: 1 NB. Change this value to 0 to run this test
test_ciphertext_test_04  =: monad define
  Description=: 'Remove spaces'

  plaintext=. '  b '
  expected =. ,'b'
  assert expected -: ciphertext '  b '
)

ciphertext_test_05_ignore=: 1 NB. Change this value to 0 to run this test
test_ciphertext_test_05  =: monad define
  Description=: 'Remove punctuation'

  plaintext=. '@1,%!'
  expected =. ,'1'
  assert expected -: ciphertext '@1,%!'
)

ciphertext_test_06_ignore=: 1 NB. Change this value to 0 to run this test
test_ciphertext_test_06  =: monad define
  Description=: '9 character plaintext results in 3 chunks of 3 characters'

  plaintext=. 'This is fun!'
  expected =. 'tsf hiu isn'
  assert expected -: ciphertext 'This is fun!'
)

ciphertext_test_07_ignore=: 1 NB. Change this value to 0 to run this test
test_ciphertext_test_07  =: monad define
  Description=: '8 character plaintext results in 3 chunks, the last one with a trailing space'

  plaintext=. 'Chill out.'
  expected =. 'clu hlt io '
  assert expected -: ciphertext 'Chill out.'
)

ciphertext_test_08_ignore=: 1 NB. Change this value to 0 to run this test
test_ciphertext_test_08  =: monad define
  Description=: '54 character plaintext results in 8 chunks, the last two with trailing spaces'

  plaintext=. 'If man was meant to stay on the ground, god would have given us roots.'
  expected =. 'imtgdvs fearwer mayoogo anouuio ntnnlvt wttddes aohghn  sseoau '
  assert expected -: ciphertext 'If man was meant to stay on the ground, god would have given us roots.'
)
