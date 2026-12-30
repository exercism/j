load 'protein-translation.ijs'


proteins_test_01_ignore=: 0
test_proteins_test_01  =: monad define
  Description=: 'Empty RNA sequence results in no proteins'

  strand  =. ''
  expected=. ''
  assert expected -: proteins ''
)

proteins_test_02_ignore=: 1 NB. Change this value to 0 to run this test
test_proteins_test_02  =: monad define
  Description=: 'Methionine RNA sequence'

  strand  =. 'AUG'
  expected=. ,<'Methionine'
  assert expected -: proteins 'AUG'
)

proteins_test_03_ignore=: 1 NB. Change this value to 0 to run this test
test_proteins_test_03  =: monad define
  Description=: 'Phenylalanine RNA sequence 1'

  strand  =. 'UUU'
  expected=. ,<'Phenylalanine'
  assert expected -: proteins 'UUU'
)

proteins_test_04_ignore=: 1 NB. Change this value to 0 to run this test
test_proteins_test_04  =: monad define
  Description=: 'Phenylalanine RNA sequence 2'

  strand  =. 'UUC'
  expected=. ,<'Phenylalanine'
  assert expected -: proteins 'UUC'
)

proteins_test_05_ignore=: 1 NB. Change this value to 0 to run this test
test_proteins_test_05  =: monad define
  Description=: 'Leucine RNA sequence 1'

  strand  =. 'UUA'
  expected=. ,<'Leucine'
  assert expected -: proteins 'UUA'
)

proteins_test_06_ignore=: 1 NB. Change this value to 0 to run this test
test_proteins_test_06  =: monad define
  Description=: 'Leucine RNA sequence 2'

  strand  =. 'UUG'
  expected=. ,<'Leucine'
  assert expected -: proteins 'UUG'
)

proteins_test_07_ignore=: 1 NB. Change this value to 0 to run this test
test_proteins_test_07  =: monad define
  Description=: 'Serine RNA sequence 1'

  strand  =. 'UCU'
  expected=. ,<'Serine'
  assert expected -: proteins 'UCU'
)

proteins_test_08_ignore=: 1 NB. Change this value to 0 to run this test
test_proteins_test_08  =: monad define
  Description=: 'Serine RNA sequence 2'

  strand  =. 'UCC'
  expected=. ,<'Serine'
  assert expected -: proteins 'UCC'
)

proteins_test_09_ignore=: 1 NB. Change this value to 0 to run this test
test_proteins_test_09  =: monad define
  Description=: 'Serine RNA sequence 3'

  strand  =. 'UCA'
  expected=. ,<'Serine'
  assert expected -: proteins 'UCA'
)

proteins_test_10_ignore=: 1 NB. Change this value to 0 to run this test
test_proteins_test_10  =: monad define
  Description=: 'Serine RNA sequence 4'

  strand  =. 'UCG'
  expected=. ,<'Serine'
  assert expected -: proteins 'UCG'
)

proteins_test_11_ignore=: 1 NB. Change this value to 0 to run this test
test_proteins_test_11  =: monad define
  Description=: 'Tyrosine RNA sequence 1'

  strand  =. 'UAU'
  expected=. ,<'Tyrosine'
  assert expected -: proteins 'UAU'
)

proteins_test_12_ignore=: 1 NB. Change this value to 0 to run this test
test_proteins_test_12  =: monad define
  Description=: 'Tyrosine RNA sequence 2'

  strand  =. 'UAC'
  expected=. ,<'Tyrosine'
  assert expected -: proteins 'UAC'
)

proteins_test_13_ignore=: 1 NB. Change this value to 0 to run this test
test_proteins_test_13  =: monad define
  Description=: 'Cysteine RNA sequence 1'

  strand  =. 'UGU'
  expected=. ,<'Cysteine'
  assert expected -: proteins 'UGU'
)

proteins_test_14_ignore=: 1 NB. Change this value to 0 to run this test
test_proteins_test_14  =: monad define
  Description=: 'Cysteine RNA sequence 2'

  strand  =. 'UGC'
  expected=. ,<'Cysteine'
  assert expected -: proteins 'UGC'
)

proteins_test_15_ignore=: 1 NB. Change this value to 0 to run this test
test_proteins_test_15  =: monad define
  Description=: 'Tryptophan RNA sequence'

  strand  =. 'UGG'
  expected=. ,<'Tryptophan'
  assert expected -: proteins 'UGG'
)

proteins_test_16_ignore=: 1 NB. Change this value to 0 to run this test
test_proteins_test_16  =: monad define
  Description=: 'STOP codon RNA sequence 1'

  strand  =. 'UAA'
  expected=. ''
  assert expected -: proteins 'UAA'
)

proteins_test_17_ignore=: 1 NB. Change this value to 0 to run this test
test_proteins_test_17  =: monad define
  Description=: 'STOP codon RNA sequence 2'

  strand  =. 'UAG'
  expected=. ''
  assert expected -: proteins 'UAG'
)

proteins_test_18_ignore=: 1 NB. Change this value to 0 to run this test
test_proteins_test_18  =: monad define
  Description=: 'STOP codon RNA sequence 3'

  strand  =. 'UGA'
  expected=. ''
  assert expected -: proteins 'UGA'
)

proteins_test_19_ignore=: 1 NB. Change this value to 0 to run this test
test_proteins_test_19  =: monad define
  Description=: 'Sequence of two protein codons translates into proteins'

  strand  =. 'UUUUUU'
  expected=. 'Phenylalanine';'Phenylalanine'
  assert expected -: proteins 'UUUUUU'
)

proteins_test_20_ignore=: 1 NB. Change this value to 0 to run this test
test_proteins_test_20  =: monad define
  Description=: 'Sequence of two different protein codons translates into proteins'

  strand  =. 'UUAUUG'
  expected=. 'Leucine';'Leucine'
  assert expected -: proteins 'UUAUUG'
)

proteins_test_21_ignore=: 1 NB. Change this value to 0 to run this test
test_proteins_test_21  =: monad define
  Description=: 'Translate RNA strand into correct protein list'

  strand  =. 'AUGUUUUGG'
  expected=. 'Methionine';'Phenylalanine';'Tryptophan'
  assert expected -: proteins 'AUGUUUUGG'
)

proteins_test_22_ignore=: 1 NB. Change this value to 0 to run this test
test_proteins_test_22  =: monad define
  Description=: 'Translation stops if STOP codon at beginning of sequence'

  strand  =. 'UAGUGG'
  expected=. ''
  assert expected -: proteins 'UAGUGG'
)

proteins_test_23_ignore=: 1 NB. Change this value to 0 to run this test
test_proteins_test_23  =: monad define
  Description=: 'Translation stops if STOP codon at end of two-codon sequence'

  strand  =. 'UGGUAG'
  expected=. ,<'Tryptophan'
  assert expected -: proteins 'UGGUAG'
)

proteins_test_24_ignore=: 1 NB. Change this value to 0 to run this test
test_proteins_test_24  =: monad define
  Description=: 'Translation stops if STOP codon at end of three-codon sequence'

  strand  =. 'AUGUUUUAA'
  expected=. 'Methionine';'Phenylalanine'
  assert expected -: proteins 'AUGUUUUAA'
)

proteins_test_25_ignore=: 1 NB. Change this value to 0 to run this test
test_proteins_test_25  =: monad define
  Description=: 'Translation stops if STOP codon in middle of three-codon sequence'

  strand  =. 'UGGUAGUGG'
  expected=. ,<'Tryptophan'
  assert expected -: proteins 'UGGUAGUGG'
)

proteins_test_26_ignore=: 1 NB. Change this value to 0 to run this test
test_proteins_test_26  =: monad define
  Description=: 'Translation stops if STOP codon in middle of six-codon sequence'

  strand  =. 'UGGUGUUAUUAAUGGUUU'
  expected=. 'Tryptophan';'Cysteine';'Tyrosine'
  assert expected -: proteins 'UGGUGUUAUUAAUGGUUU'
)

proteins_test_27_ignore=: 1 NB. Change this value to 0 to run this test
test_proteins_test_27  =: monad define
  Description=: 'Sequence of two non-STOP codons does not translate to a STOP codon'

  strand  =. 'AUGAUG'
  expected=. 'Methionine';'Methionine'
  assert expected -: proteins 'AUGAUG'
)

proteins_test_28_ignore=: 1 NB. Change this value to 0 to run this test
test_proteins_test_28  =: monad define
  Description=: 'Incomplete RNA sequence can translate if valid until a STOP codon'

  strand  =. 'UUCUUCUAAUGGU'
  expected=. 'Phenylalanine';'Phenylalanine'
  assert expected -: proteins 'UUCUUCUAAUGGU'
)
