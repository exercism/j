# Introduction

Every noun in J is an array.
Its **rank** is the number of axes it has, and the common ranks have names:

| Rank | Name  | Example |
| ---- | ----- | ------- |
| 0    | atom  | `7`     |
| 1    | list  | `1 2 3` |
| 2    | table | `i. 2 3` |

A list is therefore not a separate type, just the name for an array of rank 1.

## Whole arrays at once

Arithmetic applies to every atom, without a loop.
An atom is paired with every item of the other argument.

```j
   1 2 3 + 10 20 30
11 22 33
   1 2 3 * 10
10 20 30
```

## Making and measuring arrays

`i.` counts up from zero, and `$` reshapes.
As monads, `$` gives the shape and `#` gives the number of items.

```j
   i. 5
0 1 2 3 4
   2 3 $ 1 2 3 4 5 6
1 2 3
4 5 6
   $ 2 3 $ 1 2 3 4 5 6
2 3
   # 4 8 15 16
4
```

## Selecting items

Indexes start at zero and go on the **left** of `{`.
A negative index counts from the end.

```j
   a =: 10 20 30 40
   1 { a
20
   _1 { a
40
   0 2 { a
10 30
```

Dyadic `{.` takes items and `}.` drops them.
Dyadic `,` joins two arrays.

```j
   2 {. a
10 20
   2 }. a
30 40
   a , 50
10 20 30 40 50
```
