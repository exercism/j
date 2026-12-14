load 'dnd-character.ijs'

before_all=: monad define
  ability_within_range=: 3 {{ >:&u *. <:&v }} 18
  0
)

modifier_test_01_ignore=: 0
test_modifier_test_01  =: monad define
  Description=: 'ability modifier for score 3 is -4'

  score   =. 3
  expected=. _4
  assert expected -: modifier_character_ 3
)

modifier_test_02_ignore=: 1 NB. Change this value to 0 to run this test
test_modifier_test_02  =: monad define
  Description=: 'ability modifier for score 4 is -3'

  score   =. 4
  expected=. _3
  assert expected -: modifier_character_ 4
)

modifier_test_03_ignore=: 1 NB. Change this value to 0 to run this test
test_modifier_test_03  =: monad define
  Description=: 'ability modifier for score 5 is -3'

  score   =. 5
  expected=. _3
  assert expected -: modifier_character_ 5
)

modifier_test_04_ignore=: 1 NB. Change this value to 0 to run this test
test_modifier_test_04  =: monad define
  Description=: 'ability modifier for score 6 is -2'

  score   =. 6
  expected=. _2
  assert expected -: modifier_character_ 6
)

modifier_test_05_ignore=: 1 NB. Change this value to 0 to run this test
test_modifier_test_05  =: monad define
  Description=: 'ability modifier for score 7 is -2'

  score   =. 7
  expected=. _2
  assert expected -: modifier_character_ 7
)

modifier_test_06_ignore=: 1 NB. Change this value to 0 to run this test
test_modifier_test_06  =: monad define
  Description=: 'ability modifier for score 8 is -1'

  score   =. 8
  expected=. _1
  assert expected -: modifier_character_ 8
)

modifier_test_07_ignore=: 1 NB. Change this value to 0 to run this test
test_modifier_test_07  =: monad define
  Description=: 'ability modifier for score 9 is -1'

  score   =. 9
  expected=. _1
  assert expected -: modifier_character_ 9
)

modifier_test_08_ignore=: 1 NB. Change this value to 0 to run this test
test_modifier_test_08  =: monad define
  Description=: 'ability modifier for score 10 is 0'

  score   =. 10
  expected=. 0
  assert expected -: modifier_character_ 10
)

modifier_test_09_ignore=: 1 NB. Change this value to 0 to run this test
test_modifier_test_09  =: monad define
  Description=: 'ability modifier for score 11 is 0'

  score   =. 11
  expected=. 0
  assert expected -: modifier_character_ 11
)

modifier_test_10_ignore=: 1 NB. Change this value to 0 to run this test
test_modifier_test_10  =: monad define
  Description=: 'ability modifier for score 12 is +1'

  score   =. 12
  expected=. 1
  assert expected -: modifier_character_ 12
)

modifier_test_11_ignore=: 1 NB. Change this value to 0 to run this test
test_modifier_test_11  =: monad define
  Description=: 'ability modifier for score 13 is +1'

  score   =. 13
  expected=. 1
  assert expected -: modifier_character_ 13
)

modifier_test_12_ignore=: 1 NB. Change this value to 0 to run this test
test_modifier_test_12  =: monad define
  Description=: 'ability modifier for score 14 is +2'

  score   =. 14
  expected=. 2
  assert expected -: modifier_character_ 14
)

modifier_test_13_ignore=: 1 NB. Change this value to 0 to run this test
test_modifier_test_13  =: monad define
  Description=: 'ability modifier for score 15 is +2'

  score   =. 15
  expected=. 2
  assert expected -: modifier_character_ 15
)

modifier_test_14_ignore=: 1 NB. Change this value to 0 to run this test
test_modifier_test_14  =: monad define
  Description=: 'ability modifier for score 16 is +3'

  score   =. 16
  expected=. 3
  assert expected -: modifier_character_ 16
)

modifier_test_15_ignore=: 1 NB. Change this value to 0 to run this test
test_modifier_test_15  =: monad define
  Description=: 'ability modifier for score 17 is +3'

  score   =. 17
  expected=. 3
  assert expected -: modifier_character_ 17
)

modifier_test_16_ignore=: 1 NB. Change this value to 0 to run this test
test_modifier_test_16  =: monad define
  Description=: 'ability modifier for score 18 is +4'

  score   =. 18
  expected=. 4
  assert expected -: modifier_character_ 18
)

ability_test_17_ignore=: 1 NB. Change this value to 0 to run this test
test_ability_test_17  =: monad define
  Description=: 'random ability is within range'

  assert ability_within_range ability_character_ ''
)

character_test_18_ignore=: 1 NB. Change this value to 0 to run this test
test_character_test_18  =: monad define
  Description=: 'random character is valid'

  c=. '' conew 'character'

  assert ability_within_range STRENGTH__c
  assert ability_within_range DEXTERITY__c
  assert ability_within_range CONSTITUTION__c
  assert ability_within_range INTELLIGENCE__c
  assert ability_within_range WISDOM__c
  assert ability_within_range CHARISMA__c
  assert HITPOINTS__c = 10 + modifier_character_ CONSTITUTION__c
)

character_test_19_ignore=: 1 NB. Change this value to 0 to run this test
test_character_test_19  =: monad define
  Description=: 'each ability is only calculated once'

  c=. '' conew 'character'

  assert STRENGTH__c = STRENGTH__c
  assert DEXTERITY__c = DEXTERITY__c
  assert CONSTITUTION__c = CONSTITUTION__c
  assert INTELLIGENCE__c = INTELLIGENCE__c
  assert WISDOM__c = WISDOM__c
  assert CHARISMA__c = CHARISMA__c
)
