# About

`new index } array` gives a copy of the array with the item at that index replaced.

```j
   a =: 10 20 30 40
   99 (1) } a
10 99 30 40
```

The index is an operand of the adverb `}`, and here the parentheses keep it apart from the new value.
Otherwise `99 1` would be read as one list.

Several items can change at once, to the same value or to different ones.

```j
   0 (1 3) } a
10 0 30 0
   7 8 (1 3) } a
10 7 30 8
```

## The original does not change

Amend gives a new array.
To keep the result, assign it.

```j
   a
10 20 30 40
   a =: 99 (1) } a
   a
10 99 30 40
```

## Tables

A plain index selects a whole row.

```j
   t =: i. 3 4
   100 (1) } t
  0   1   2   3
100 100 100 100
  8   9  10  11
```

To change one atom, box its row and column.

```j
   100 (<1 2) } t
0 1   2  3
4 5 100  7
8 9  10 11
```

A boxed list of two boxed lists selects rows and columns.
Here they are rows 0 and 2, and columns 1 and 3:

```j
   _1 (<0 2 ; 1 3) } t
0 _1  2 _1
4  5  6  7
8 _1 10 _1
```

## Replacing by condition

`I.` turns a condition into indexes.

```j
   v =: 4 _2 7 _5
   0 (I. v < 0) } v
4 0 7 0
```

## Choosing between arrays

Without a left argument, `m } y` picks each atom from one of the items of `y`.
With booleans, it chooses between two lists.

```j
   0 1 1 0 } 1 2 3 4 ,: 10 20 30 40
1 20 30 4
```
