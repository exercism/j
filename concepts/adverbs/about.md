# About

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

## Insert runs from right to left

The sentence that insert builds follows the normal evaluation order.
With `-` this gives an alternating sum.

```j
   -/ 1 2 3 4          NB. 1 - 2 - 3 - 4
_2
   1 - (2 - (3 - 4))
_2
```

## Insert works on items

The items of a table are its rows, so `+/` adds the rows together, which gives the column totals.

```j
   t =: 2 3 $ 1 2 3 4 5 6
   t
1 2 3
4 5 6
   +/ t
5 7 9
```

## Empty lists

Inserting a verb in an empty list gives the identity element of that verb, when it has one.

```j
   +/ ''
0
   */ ''
1
```

## Adverbs bind first

Adverbs attach to their verb before any verb is applied.
In `+/ 1 2 3`, the new verb `+/` is formed first, and then it is applied to the list.
Adverbs can be stacked, and they are read from left to right: `-~/` inserts the verb `-~`.
