load 'pig-latin.ijs'


translate_test_01_ignore=: 0
test_translate_test_01  =: monad define
  Description=: 'word beginning with a'

  phrase  =. 'apple'
  expected=. 'appleay'
  assert expected -: translate 'apple'
)

translate_test_02_ignore=: 1 NB. Change this value to 0 to run this test
test_translate_test_02  =: monad define
  Description=: 'word beginning with e'

  phrase  =. 'ear'
  expected=. 'earay'
  assert expected -: translate 'ear'
)

translate_test_03_ignore=: 1 NB. Change this value to 0 to run this test
test_translate_test_03  =: monad define
  Description=: 'word beginning with i'

  phrase  =. 'igloo'
  expected=. 'iglooay'
  assert expected -: translate 'igloo'
)

translate_test_04_ignore=: 1 NB. Change this value to 0 to run this test
test_translate_test_04  =: monad define
  Description=: 'word beginning with o'

  phrase  =. 'object'
  expected=. 'objectay'
  assert expected -: translate 'object'
)

translate_test_05_ignore=: 1 NB. Change this value to 0 to run this test
test_translate_test_05  =: monad define
  Description=: 'word beginning with u'

  phrase  =. 'under'
  expected=. 'underay'
  assert expected -: translate 'under'
)

translate_test_06_ignore=: 1 NB. Change this value to 0 to run this test
test_translate_test_06  =: monad define
  Description=: 'word beginning with a vowel and followed by a qu'

  phrase  =. 'equal'
  expected=. 'equalay'
  assert expected -: translate 'equal'
)

translate_test_07_ignore=: 1 NB. Change this value to 0 to run this test
test_translate_test_07  =: monad define
  Description=: 'word beginning with p'

  phrase  =. 'pig'
  expected=. 'igpay'
  assert expected -: translate 'pig'
)

translate_test_08_ignore=: 1 NB. Change this value to 0 to run this test
test_translate_test_08  =: monad define
  Description=: 'word beginning with k'

  phrase  =. 'koala'
  expected=. 'oalakay'
  assert expected -: translate 'koala'
)

translate_test_09_ignore=: 1 NB. Change this value to 0 to run this test
test_translate_test_09  =: monad define
  Description=: 'word beginning with x'

  phrase  =. 'xenon'
  expected=. 'enonxay'
  assert expected -: translate 'xenon'
)

translate_test_10_ignore=: 1 NB. Change this value to 0 to run this test
test_translate_test_10  =: monad define
  Description=: 'word beginning with q without a following u'

  phrase  =. 'qat'
  expected=. 'atqay'
  assert expected -: translate 'qat'
)

translate_test_11_ignore=: 1 NB. Change this value to 0 to run this test
test_translate_test_11  =: monad define
  Description=: 'word beginning with consonant and vowel containing qu'

  phrase  =. 'liquid'
  expected=. 'iquidlay'
  assert expected -: translate 'liquid'
)

translate_test_12_ignore=: 1 NB. Change this value to 0 to run this test
test_translate_test_12  =: monad define
  Description=: 'word beginning with ch'

  phrase  =. 'chair'
  expected=. 'airchay'
  assert expected -: translate 'chair'
)

translate_test_13_ignore=: 1 NB. Change this value to 0 to run this test
test_translate_test_13  =: monad define
  Description=: 'word beginning with qu'

  phrase  =. 'queen'
  expected=. 'eenquay'
  assert expected -: translate 'queen'
)

translate_test_14_ignore=: 1 NB. Change this value to 0 to run this test
test_translate_test_14  =: monad define
  Description=: 'word beginning with qu and a preceding consonant'

  phrase  =. 'square'
  expected=. 'aresquay'
  assert expected -: translate 'square'
)

translate_test_15_ignore=: 1 NB. Change this value to 0 to run this test
test_translate_test_15  =: monad define
  Description=: 'word beginning with th'

  phrase  =. 'therapy'
  expected=. 'erapythay'
  assert expected -: translate 'therapy'
)

translate_test_16_ignore=: 1 NB. Change this value to 0 to run this test
test_translate_test_16  =: monad define
  Description=: 'word beginning with thr'

  phrase  =. 'thrush'
  expected=. 'ushthray'
  assert expected -: translate 'thrush'
)

translate_test_17_ignore=: 1 NB. Change this value to 0 to run this test
test_translate_test_17  =: monad define
  Description=: 'word beginning with sch'

  phrase  =. 'school'
  expected=. 'oolschay'
  assert expected -: translate 'school'
)

translate_test_18_ignore=: 1 NB. Change this value to 0 to run this test
test_translate_test_18  =: monad define
  Description=: 'word beginning with yt'

  phrase  =. 'yttria'
  expected=. 'yttriaay'
  assert expected -: translate 'yttria'
)

translate_test_19_ignore=: 1 NB. Change this value to 0 to run this test
test_translate_test_19  =: monad define
  Description=: 'word beginning with xr'

  phrase  =. 'xray'
  expected=. 'xrayay'
  assert expected -: translate 'xray'
)

translate_test_20_ignore=: 1 NB. Change this value to 0 to run this test
test_translate_test_20  =: monad define
  Description=: 'y is treated like a consonant at the beginning of a word'

  phrase  =. 'yellow'
  expected=. 'ellowyay'
  assert expected -: translate 'yellow'
)

translate_test_21_ignore=: 1 NB. Change this value to 0 to run this test
test_translate_test_21  =: monad define
  Description=: 'y is treated like a vowel at the end of a consonant cluster'

  phrase  =. 'rhythm'
  expected=. 'ythmrhay'
  assert expected -: translate 'rhythm'
)

translate_test_22_ignore=: 1 NB. Change this value to 0 to run this test
test_translate_test_22  =: monad define
  Description=: 'y as second letter in two letter word'

  phrase  =. 'my'
  expected=. 'ymay'
  assert expected -: translate 'my'
)

translate_test_23_ignore=: 1 NB. Change this value to 0 to run this test
test_translate_test_23  =: monad define
  Description=: 'a whole phrase'

  phrase  =. 'why do squids enjoy xrays'
  expected=. 'ywhay oday idssquay enjoyay xraysay'
  assert expected -: translate 'why do squids enjoy xrays'
)
