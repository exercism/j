load 'complex-numbers.ijs'

before_all=: monad define
  equal_within=: {{ (x -:&$ y) *. m >: >./ , | x - y }}   NB. absolute tolerance m
  0
)

real_test_01_ignore=: 0
test_real_test_01  =: monad define
  Description=: 'Real part of a purely real number'

  z       =. 1j0
  expected=. 1
  assert expected -: real z
)

real_test_02_ignore=: 1 NB. Change this value to 0 to run this test
test_real_test_02  =: monad define
  Description=: 'Real part of a purely imaginary number'

  z       =. 0j1
  expected=. 0
  assert expected -: real z
)

real_test_03_ignore=: 1 NB. Change this value to 0 to run this test
test_real_test_03  =: monad define
  Description=: 'Real part of a number with real and imaginary part'

  z       =. 1j2
  expected=. 1
  assert expected -: real z
)

imaginary_test_04_ignore=: 1 NB. Change this value to 0 to run this test
test_imaginary_test_04  =: monad define
  Description=: 'Imaginary part of a purely real number'

  z       =. 1j0
  expected=. 0
  assert expected -: imaginary z
)

imaginary_test_05_ignore=: 1 NB. Change this value to 0 to run this test
test_imaginary_test_05  =: monad define
  Description=: 'Imaginary part of a purely imaginary number'

  z       =. 0j1
  expected=. 1
  assert expected -: imaginary z
)

imaginary_test_06_ignore=: 1 NB. Change this value to 0 to run this test
test_imaginary_test_06  =: monad define
  Description=: 'Imaginary part of a number with real and imaginary part'

  z       =. 1j2
  expected=. 2
  assert expected -: imaginary z
)

mul_test_07_ignore=: 1 NB. Change this value to 0 to run this test
test_mul_test_07  =: monad define
  Description=: 'Imaginary unit'

  z1      =. 0j1
  z2      =. 0j1
  expected=. _1j0
  assert expected -: z1 mul z2
)

add_test_08_ignore=: 1 NB. Change this value to 0 to run this test
test_add_test_08  =: monad define
  Description=: 'Add purely real numbers'

  z1      =. 1j0
  z2      =. 2j0
  expected=. 3j0
  assert expected -: z1 add z2
)

add_test_09_ignore=: 1 NB. Change this value to 0 to run this test
test_add_test_09  =: monad define
  Description=: 'Add purely imaginary numbers'

  z1      =. 0j1
  z2      =. 0j2
  expected=. 0j3
  assert expected -: z1 add z2
)

add_test_10_ignore=: 1 NB. Change this value to 0 to run this test
test_add_test_10  =: monad define
  Description=: 'Add numbers with real and imaginary part'

  z1      =. 1j2
  z2      =. 3j4
  expected=. 4j6
  assert expected -: z1 add z2
)

sub_test_11_ignore=: 1 NB. Change this value to 0 to run this test
test_sub_test_11  =: monad define
  Description=: 'Subtract purely real numbers'

  z1      =. 1j0
  z2      =. 2j0
  expected=. _1j0
  assert expected -: z1 sub z2
)

sub_test_12_ignore=: 1 NB. Change this value to 0 to run this test
test_sub_test_12  =: monad define
  Description=: 'Subtract purely imaginary numbers'

  z1      =. 0j1
  z2      =. 0j2
  expected=. 0j_1
  assert expected -: z1 sub z2
)

sub_test_13_ignore=: 1 NB. Change this value to 0 to run this test
test_sub_test_13  =: monad define
  Description=: 'Subtract numbers with real and imaginary part'

  z1      =. 1j2
  z2      =. 3j4
  expected=. _2j_2
  assert expected -: z1 sub z2
)

mul_test_14_ignore=: 1 NB. Change this value to 0 to run this test
test_mul_test_14  =: monad define
  Description=: 'Multiply purely real numbers'

  z1      =. 1j0
  z2      =. 2j0
  expected=. 2j0
  assert expected -: z1 mul z2
)

mul_test_15_ignore=: 1 NB. Change this value to 0 to run this test
test_mul_test_15  =: monad define
  Description=: 'Multiply purely imaginary numbers'

  z1      =. 0j1
  z2      =. 0j2
  expected=. _2j0
  assert expected -: z1 mul z2
)

mul_test_16_ignore=: 1 NB. Change this value to 0 to run this test
test_mul_test_16  =: monad define
  Description=: 'Multiply numbers with real and imaginary part'

  z1      =. 1j2
  z2      =. 3j4
  expected=. _5j10
  assert expected -: z1 mul z2
)

div_test_17_ignore=: 1 NB. Change this value to 0 to run this test
test_div_test_17  =: monad define
  Description=: 'Divide purely real numbers'

  z1      =. 1j0
  z2      =. 2j0
  expected=. 0.5j0
  assert expected -: z1 div z2
)

div_test_18_ignore=: 1 NB. Change this value to 0 to run this test
test_div_test_18  =: monad define
  Description=: 'Divide purely imaginary numbers'

  z1      =. 0j1
  z2      =. 0j2
  expected=. 0.5j0
  assert expected -: z1 div z2
)

div_test_19_ignore=: 1 NB. Change this value to 0 to run this test
test_div_test_19  =: monad define
  Description=: 'Divide numbers with real and imaginary part'

  z1      =. 1j2
  z2      =. 3j4
  expected=. 0.44j0.08
  assert expected -: z1 div z2
)

abs_test_20_ignore=: 1 NB. Change this value to 0 to run this test
test_abs_test_20  =: monad define
  Description=: 'Absolute value of a positive purely real number'

  z       =. 5j0
  expected=. 5
  assert expected -: abs z
)

abs_test_21_ignore=: 1 NB. Change this value to 0 to run this test
test_abs_test_21  =: monad define
  Description=: 'Absolute value of a negative purely real number'

  z       =. _5j0
  expected=. 5
  assert expected -: abs z
)

abs_test_22_ignore=: 1 NB. Change this value to 0 to run this test
test_abs_test_22  =: monad define
  Description=: 'Absolute value of a purely imaginary number with positive imaginary part'

  z       =. 0j5
  expected=. 5
  assert expected -: abs z
)

abs_test_23_ignore=: 1 NB. Change this value to 0 to run this test
test_abs_test_23  =: monad define
  Description=: 'Absolute value of a purely imaginary number with negative imaginary part'

  z       =. 0j_5
  expected=. 5
  assert expected -: abs z
)

abs_test_24_ignore=: 1 NB. Change this value to 0 to run this test
test_abs_test_24  =: monad define
  Description=: 'Absolute value of a number with real and imaginary part'

  z       =. 3j4
  expected=. 5
  assert expected -: abs z
)

conjugate_test_25_ignore=: 1 NB. Change this value to 0 to run this test
test_conjugate_test_25  =: monad define
  Description=: 'Conjugate a purely real number'

  z       =. 5j0
  expected=. 5j0
  assert expected -: conjugate z
)

conjugate_test_26_ignore=: 1 NB. Change this value to 0 to run this test
test_conjugate_test_26  =: monad define
  Description=: 'Conjugate a purely imaginary number'

  z       =. 0j5
  expected=. 0j_5
  assert expected -: conjugate z
)

conjugate_test_27_ignore=: 1 NB. Change this value to 0 to run this test
test_conjugate_test_27  =: monad define
  Description=: 'Conjugate a number with real and imaginary part'

  z       =. 1j1
  expected=. 1j_1
  assert expected -: conjugate z
)

exp_test_28_ignore=: 1 NB. Change this value to 0 to run this test
test_exp_test_28  =: monad define
  Description=: 'Euler''s identity/formula'

  z       =. 0 j. 1p1
  expected=. _1j0
  assert expected (1e_12 equal_within) exp z
)

exp_test_29_ignore=: 1 NB. Change this value to 0 to run this test
test_exp_test_29  =: monad define
  Description=: 'Exponential of 0'

  z       =. 0j0
  expected=. 1j0
  assert expected (1e_12 equal_within) exp z
)

exp_test_30_ignore=: 1 NB. Change this value to 0 to run this test
test_exp_test_30  =: monad define
  Description=: 'Exponential of a purely real number'

  z       =. 1j0
  expected=. 1x1 j. 0
  assert expected (1e_12 equal_within) exp z
)

exp_test_31_ignore=: 1 NB. Change this value to 0 to run this test
test_exp_test_31  =: monad define
  Description=: 'Exponential of a number with real and imaginary part'

  z       =. (^. 2) j. 1p1
  expected=. _2j0
  assert expected (1e_12 equal_within) exp z
)

exp_test_32_ignore=: 1 NB. Change this value to 0 to run this test
test_exp_test_32  =: monad define
  Description=: 'Exponential resulting in a number with real and imaginary part'

  z       =. (-: ^. 2) j. 1r4p1
  expected=. 1j1
  assert expected (1e_12 equal_within) exp z
)

add_test_33_ignore=: 1 NB. Change this value to 0 to run this test
test_add_test_33  =: monad define
  Description=: 'Add real number to complex number'

  z1      =. 1j2
  z2      =. 5
  expected=. 6j2
  assert expected -: z1 add z2
)

add_test_34_ignore=: 1 NB. Change this value to 0 to run this test
test_add_test_34  =: monad define
  Description=: 'Add complex number to real number'

  z1      =. 5
  z2      =. 1j2
  expected=. 6j2
  assert expected -: z1 add z2
)

sub_test_35_ignore=: 1 NB. Change this value to 0 to run this test
test_sub_test_35  =: monad define
  Description=: 'Subtract real number from complex number'

  z1      =. 5j7
  z2      =. 4
  expected=. 1j7
  assert expected -: z1 sub z2
)

sub_test_36_ignore=: 1 NB. Change this value to 0 to run this test
test_sub_test_36  =: monad define
  Description=: 'Subtract complex number from real number'

  z1      =. 4
  z2      =. 5j7
  expected=. _1j_7
  assert expected -: z1 sub z2
)

mul_test_37_ignore=: 1 NB. Change this value to 0 to run this test
test_mul_test_37  =: monad define
  Description=: 'Multiply complex number by real number'

  z1      =. 2j5
  z2      =. 5
  expected=. 10j25
  assert expected -: z1 mul z2
)

mul_test_38_ignore=: 1 NB. Change this value to 0 to run this test
test_mul_test_38  =: monad define
  Description=: 'Multiply real number by complex number'

  z1      =. 5
  z2      =. 2j5
  expected=. 10j25
  assert expected -: z1 mul z2
)

div_test_39_ignore=: 1 NB. Change this value to 0 to run this test
test_div_test_39  =: monad define
  Description=: 'Divide complex number by real number'

  z1      =. 10j100
  z2      =. 10
  expected=. 1j10
  assert expected -: z1 div z2
)

div_test_40_ignore=: 1 NB. Change this value to 0 to run this test
test_div_test_40  =: monad define
  Description=: 'Divide real number by complex number'

  z1      =. 5
  z2      =. 1j1
  expected=. 2.5j_2.5
  assert expected -: z1 div z2
)

