load 'alphametics.ijs'

solve_test_01_ignore=: 0
test_solve_test_01  =: monad define
  Description=: 'puzzle with three letters'

  puzzle=. 'I + BB == ILL'
  NB. expected
  B=. 9
  I=. 1
  L=. 0
  assert ('BIL' ; 9 1 0) -: solve 'I + BB == ILL'
)

solve_test_02_ignore=: 1 NB. Change this value to 0 to run this test
test_solve_test_02  =: monad define
  Description=: 'solution must have unique value for each letter'
  
  puzzle  =. 'A == B'
  expected=. ''
  assert ('' ; i.0) -: solve 'A == B'
)

solve_test_03_ignore=: 1 NB. Change this value to 0 to run this test
test_solve_test_03  =: monad define
    Description=: 'leading zero solution is invalid'

  assert ('' ; i.0) -: solve 'ACA + DD == BD'
)

solve_test_04_ignore=: 1 NB. Change this value to 0 to run this test
test_solve_test_04  =: monad define
    Description=: 'puzzle with two digits final carry'

  assert ('ABC' ; 9 1 0) -: solve 'A + A + A + A + A + A + A + A + A + A + A + B == BCC'
)

solve_test_05_ignore=: 1 NB. Change this value to 0 to run this test
test_solve_test_05  =: monad define
    Description=: 'puzzle with four letters'

  assert ('AMOS' ; 9 1 0 2) -: solve 'AS + A == MOM'
)

solve_test_06_ignore=: 1 NB. Change this value to 0 to run this test
test_solve_test_06  =: monad define
    Description=: 'puzzle with six letters'

  assert ('AELNOT' ; 0 2 1 7 4 9) -: solve 'NO + NO + TOO == LATE'
)

solve_test_07_ignore=: 1 NB. Change this value to 0 to run this test
test_solve_test_07  =: monad define
    Description=: 'puzzle with seven letters'

  assert ('EGHILST' ; 4 2 5 0 1 9 7) -: solve 'HE + SEES + THE == LIGHT'
)

solve_test_08_ignore=: 1 NB. Change this value to 0 to run this test
test_solve_test_08  =: monad define
    Description=: 'puzzle with eight letters'

  assert ('DEMNORSY' ; 7 5 1 6 0 8 9 2) -: solve 'SEND + MORE == MONEY'
)

solve_test_09_ignore=: 1 NB. Change this value to 0 to run this test
test_solve_test_09  =: monad define
    Description=: 'puzzle with ten letters'

  assert ('ADEFGNORST' ; 5 3 4 7 8 0 2 1 6 9) -: solve 'AND + A + STRONG + OFFENSE + AS + A + GOOD == DEFENSE'
)

solve_test_10_ignore=: 1 NB. Change this value to 0 to run this test
test_solve_test_10  =: monad define
    Description=: 'puzzle with ten letters and 199 addends'

  assert ('AEFHILORST' ; 1 0 5 8 7 2 6 3 4 9) -: solve 'THIS + A + FIRE + THEREFORE + FOR + ALL + HISTORIES + I + TELL + A + TALE + THAT + FALSIFIES + ITS + TITLE + TIS + A + LIE + THE + TALE + OF + THE + LAST + FIRE + HORSES + LATE + AFTER + THE + FIRST + FATHERS + FORESEE + THE + HORRORS + THE + LAST + FREE + TROLL + TERRIFIES + THE + HORSES + OF + FIRE + THE + TROLL + RESTS + AT + THE + HOLE + OF + LOSSES + IT + IS + THERE + THAT + SHE + STORES + ROLES + OF + LEATHERS + AFTER + SHE + SATISFIES + HER + HATE + OFF + THOSE + FEARS + A + TASTE + RISES + AS + SHE + HEARS + THE + LEAST + FAR + HORSE + THOSE + FAST + HORSES + THAT + FIRST + HEAR + THE + TROLL + FLEE + OFF + TO + THE + FOREST + THE + HORSES + THAT + ALERTS + RAISE + THE + STARES + OF + THE + OTHERS + AS + THE + TROLL + ASSAILS + AT + THE + TOTAL + SHIFT + HER + TEETH + TEAR + HOOF + OFF + TORSO + AS + THE + LAST + HORSE + FORFEITS + ITS + LIFE + THE + FIRST + FATHERS + HEAR + OF + THE + HORRORS + THEIR + FEARS + THAT + THE + FIRES + FOR + THEIR + FEASTS + ARREST + AS + THE + FIRST + FATHERS + RESETTLE + THE + LAST + OF + THE + FIRE + HORSES + THE + LAST + TROLL + HARASSES + THE + FOREST + HEART + FREE + AT + LAST + OF + THE + LAST + TROLL + ALL + OFFER + THEIR + FIRE + HEAT + TO + THE + ASSISTERS + FAR + OFF + THE + TROLL + FASTS + ITS + LIFE + SHORTER + AS + STARS + RISE + THE + HORSES + REST + SAFE + AFTER + ALL + SHARE + HOT + FISH + AS + THEIR + AFFILIATES + TAILOR + A + ROOFS + FOR + THEIR + SAFE == FORTRESSES'
)

