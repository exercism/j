load 'variable-length-quantity.ijs'


encode_test_01_ignore=: 0
test_encode_test_01  =: monad define
  Description=: 'zero'

  integers=. 16b0
  expected=. 16b0
  assert expected = encode 16b0
)

encode_test_02_ignore=: 1 NB. Change this value to 0 to run this test
test_encode_test_02  =: monad define
  Description=: 'arbitrary single byte'

  integers=. 16b40
  expected=. 16b40
  assert expected = encode 16b40
)

encode_test_03_ignore=: 1 NB. Change this value to 0 to run this test
test_encode_test_03  =: monad define
  Description=: 'asymmetric single byte'

  integers=. 16b53
  expected=. 16b53
  assert expected = encode 16b53
)

encode_test_04_ignore=: 1 NB. Change this value to 0 to run this test
test_encode_test_04  =: monad define
  Description=: 'largest single byte'

  integers=. 16b7f
  expected=. 16b7f
  assert expected = encode 16b7f
)

encode_test_05_ignore=: 1 NB. Change this value to 0 to run this test
test_encode_test_05  =: monad define
  Description=: 'smallest double byte'

  integers=. 16b80
  expected=. 16b81 16b0
  assert expected -: encode 16b80
)

encode_test_06_ignore=: 1 NB. Change this value to 0 to run this test
test_encode_test_06  =: monad define
  Description=: 'arbitrary double byte'

  integers=. 16b2000
  expected=. 16bc0 16b0
  assert expected -: encode 16b2000
)

encode_test_07_ignore=: 1 NB. Change this value to 0 to run this test
test_encode_test_07  =: monad define
  Description=: 'asymmetric double byte'

  integers=. 16bad
  expected=. 16b81 16b2d
  assert expected -: encode 16bad
)

encode_test_08_ignore=: 1 NB. Change this value to 0 to run this test
test_encode_test_08  =: monad define
  Description=: 'largest double byte'

  integers=. 16b3fff
  expected=. 16bff 16b7f
  assert expected -: encode 16b3fff
)

encode_test_09_ignore=: 1 NB. Change this value to 0 to run this test
test_encode_test_09  =: monad define
  Description=: 'smallest triple byte'

  integers=. 16b4000
  expected=. 16b81 16b80 16b0
  assert expected -: encode 16b4000
)

encode_test_10_ignore=: 1 NB. Change this value to 0 to run this test
test_encode_test_10  =: monad define
  Description=: 'arbitrary triple byte'

  integers=. 16b100000
  expected=. 16bc0 16b80 16b0
  assert expected -: encode 16b100000
)

encode_test_11_ignore=: 1 NB. Change this value to 0 to run this test
test_encode_test_11  =: monad define
  Description=: 'asymmetric triple byte'

  integers=. 16b1d59c
  expected=. 16b87 16bab 16b1c
  assert expected -: encode 16b1d59c
)

encode_test_12_ignore=: 1 NB. Change this value to 0 to run this test
test_encode_test_12  =: monad define
  Description=: 'largest triple byte'

  integers=. 16b1fffff
  expected=. 16bff 16bff 16b7f
  assert expected -: encode 16b1fffff
)

encode_test_13_ignore=: 1 NB. Change this value to 0 to run this test
test_encode_test_13  =: monad define
  Description=: 'smallest quadruple byte'

  integers=. 16b200000
  expected=. 16b81 16b80 16b80 16b0
  assert expected -: encode 16b200000
)

encode_test_14_ignore=: 1 NB. Change this value to 0 to run this test
test_encode_test_14  =: monad define
  Description=: 'arbitrary quadruple byte'

  integers=. 16b8000000
  expected=. 16bc0 16b80 16b80 16b0
  assert expected -: encode 16b8000000
)

encode_test_15_ignore=: 1 NB. Change this value to 0 to run this test
test_encode_test_15  =: monad define
  Description=: 'asymmetric quadruple byte'

  integers=. 16b357704
  expected=. 16b81 16bd5 16bee 16b4
  assert expected -: encode 16b357704
)

encode_test_16_ignore=: 1 NB. Change this value to 0 to run this test
test_encode_test_16  =: monad define
  Description=: 'largest quadruple byte'

  integers=. 16bfffffff
  expected=. 16bff 16bff 16bff 16b7f
  assert expected -: encode 16bfffffff
)

encode_test_17_ignore=: 1 NB. Change this value to 0 to run this test
test_encode_test_17  =: monad define
  Description=: 'smallest quintuple byte'

  integers=. 16b10000000
  expected=. 16b81 16b80 16b80 16b80 16b0
  assert expected -: encode 16b10000000
)

encode_test_18_ignore=: 1 NB. Change this value to 0 to run this test
test_encode_test_18  =: monad define
  Description=: 'arbitrary quintuple byte'

  integers=. 16bff000000
  expected=. 16b8f 16bf8 16b80 16b80 16b0
  assert expected -: encode 16bff000000
)

encode_test_19_ignore=: 1 NB. Change this value to 0 to run this test
test_encode_test_19  =: monad define
  Description=: 'asymmetric quintuple byte'

  integers=. 16b86656105
  expected=. 16b88 16bb3 16b95 16bc2 16b5
  assert expected -: encode 16b86656105
)

encode_test_20_ignore=: 1 NB. Change this value to 0 to run this test
test_encode_test_20  =: monad define
  Description=: 'maximum 32-bit integer input'

  integers=. 16bffffffff
  expected=. 16b8f 16bff 16bff 16bff 16b7f
  assert expected -: encode 16bffffffff
)

encode_test_21_ignore=: 1 NB. Change this value to 0 to run this test
test_encode_test_21  =: monad define
  Description=: 'two single-byte values'

  integers=. 16b40 16b7f
  expected=. 16b40 16b7f
  assert expected -: encode 16b40 16b7f
)

encode_test_22_ignore=: 1 NB. Change this value to 0 to run this test
test_encode_test_22  =: monad define
  Description=: 'two multi-byte values'

  integers=. 16b4000 16b123456
  expected=. 16b81 16b80 16b0 16bc8 16be8 16b56
  assert expected -: encode 16b4000 16b123456
)

encode_test_23_ignore=: 1 NB. Change this value to 0 to run this test
test_encode_test_23  =: monad define
  Description=: 'many multi-byte values'

  integers=. 16b2000 16b123456 16bfffffff 16b0 16b3fff 16b4000
  expected=. 16bc0 16b0 16bc8 16be8 16b56 16bff 16bff 16bff 16b7f 16b0 16bff 16b7f 16b81 16b80 16b0
  assert expected -: encode 16b2000 16b123456 16bfffffff 16b0 16b3fff 16b4000
)

decode_test_24_ignore=: 1 NB. Change this value to 0 to run this test
test_decode_test_24  =: monad define
  Description=: 'one byte'

  integers=. 16b7f
  expected=. 16b7f
  assert expected = decode 16b7f
)

decode_test_25_ignore=: 1 NB. Change this value to 0 to run this test
test_decode_test_25  =: monad define
  Description=: 'two bytes'

  integers=. 16bc0 16b0
  expected=. 16b2000
  assert expected = decode 16bc0 16b0
)

decode_test_26_ignore=: 1 NB. Change this value to 0 to run this test
test_decode_test_26  =: monad define
  Description=: 'three bytes'

  integers=. 16bff 16bff 16b7f
  expected=. 16b1fffff
  assert expected = decode 16bff 16bff 16b7f
)

decode_test_27_ignore=: 1 NB. Change this value to 0 to run this test
test_decode_test_27  =: monad define
  Description=: 'four bytes'

  integers=. 16b81 16b80 16b80 16b0
  expected=. 16b200000
  assert expected = decode 16b81 16b80 16b80 16b0
)

decode_test_28_ignore=: 1 NB. Change this value to 0 to run this test
test_decode_test_28  =: monad define
  Description=: 'maximum 32-bit integer'

  integers=. 16b8f 16bff 16bff 16bff 16b7f
  expected=. 16bffffffff
  assert expected = decode 16b8f 16bff 16bff 16bff 16b7f
)

decode_test_29_ignore=: 1 NB. Change this value to 0 to run this test
test_decode_test_29  =: monad define
  Description=: 'multiple values'

  integers=. 16bc0 16b0 16bc8 16be8 16b56 16bff 16bff 16bff 16b7f 16b0 16bff 16b7f 16b81 16b80 16b0
  expected=. 16b2000 16b123456 16bfffffff 16b0 16b3fff 16b4000
  assert expected -: decode 16bc0 16b0 16bc8 16be8 16b56 16bff 16bff 16bff 16b7f 16b0 16bff 16b7f 16b81 16b80 16b0
)
