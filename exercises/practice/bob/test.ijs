load 'bob.ijs'


response_test_01_ignore=: 0
test_response_test_01  =: monad define
  Description=: 'asking a question'

  heyBob  =. 'Does this cryogenic chamber make me look fat?'
  expected=. 'Sure.'
  assert expected =&> response 'Does this cryogenic chamber make me look fat?'
)

response_test_02_ignore=: 1 NB. Change this value to 0 to run this test
test_response_test_02  =: monad define
  Description=: 'shouting'

  heyBob  =. 'WATCH OUT!'
  expected=. 'Whoa, chill out!'
  assert expected =&> response 'WATCH OUT!'
)

response_test_03_ignore=: 1 NB. Change this value to 0 to run this test
test_response_test_03  =: monad define
  Description=: 'forceful question'

  heyBob  =. 'WHAT''S GOING ON?'
  expected=. 'Calm down, I know what I''m doing!'
  assert expected =&> response 'WHAT''S GOING ON?'
)

response_test_04_ignore=: 1 NB. Change this value to 0 to run this test
test_response_test_04  =: monad define
  Description=: 'silence'

  heyBob  =. ''
  expected=. 'Fine. Be that way!'
  assert expected =&> response ''
)

response_test_05_ignore=: 1 NB. Change this value to 0 to run this test
test_response_test_05  =: monad define
  Description=: 'stating something'

  heyBob  =. 'Tom-ay-to, tom-aaaah-to.'
  expected=. 'Whatever.'
  assert expected =&> response 'Tom-ay-to, tom-aaaah-to.'
)

response_test_06_ignore=: 1 NB. Change this value to 0 to run this test
test_response_test_06  =: monad define
  Description=: 'asking a numeric question'

  heyBob  =. 'You are, what, like 15?'
  expected=. 'Sure.'
  assert expected =&> response 'You are, what, like 15?'
)

response_test_07_ignore=: 1 NB. Change this value to 0 to run this test
test_response_test_07  =: monad define
  Description=: 'asking gibberish'

  heyBob  =. 'fffbbcbeab?'
  expected=. 'Sure.'
  assert expected =&> response 'fffbbcbeab?'
)

response_test_08_ignore=: 1 NB. Change this value to 0 to run this test
test_response_test_08  =: monad define
  Description=: 'question with no letters'

  heyBob  =. '4?'
  expected=. 'Sure.'
  assert expected =&> response '4?'
)

response_test_09_ignore=: 1 NB. Change this value to 0 to run this test
test_response_test_09  =: monad define
  Description=: 'non-letters with question'

  heyBob  =. ':) ?'
  expected=. 'Sure.'
  assert expected =&> response ':) ?'
)

response_test_10_ignore=: 1 NB. Change this value to 0 to run this test
test_response_test_10  =: monad define
  Description=: 'prattling on'

  heyBob  =. 'Wait! Hang on. Are you going to be OK?'
  expected=. 'Sure.'
  assert expected =&> response 'Wait! Hang on. Are you going to be OK?'
)

response_test_11_ignore=: 1 NB. Change this value to 0 to run this test
test_response_test_11  =: monad define
  Description=: 'ending with whitespace'

  heyBob  =. 'Okay if like my  spacebar  quite a bit?   '
  expected=. 'Sure.'
  assert expected =&> response 'Okay if like my  spacebar  quite a bit?   '
)

response_test_12_ignore=: 1 NB. Change this value to 0 to run this test
test_response_test_12  =: monad define
  Description=: 'multiple line question'

  heyBob  =. LF,'Does this cryogenic chamber make',LF,' me look fat?'
  expected=. 'Sure.'
  assert expected =&> response LF,'Does this cryogenic chamber make',LF,' me look fat?'
)

response_test_13_ignore=: 1 NB. Change this value to 0 to run this test
test_response_test_13  =: monad define
  Description=: 'shouting gibberish'

  heyBob  =. 'FCECDFCAAB'
  expected=. 'Whoa, chill out!'
  assert expected =&> response 'FCECDFCAAB'
)

response_test_14_ignore=: 1 NB. Change this value to 0 to run this test
test_response_test_14  =: monad define
  Description=: 'shouting a statement containing a question mark'

  heyBob  =. 'DO LIONS EAT PEOPLE? AHHHHH.'
  expected=. 'Whoa, chill out!'
  assert expected =&> response 'DO LIONS EAT PEOPLE? AHHHHH.'
)

response_test_15_ignore=: 1 NB. Change this value to 0 to run this test
test_response_test_15  =: monad define
  Description=: 'shouting numbers'

  heyBob  =. '1, 2, 3 GO!'
  expected=. 'Whoa, chill out!'
  assert expected =&> response '1, 2, 3 GO!'
)

response_test_16_ignore=: 1 NB. Change this value to 0 to run this test
test_response_test_16  =: monad define
  Description=: 'shouting with special characters'

  heyBob  =. 'ZOMG THE %^*@#$(*^ ZOMBIES ARE COMING!!11!!1!'
  expected=. 'Whoa, chill out!'
  assert expected =&> response 'ZOMG THE %^*@#$(*^ ZOMBIES ARE COMING!!11!!1!'
)

response_test_17_ignore=: 1 NB. Change this value to 0 to run this test
test_response_test_17  =: monad define
  Description=: 'shouting with no exclamation mark'

  heyBob  =. 'I HATE THE DENTIST'
  expected=. 'Whoa, chill out!'
  assert expected =&> response 'I HATE THE DENTIST'
)

response_test_18_ignore=: 1 NB. Change this value to 0 to run this test
test_response_test_18  =: monad define
  Description=: 'prolonged silence'

  heyBob  =. '          '
  expected=. 'Fine. Be that way!'
  assert expected =&> response '          '
)

response_test_19_ignore=: 1 NB. Change this value to 0 to run this test
test_response_test_19  =: monad define
  Description=: 'alternate silence'

  heyBob  =. TAB,TAB,TAB,TAB,TAB,TAB,TAB,TAB,TAB,TAB
  expected=. 'Fine. Be that way!'
  assert expected =&> response TAB,TAB,TAB,TAB,TAB,TAB,TAB,TAB,TAB,TAB
)

response_test_20_ignore=: 1 NB. Change this value to 0 to run this test
test_response_test_20  =: monad define
  Description=: 'other whitespace'

  heyBob  =. LF,CR,' ',TAB
  expected=. 'Fine. Be that way!'
  assert expected =&> response LF,CR,' ',TAB
)

response_test_21_ignore=: 1 NB. Change this value to 0 to run this test
test_response_test_21  =: monad define
  Description=: 'talking forcefully'

  heyBob  =. 'Hi there!'
  expected=. 'Whatever.'
  assert expected =&> response 'Hi there!'
)

response_test_22_ignore=: 1 NB. Change this value to 0 to run this test
test_response_test_22  =: monad define
  Description=: 'using acronyms in regular speech'

  heyBob  =. 'It''s OK if you don''t want to go work for NASA.'
  expected=. 'Whatever.'
  assert expected =&> response 'It''s OK if you don''t want to go work for NASA.'
)

response_test_23_ignore=: 1 NB. Change this value to 0 to run this test
test_response_test_23  =: monad define
  Description=: 'no letters'

  heyBob  =. '1, 2, 3'
  expected=. 'Whatever.'
  assert expected =&> response '1, 2, 3'
)

response_test_24_ignore=: 1 NB. Change this value to 0 to run this test
test_response_test_24  =: monad define
  Description=: 'statement containing question mark'

  heyBob  =. 'Ending with ? means a question.'
  expected=. 'Whatever.'
  assert expected =&> response 'Ending with ? means a question.'
)

response_test_25_ignore=: 1 NB. Change this value to 0 to run this test
test_response_test_25  =: monad define
  Description=: 'starting with whitespace'

  heyBob  =. '         hmmmmmmm...'
  expected=. 'Whatever.'
  assert expected =&> response '         hmmmmmmm...'
)

response_test_26_ignore=: 1 NB. Change this value to 0 to run this test
test_response_test_26  =: monad define
  Description=: 'non-question ending with whitespace'

  heyBob  =. 'This is a statement ending with whitespace      '
  expected=. 'Whatever.'
  assert expected =&> response 'This is a statement ending with whitespace      '
)
