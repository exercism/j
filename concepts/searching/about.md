# About

J has a small family of verbs that search arrays.

## Where is it?

`x i. y` gives the index in `x` of the first match for each item of `y`.

```j
   'banana' i. 'n'
2
   10 20 30 i. 30 10
2 0
```

When there is no match, the result is the length of `x`, one past the last valid index.

```j
   'banana' i. 'z'
6
```

## Is it there?

`x e. y` asks, for each item of `x`, whether it is a member of `y`.

```j
   3 e. 1 2 3
1
   'banana' e. 'xyzn'
0 0 1 0 1 0
```

Note the sides: `i.` searches its **left** argument, while `e.` searches its **right** argument.

## Where does a pattern start?

`x E. y` marks each position of `y` where the whole of `x` begins.

```j
   'ana' E. 'banana'
0 1 0 1 0 0
```

## From booleans to indexes

Monadic `I.` gives the positions of the ones.

```j
   I. 0 1 0 1 0
1 3
   I. 'ana' E. 'banana'
1 3
```

## Last match

`i:` works like `i.`, but finds the last match.

```j
   'banana' i: 'n'
4
```

## Lookup tables

`i.` and `{` together translate keys to values.
Because a missing key gives the length of the key list, one extra value at the end serves as the default.

```j
   keys   =: 'abc'
   values =: 10 20 30 _1
   (keys i. 'cab?') { values
30 10 20 _1
```

## Removing items

Dyadic `-.` (_less_) removes from `x` all items that occur in `y`.

```j
   'banana' -. 'n'
baaa
```

## Searching a table

These verbs compare whole items of the array being searched, so a row can be looked up in a table.

```j
   t =: 3 2 $ 1 2 3 4 5 6
   t i. 3 4
1
   3 4 e. t
1
```
