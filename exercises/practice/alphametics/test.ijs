load 'alphametics.ijs'

solve_test_01_ignore=: 0
test_solve_test_01  =: monad define
  Description=: 'puzzle with three letters'

  assert ('IBL' ; 1 9 0) -: solve 'I + BB == ILL'
)

solve_test_02_ignore=: 1 NB. Change this value to 0 to run this test
test_solve_test_02  =: monad define
  Description=: 'solution must have unique value for each letter'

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

  assert ('ASMO' ; 9 2 1 0) -: solve 'AS + A == MOM'
)

solve_test_06_ignore=: 1 NB. Change this value to 0 to run this test
test_solve_test_06  =: monad define
  Description=: 'puzzle with six letters'

  assert ('NOTLAE' ; 7 4 9 1 0 2) -: solve 'NO + NO + TOO == LATE'
)

solve_test_07_ignore=: 1 NB. Change this value to 0 to run this test
test_solve_test_07  =: monad define
  Description=: 'puzzle with seven letters'

  assert ('HESTLIG' ; 5 4 9 7 1 0 2) -: solve 'HE + SEES + THE == LIGHT'
)

solve_test_08_ignore=: 1 NB. Change this value to 0 to run this test
test_solve_test_08  =: monad define
  Description=: 'puzzle with eight letters'

  assert ('SENDMORY' ; 9 5 6 7 1 0 8 2) -: solve 'SEND + MORE == MONEY'
)

solve_test_09_ignore=: 1 NB. Change this value to 0 to run this test
test_solve_test_09  =: monad define
  Description=: 'puzzle with ten letters'

  assert ('ANDSTROGFE' ; 5 0 3 6 9 1 2 8 7 4) -: solve 'AND + A + STRONG + OFFENSE + AS + A + GOOD == DEFENSE'
)

solve_test_10_ignore=: 1 NB. Change this value to 0 to run this test
test_solve_test_10  =: monad define
  Description=: 'puzzle with ten letters and 199 addends'

  assert ('THISAFREOL' ; 9 8 7 4 1 5 3 0 6 2) -: solve 'THIS + A + FIRE + THEREFORE + FOR + ALL + HISTORIES + I + TELL + A + TALE + THAT + FALSIFIES + ITS + TITLE + TIS + A + LIE + THE + TALE + OF + THE + LAST + FIRE + HORSES + LATE + AFTER + THE + FIRST + FATHERS + FORESEE + THE + HORRORS + THE + LAST + FREE + TROLL + TERRIFIES + THE + HORSES + OF + FIRE + THE + TROLL + RESTS + AT + THE + HOLE + OF + LOSSES + IT + IS + THERE + THAT + SHE + STORES + ROLES + OF + LEATHERS + AFTER + SHE + SATISFIES + HER + HATE + OFF + THOSE + FEARS + A + TASTE + RISES + AS + SHE + HEARS + THE + LEAST + FAR + HORSE + THOSE + FAST + HORSES + THAT + FIRST + HEAR + THE + TROLL + FLEE + OFF + TO + THE + FOREST + THE + HORSES + THAT + ALERTS + RAISE + THE + STARES + OF + THE + OTHERS + AS + THE + TROLL + ASSAILS + AT + THE + TOTAL + SHIFT + HER + TEETH + TEAR + HOOF + OFF + TORSO + AS + THE + LAST + HORSE + FORFEITS + ITS + LIFE + THE + FIRST + FATHERS + HEAR + OF + THE + HORRORS + THEIR + FEARS + THAT + THE + FIRES + FOR + THEIR + FEASTS + ARREST + AS + THE + FIRST + FATHERS + RESETTLE + THE + LAST + OF + THE + FIRE + HORSES + THE + LAST + TROLL + HARASSES + THE + FOREST + HEART + FREE + AT + LAST + OF + THE + LAST + TROLL + ALL + OFFER + THEIR + FIRE + HEAT + TO + THE + ASSISTERS + FAR + OFF + THE + TROLL + FASTS + ITS + LIFE + SHORTER + AS + STARS + RISE + THE + HORSES + REST + SAFE + AFTER + ALL + SHARE + HOT + FISH + AS + THEIR + AFFILIATES + TAILOR + A + ROOFS + FOR + THEIR + SAFE == FORTRESSES'
)

