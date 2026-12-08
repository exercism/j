load 'word-count.ijs'

count_words_test_01_ignore=: 0
test_count_words_test_01  =: monad define
    Description=: 'count one word'

  sentence=. 'word'
  expected=. (,<'word') ,. <"0 ] ,1
  assert expected -: count_words sentence
)

count_words_test_02_ignore=: 1 NB. Change this value to 0 to run this test
test_count_words_test_02  =: monad define
    Description=: 'count one of each word'

  sentence=. 'one of each'
  expected=. (<;._1 ' one of each') ,. <"0 ] 1 1 1
  assert expected -: count_words sentence
)

count_words_test_03_ignore=: 1 NB. Change this value to 0 to run this test
test_count_words_test_03  =: monad define
    Description=: 'multiple occurrences of a word'

  sentence=. 'one fish two fish red fish blue fish'
  expected=. (<;._1 ' one fish two red blue') ,. <"0 ] 1 4 1 1 1
  assert expected -: count_words sentence
)

count_words_test_04_ignore=: 1 NB. Change this value to 0 to run this test
test_count_words_test_04  =: monad define
    Description=: 'handles cramped lists'

  sentence=. 'one,two,three'
  expected=. (<;._1 ' one two three') ,. <"0 ] 1 1 1
  assert expected -: count_words sentence
)

count_words_test_05_ignore=: 1 NB. Change this value to 0 to run this test
test_count_words_test_05  =: monad define
    Description=: 'handles expanded lists'

  sentence=. 111 110 101 44 10 116 119 111 44 10 116 104 114 101 101{a.
  expected=. (<;._1 ' one two three') ,. <"0 ] 1 1 1
  assert expected -: count_words sentence
)

count_words_test_06_ignore=: 1 NB. Change this value to 0 to run this test
test_count_words_test_06  =: monad define
    Description=: 'ignore punctuation'

  sentence=. 'car: carpet as java: javascript!!&@$%^&'
  expected=. (<;._1 ' car carpet as java javascript') ,. <"0 ] 1 1 1 1 1
  assert expected -: count_words sentence
)

count_words_test_07_ignore=: 1 NB. Change this value to 0 to run this test
test_count_words_test_07  =: monad define
    Description=: 'include numbers'

  sentence=. 'testing, 1, 2 testing'
  expected=. (<;._1 ' testing 1 2') ,. <"0 ] 2 1 1
  assert expected -: count_words sentence
)

count_words_test_08_ignore=: 1 NB. Change this value to 0 to run this test
test_count_words_test_08  =: monad define
    Description=: 'normalize case'

  sentence=. 'go Go GO Stop stop'
  expected=. (<;._1 ' go stop') ,. <"0 ] 3 2
  assert expected -: count_words sentence
)

count_words_test_09_ignore=: 1 NB. Change this value to 0 to run this test
test_count_words_test_09  =: monad define
    Description=: 'with apostrophes'

  sentence=. '''First: don''t laugh. Then: don''t cry. You''re getting it.'''
  expected=. (<;._1 ' first don''t laugh then cry you''re getting it') ,. <"0 ] 1 2 1 1 1 1 1 1
  assert expected -: count_words sentence
)

count_words_test_10_ignore=: 1 NB. Change this value to 0 to run this test
test_count_words_test_10  =: monad define
    Description=: 'with quotations'

  sentence=. 'Joe can''t tell between ''large'' and large.'
  expected=. (<;._1 ' joe can''t tell between large and') ,. <"0 ] 1 1 1 1 2 1
  assert expected -: count_words sentence
)

count_words_test_11_ignore=: 1 NB. Change this value to 0 to run this test
test_count_words_test_11  =: monad define
    Description=: 'substrings from the beginning'

  sentence=. 'Joe can''t tell between app, apple and a.'
  expected=. (<;._1 ' joe can''t tell between app apple and a') ,. <"0 ] 8$1
  assert expected -: count_words sentence
)

count_words_test_12_ignore=: 1 NB. Change this value to 0 to run this test
test_count_words_test_12  =: monad define
    Description=: 'multiple spaces not detected as a word'

  sentence=. ' multiple   whitespaces'
  expected=. (<;._1 ' multiple whitespaces') ,. <"0 ] 1 1
  assert expected -: count_words sentence
)

count_words_test_13_ignore=: 1 NB. Change this value to 0 to run this test
test_count_words_test_13  =: monad define
    Description=: 'alternating word separators not detected as a word'

  sentence=. 44 10 44 111 110 101 44 10 32 44 116 119 111 32 10 32 39 116 104 114 101 101 39{a.
  expected=. (<;._1 ' one two three') ,. <"0 ] 1 1 1
  assert expected -: count_words sentence
)

count_words_test_14_ignore=: 1 NB. Change this value to 0 to run this test
test_count_words_test_14  =: monad define
    Description=: 'quotation for word with apostrophe'

  sentence=. 'can, can''t, ''can''t'''
  expected=. (<;._1 ' can can''t') ,. <"0 ] 1 2
  assert expected -: count_words sentence
)

