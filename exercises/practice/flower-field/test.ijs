load 'flower-field.ijs'

annotate_test_01_ignore=: 0
test_annotate_test_01  =: monad define
    Description=: 'no rows'

  garden  =. 0 0$''
  expected=. 0 0$''
  assert expected -: annotate garden
)

annotate_test_02_ignore=: 1 NB. Change this value to 0 to run this test
test_annotate_test_02  =: monad define
    Description=: 'no columns'

  garden  =. ,:''
  expected=. ,:''
  assert expected -: annotate garden
)

annotate_test_03_ignore=: 1 NB. Change this value to 0 to run this test
test_annotate_test_03  =: monad define
    Description=: 'no flowers'

  garden  =. '   ','   ',:'   '
  expected=. '   ','   ',:'   '
  assert expected -: annotate garden
)

annotate_test_04_ignore=: 1 NB. Change this value to 0 to run this test
test_annotate_test_04  =: monad define
    Description=: 'garden full of flowers'

  garden  =. '***','***',:'***'
  expected=. '***','***',:'***'
  assert expected -: annotate garden
)

annotate_test_05_ignore=: 1 NB. Change this value to 0 to run this test
test_annotate_test_05  =: monad define
    Description=: 'flower surrounded by spaces'

  garden  =. '   ',' * ',:'   '
  expected=. '111','1*1',:'111'
  assert expected -: annotate garden
)

annotate_test_06_ignore=: 1 NB. Change this value to 0 to run this test
test_annotate_test_06  =: monad define
    Description=: 'space surrounded by flowers'

  garden  =. '***','* *',:'***'
  expected=. '***','*8*',:'***'
  assert expected -: annotate garden
)

annotate_test_07_ignore=: 1 NB. Change this value to 0 to run this test
test_annotate_test_07  =: monad define
    Description=: 'horizontal line'

  garden  =. ,:' * * '
  expected=. ,:'1*2*1'
  assert expected -: annotate garden
)

annotate_test_08_ignore=: 1 NB. Change this value to 0 to run this test
test_annotate_test_08  =: monad define
    Description=: 'horizontal line, flowers at edges'

  garden  =. ,:'*   *'
  expected=. ,:'*1 1*'
  assert expected -: annotate garden
)

annotate_test_09_ignore=: 1 NB. Change this value to 0 to run this test
test_annotate_test_09  =: monad define
    Description=: 'vertical line'

  garden  =. ' ','*',' ','*',:' '
  expected=. '1','*','2','*',:'1'
  assert expected -: annotate garden
)

annotate_test_10_ignore=: 1 NB. Change this value to 0 to run this test
test_annotate_test_10  =: monad define
    Description=: 'vertical line, flowers at edges'

  garden  =. '*',' ',' ',' ',:'*'
  expected=. '*','1',' ','1',:'*'
  assert expected -: annotate garden
)

annotate_test_11_ignore=: 1 NB. Change this value to 0 to run this test
test_annotate_test_11  =: monad define
    Description=: 'cross'

  garden  =. '  *  ','  *  ','*****','  *  ',:'  *  '
  expected=. ' 2*2 ','25*52','*****','25*52',:' 2*2 '
  assert expected -: annotate garden
)

annotate_test_12_ignore=: 1 NB. Change this value to 0 to run this test
test_annotate_test_12  =: monad define
    Description=: 'large garden'

  garden  =. ' *  * ','  *   ','    * ','   * *',' *  * ',:'      '
  expected=. '1*22*1','12*322',' 123*2','112*4*','1*22*2',:'111111'
  assert expected -: annotate garden
)

annotate_test_13_ignore=: 1 NB. Change this value to 0 to run this test
test_annotate_test_13  =: monad define
    Description=: 'multiple adjacent flowers'

  garden  =. ,:' ** '
  expected=. ,:'1**1'
  assert expected -: annotate garden
)

