NB. Adapted from the J solution on Rosetta Code:
NB. https://rosettacode.org/wiki/Conway%27s_Game_of_Life#J
tick=: 3 3 ((+/ e. 3 + 0 , 4&{)@,;._3) (0,0,~0,.0,.~])
