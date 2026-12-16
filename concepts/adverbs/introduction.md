# Introduction

An **adverb** takes the verb on its left and makes a new verb.

## Insert

`u/ y` puts the verb `u` between the items of `y`.
So `+/ 1 2 3 4` means `1 + 2 + 3 + 4`.

```j
   +/ 1 2 3 4
10
   */ 1 2 3 4
24
   >./ 3 9 2     NB. the largest item
9
```

Adding up booleans counts how many are true.

```j
   +/ 3 < 1 5 2 8
2
```

## Table

With two arguments, `x u/ y` applies `u` to every pair.

```j
   1 2 3 */ 1 2 3 4
1 2 3  4
2 4 6  8
3 6 9 12
```

## Reflex and passive

`~` with two arguments swaps them.
With one argument, it uses that argument on both sides.

```j
   5 -~ 3        NB. 3 - 5
_2
   *~ 4          NB. 4 * 4
16
```
