# Introduction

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
