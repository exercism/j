# About

A box can contain other boxes, which makes it possible to build trees.

```j
   tree =: 'ab' ; < 'c' ; 'def'
   tree
+--+-------+
|ab|+-+---+|
|  ||c|def||
|  |+-+---+|
+--+-------+
```

## Depth

Monadic `L.` gives the number of levels.
Unboxed data has level 0.

```j
   L. 'ab'
0
   L. 'ab' ; 'cd'
1
   L. tree
2
```

## Working on the leaves

`each` goes one level down.
`u L: 0` goes all the way to the **leaves**, the parts that contain no boxes, and keeps the structure.

```j
   |. L: 0 tree
+--+-------+
|ba|+-+---+|
|  ||c|fed||
|  |+-+---+|
+--+-------+
   # L: 0 tree
+-+-----+
|2|+-+-+|
| ||1|3||
| |+-+-+|
+-+-----+
```

`u S: 0` (_spread_) also works on the leaves, but collects the results in one list.

```j
   # S: 0 tree
2 1 3
   < S: 0 tree
+--+-+---+
|ab|c|def|
+--+-+---+
```

The last example flattens a tree into a simple list of boxes.

## Other levels

The number counts levels upwards from the leaves, not down from the top.
With `1`, the verb is applied to the parts of level 1 or less.
Here the first part is the string `'ab'`, and the second is the boxed pair:

```j
   # S: 1 tree
2 2
```

## Two arguments

An atom on the left is used with every leaf.

```j
   10 + L: 0 ] 1 ; 2 3 ; < 4 ; 5
+--+-----+-------+
|11|12 13|+--+--+|
|  |     ||14|15||
|  |     |+--+--+|
+--+-----+-------+
```

## Reaching one part

`{::` follows a path of boxed indexes, and opens the result.

```j
   (1 ; 0) {:: tree
c
   (1 ; 1) {:: tree
def
```

## Do you need a tree?

Nested boxes are slower than plain arrays, and fewer verbs work on them directly.
Often a few parallel lists, or a table with one column for each field, are easier to use.
