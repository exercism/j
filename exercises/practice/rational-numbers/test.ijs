load 'rational-numbers.ijs'

before_all=: monad define
  equal=: (128 = 3!:0)@] *. -:
  0
)

add_test_01_ignore=: 0
test_add_test_01  =: monad define
    Description=: 'Add two positive rational numbers'

  r1      =. 1r2
  r2      =. 2r3
  expected=. 7r6
  assert expected equal r1 add r2
)

add_test_02_ignore=: 1 NB. Change this value to 0 to run this test
test_add_test_02  =: monad define
    Description=: 'Add a positive rational number and a negative rational number'

  r1      =. 1r2
  r2      =. _2r3
  expected=. _1r6
  assert expected equal r1 add r2
)

add_test_03_ignore=: 1 NB. Change this value to 0 to run this test
test_add_test_03  =: monad define
    Description=: 'Add two negative rational numbers'

  r1      =. _1r2
  r2      =. _2r3
  expected=. _7r6
  assert expected equal r1 add r2
)

add_test_04_ignore=: 1 NB. Change this value to 0 to run this test
test_add_test_04  =: monad define
    Description=: 'Add a rational number to its additive inverse'

  r1      =. 1r2
  r2      =. _1r2
  expected=. 0r1
  assert expected equal r1 add r2
)

sub_test_05_ignore=: 1 NB. Change this value to 0 to run this test
test_sub_test_05  =: monad define
    Description=: 'Subtract two positive rational numbers'

  r1      =. 1r2
  r2      =. 2r3
  expected=. _1r6
  assert expected equal r1 sub r2
)

sub_test_06_ignore=: 1 NB. Change this value to 0 to run this test
test_sub_test_06  =: monad define
    Description=: 'Subtract a positive rational number and a negative rational number'

  r1      =. 1r2
  r2      =. _2r3
  expected=. 7r6
  assert expected equal r1 sub r2
)

sub_test_07_ignore=: 1 NB. Change this value to 0 to run this test
test_sub_test_07  =: monad define
    Description=: 'Subtract two negative rational numbers'

  r1      =. _1r2
  r2      =. _2r3
  expected=. 1r6
  assert expected equal r1 sub r2
)

sub_test_08_ignore=: 1 NB. Change this value to 0 to run this test
test_sub_test_08  =: monad define
    Description=: 'Subtract a rational number from itself'

  r1      =. 1r2
  r2      =. 1r2
  expected=. 0r1
  assert expected equal r1 sub r2
)

mul_test_09_ignore=: 1 NB. Change this value to 0 to run this test
test_mul_test_09  =: monad define
    Description=: 'Multiply two positive rational numbers'

  r1      =. 1r2
  r2      =. 2r3
  expected=. 1r3
  assert expected equal r1 mul r2
)

mul_test_10_ignore=: 1 NB. Change this value to 0 to run this test
test_mul_test_10  =: monad define
    Description=: 'Multiply a negative rational number by a positive rational number'

  r1      =. _1r2
  r2      =. 2r3
  expected=. _1r3
  assert expected equal r1 mul r2
)

mul_test_11_ignore=: 1 NB. Change this value to 0 to run this test
test_mul_test_11  =: monad define
    Description=: 'Multiply two negative rational numbers'

  r1      =. _1r2
  r2      =. _2r3
  expected=. 1r3
  assert expected equal r1 mul r2
)

mul_test_12_ignore=: 1 NB. Change this value to 0 to run this test
test_mul_test_12  =: monad define
    Description=: 'Multiply a rational number by its reciprocal'

  r1      =. 1r2
  r2      =. 2r1
  expected=. 1r1
  assert expected equal r1 mul r2
)

mul_test_13_ignore=: 1 NB. Change this value to 0 to run this test
test_mul_test_13  =: monad define
    Description=: 'Multiply a rational number by 1'

  r1      =. 1r2
  r2      =. 1r1
  expected=. 1r2
  assert expected equal r1 mul r2
)

mul_test_14_ignore=: 1 NB. Change this value to 0 to run this test
test_mul_test_14  =: monad define
    Description=: 'Multiply a rational number by 0'

  r1      =. 1r2
  r2      =. 0r1
  expected=. 0r1
  assert expected equal r1 mul r2
)

div_test_15_ignore=: 1 NB. Change this value to 0 to run this test
test_div_test_15  =: monad define
    Description=: 'Divide two positive rational numbers'

  r1      =. 1r2
  r2      =. 2r3
  expected=. 3r4
  assert expected equal r1 div r2
)

div_test_16_ignore=: 1 NB. Change this value to 0 to run this test
test_div_test_16  =: monad define
    Description=: 'Divide a positive rational number by a negative rational number'

  r1      =. 1r2
  r2      =. _2r3
  expected=. _3r4
  assert expected equal r1 div r2
)

div_test_17_ignore=: 1 NB. Change this value to 0 to run this test
test_div_test_17  =: monad define
    Description=: 'Divide two negative rational numbers'

  r1      =. _1r2
  r2      =. _2r3
  expected=. 3r4
  assert expected equal r1 div r2
)

div_test_18_ignore=: 1 NB. Change this value to 0 to run this test
test_div_test_18  =: monad define
    Description=: 'Divide a rational number by 1'

  r1      =. 1r2
  r2      =. 1r1
  expected=. 1r2
  assert expected equal r1 div r2
)

abs_test_19_ignore=: 1 NB. Change this value to 0 to run this test
test_abs_test_19  =: monad define
    Description=: 'Absolute value of a positive rational number'

  r       =. 1r2
  expected=. 1r2
  assert expected equal abs r
)

abs_test_20_ignore=: 1 NB. Change this value to 0 to run this test
test_abs_test_20  =: monad define
    Description=: 'Absolute value of a positive rational number with negative numerator and denominator'

  r       =. _1r_2
  expected=. 1r2
  assert expected equal abs r
)

abs_test_21_ignore=: 1 NB. Change this value to 0 to run this test
test_abs_test_21  =: monad define
    Description=: 'Absolute value of a negative rational number'

  r       =. _1r2
  expected=. 1r2
  assert expected equal abs r
)

abs_test_22_ignore=: 1 NB. Change this value to 0 to run this test
test_abs_test_22  =: monad define
    Description=: 'Absolute value of a negative rational number with negative denominator'

  r       =. 1r_2
  expected=. 1r2
  assert expected equal abs r
)

abs_test_23_ignore=: 1 NB. Change this value to 0 to run this test
test_abs_test_23  =: monad define
    Description=: 'Absolute value of zero'

  r       =. 0r1
  expected=. 0r1
  assert expected equal abs r
)

abs_test_24_ignore=: 1 NB. Change this value to 0 to run this test
test_abs_test_24  =: monad define
    Description=: 'Absolute value of a rational number is reduced to lowest terms'

  r       =. 2r4
  expected=. 1r2
  assert expected equal abs r
)

exprational_test_25_ignore=: 1 NB. Change this value to 0 to run this test
test_exprational_test_25  =: monad define
    Description=: 'Raise a positive rational number to a positive integer power'

  r       =. 1r2
  n       =. 3
  expected=. 1r8
  assert expected equal r exprational n
)

exprational_test_26_ignore=: 1 NB. Change this value to 0 to run this test
test_exprational_test_26  =: monad define
    Description=: 'Raise a negative rational number to a positive integer power'

  r       =. _1r2
  n       =. 3
  expected=. _1r8
  assert expected equal r exprational n
)

exprational_test_27_ignore=: 1 NB. Change this value to 0 to run this test
test_exprational_test_27  =: monad define
    Description=: 'Raise a positive rational number to a negative integer power'

  r       =. 3r5
  n       =. _2
  expected=. 25r9
  assert expected equal r exprational n
)

exprational_test_28_ignore=: 1 NB. Change this value to 0 to run this test
test_exprational_test_28  =: monad define
    Description=: 'Raise a negative rational number to an even negative integer power'

  r       =. _3r5
  n       =. _2
  expected=. 25r9
  assert expected equal r exprational n
)

exprational_test_29_ignore=: 1 NB. Change this value to 0 to run this test
test_exprational_test_29  =: monad define
    Description=: 'Raise a negative rational number to an odd negative integer power'

  r       =. _3r5
  n       =. _3
  expected=. _125r27
  assert expected equal r exprational n
)

exprational_test_30_ignore=: 1 NB. Change this value to 0 to run this test
test_exprational_test_30  =: monad define
    Description=: 'Raise zero to an integer power'

  r       =. 0r1
  n       =. 5
  expected=. 0r1
  assert expected equal r exprational n
)

exprational_test_31_ignore=: 1 NB. Change this value to 0 to run this test
test_exprational_test_31  =: monad define
    Description=: 'Raise one to an integer power'

  r       =. 1r1
  n       =. 4
  expected=. 1r1
  assert expected equal r exprational n
)

exprational_test_32_ignore=: 1 NB. Change this value to 0 to run this test
test_exprational_test_32  =: monad define
    Description=: 'Raise a positive rational number to the power of zero'

  r       =. 1r2
  n       =. 0
  expected=. 1r1
  assert expected equal r exprational n
)

exprational_test_33_ignore=: 1 NB. Change this value to 0 to run this test
test_exprational_test_33  =: monad define
    Description=: 'Raise a negative rational number to the power of zero'

  r       =. _1r2
  n       =. 0
  expected=. 1r1
  assert expected equal r exprational n
)

expreal_test_34_ignore=: 1 NB. Change this value to 0 to run this test
test_expreal_test_34  =: monad define
    Description=: 'Raise a real number to a positive rational number'

  base    =. 8
  r       =. 4r3
  expected=. 16
  assert expected -: base expreal r
)

expreal_test_35_ignore=: 1 NB. Change this value to 0 to run this test
test_expreal_test_35  =: monad define
    Description=: 'Raise a real number to a negative rational number'

  base    =. 9
  r       =. _1r2
  expected=. 0.333333333333333
  assert expected -: base expreal r
)

expreal_test_36_ignore=: 1 NB. Change this value to 0 to run this test
test_expreal_test_36  =: monad define
    Description=: 'Raise a real number to a zero rational number'

  base    =. 2
  r       =. 0r1
  expected=. 1
  assert expected -: base expreal r
)

reduce_test_37_ignore=: 1 NB. Change this value to 0 to run this test
test_reduce_test_37  =: monad define
    Description=: 'Reduce a positive rational number to lowest terms'

  r       =. 2 4
  expected=. 1r2
  assert expected equal reduce r
)
reduce_test_38_ignore=: 1 NB. Change this value to 0 to run this test
test_reduce_test_38  =: monad define
    Description=: 'Reduce places the minus sign on the numerator'

  r       =. 3 _4
  expected=. _3r4
  assert expected equal reduce r
)
reduce_test_39_ignore=: 1 NB. Change this value to 0 to run this test
test_reduce_test_39  =: monad define
    Description=: 'Reduce a negative rational number to lowest terms'

  r       =. _4 6
  expected=. _2r3
  assert expected equal reduce r
)
reduce_test_40_ignore=: 1 NB. Change this value to 0 to run this test
test_reduce_test_40  =: monad define
    Description=: 'Reduce a rational number with a negative denominator to lowest terms'

  r       =. 3 _9
  expected=. _1r3
  assert expected equal reduce r
)
reduce_test_41_ignore=: 1 NB. Change this value to 0 to run this test
test_reduce_test_41  =: monad define
    Description=: 'Reduce zero to lowest terms'

  r       =. 0 6
  expected=. 0r1
  assert expected equal reduce r
)
reduce_test_42_ignore=: 1 NB. Change this value to 0 to run this test
test_reduce_test_42  =: monad define
    Description=: 'Reduce an integer to lowest terms'

  r       =. _14 7
  expected=. _2r1
  assert expected equal reduce r
)
reduce_test_43_ignore=: 1 NB. Change this value to 0 to run this test
test_reduce_test_43  =: monad define
    Description=: 'Reduce one to lowest terms'

  r       =. 13 13
  expected=. 1r1
  assert expected equal reduce r
)
