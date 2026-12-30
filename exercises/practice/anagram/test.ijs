load 'anagram.ijs'


find_anagrams_test_01_ignore=: 0
test_find_anagrams_test_01  =: monad define
  Description=: 'no matches'

  subject   =. 'diaper'
  candidates=. 'hello';'world';'zombies';'pants'
  expected  =. ''
  assert expected -: ('diaper') find_anagrams 'hello';'world';'zombies';'pants'
)

find_anagrams_test_02_ignore=: 1 NB. Change this value to 0 to run this test
test_find_anagrams_test_02  =: monad define
  Description=: 'detects two anagrams'

  subject   =. 'solemn'
  candidates=. 'lemons';'cherry';'melons'
  expected  =. 'lemons';'melons'
  assert expected -: ('solemn') find_anagrams 'lemons';'cherry';'melons'
)

find_anagrams_test_03_ignore=: 1 NB. Change this value to 0 to run this test
test_find_anagrams_test_03  =: monad define
  Description=: 'does not detect anagram subsets'

  subject   =. 'good'
  candidates=. 'dog';'goody'
  expected  =. ''
  assert expected -: ('good') find_anagrams 'dog';'goody'
)

find_anagrams_test_04_ignore=: 1 NB. Change this value to 0 to run this test
test_find_anagrams_test_04  =: monad define
  Description=: 'detects anagram'

  subject   =. 'listen'
  candidates=. 'enlists';'google';'inlets';'banana'
  expected  =. ,<'inlets'
  assert expected -: ('listen') find_anagrams 'enlists';'google';'inlets';'banana'
)

find_anagrams_test_05_ignore=: 1 NB. Change this value to 0 to run this test
test_find_anagrams_test_05  =: monad define
  Description=: 'detects three anagrams'

  subject   =. 'allergy'
  candidates=. 'gallery';'ballerina';'regally';'clergy';'largely';'leading'
  expected  =. 'gallery';'regally';'largely'
  assert expected -: ('allergy') find_anagrams 'gallery';'ballerina';'regally';'clergy';'largely';'leading'
)

find_anagrams_test_06_ignore=: 1 NB. Change this value to 0 to run this test
test_find_anagrams_test_06  =: monad define
  Description=: 'detects multiple anagrams with different case'

  subject   =. 'nose'
  candidates=. 'Eons';'ONES'
  expected  =. 'Eons';'ONES'
  assert expected -: ('nose') find_anagrams 'Eons';'ONES'
)

find_anagrams_test_07_ignore=: 1 NB. Change this value to 0 to run this test
test_find_anagrams_test_07  =: monad define
  Description=: 'does not detect non-anagrams with identical checksum'

  subject   =. 'mass'
  candidates=. ,<'last'
  expected  =. ''
  assert expected -: ('mass') find_anagrams ,<'last'
)

find_anagrams_test_08_ignore=: 1 NB. Change this value to 0 to run this test
test_find_anagrams_test_08  =: monad define
  Description=: 'detects anagrams case-insensitively'

  subject   =. 'Orchestra'
  candidates=. 'cashregister';'Carthorse';'radishes'
  expected  =. ,<'Carthorse'
  assert expected -: ('Orchestra') find_anagrams 'cashregister';'Carthorse';'radishes'
)

find_anagrams_test_09_ignore=: 1 NB. Change this value to 0 to run this test
test_find_anagrams_test_09  =: monad define
  Description=: 'detects anagrams using case-insensitive subject'

  subject   =. 'Orchestra'
  candidates=. 'cashregister';'carthorse';'radishes'
  expected  =. ,<'carthorse'
  assert expected -: ('Orchestra') find_anagrams 'cashregister';'carthorse';'radishes'
)

find_anagrams_test_10_ignore=: 1 NB. Change this value to 0 to run this test
test_find_anagrams_test_10  =: monad define
  Description=: 'detects anagrams using case-insensitive possible matches'

  subject   =. 'orchestra'
  candidates=. 'cashregister';'Carthorse';'radishes'
  expected  =. ,<'Carthorse'
  assert expected -: ('orchestra') find_anagrams 'cashregister';'Carthorse';'radishes'
)

find_anagrams_test_11_ignore=: 1 NB. Change this value to 0 to run this test
test_find_anagrams_test_11  =: monad define
  Description=: 'does not detect an anagram if the original word is repeated'

  subject   =. 'go'
  candidates=. ,<'goGoGO'
  expected  =. ''
  assert expected -: ('go') find_anagrams ,<'goGoGO'
)

find_anagrams_test_12_ignore=: 1 NB. Change this value to 0 to run this test
test_find_anagrams_test_12  =: monad define
  Description=: 'anagrams must use all letters exactly once'

  subject   =. 'tapper'
  candidates=. ,<'patter'
  expected  =. ''
  assert expected -: ('tapper') find_anagrams ,<'patter'
)

find_anagrams_test_13_ignore=: 1 NB. Change this value to 0 to run this test
test_find_anagrams_test_13  =: monad define
  Description=: 'words are not anagrams of themselves'

  subject   =. 'BANANA'
  candidates=. ,<'BANANA'
  expected  =. ''
  assert expected -: ('BANANA') find_anagrams ,<'BANANA'
)

find_anagrams_test_14_ignore=: 1 NB. Change this value to 0 to run this test
test_find_anagrams_test_14  =: monad define
  Description=: 'words are not anagrams of themselves even if letter case is partially different'

  subject   =. 'BANANA'
  candidates=. ,<'Banana'
  expected  =. ''
  assert expected -: ('BANANA') find_anagrams ,<'Banana'
)

find_anagrams_test_15_ignore=: 1 NB. Change this value to 0 to run this test
test_find_anagrams_test_15  =: monad define
  Description=: 'words are not anagrams of themselves even if letter case is completely different'

  subject   =. 'BANANA'
  candidates=. ,<'banana'
  expected  =. ''
  assert expected -: ('BANANA') find_anagrams ,<'banana'
)

find_anagrams_test_16_ignore=: 1 NB. Change this value to 0 to run this test
test_find_anagrams_test_16  =: monad define
  Description=: 'words other than themselves can be anagrams'

  subject   =. 'LISTEN'
  candidates=. 'LISTEN';'Silent'
  expected  =. ,<'Silent'
  assert expected -: ('LISTEN') find_anagrams 'LISTEN';'Silent'
)

find_anagrams_test_17_ignore=: 1 NB. Change this value to 0 to run this test
test_find_anagrams_test_17  =: monad define
  Description=: 'different characters may have the same bytes'

  subject   =. 'a⬂'
  candidates=. ,<'€a'
  expected  =. ''
  assert expected -: ('a⬂') find_anagrams ,<'€a'
)
