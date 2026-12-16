# About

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

A negative number takes or drops from the end.
As monads, four related verbs select around the first and last items.

| Verb | Result              |
| ---- | ------------------- |
| `{.` | first item          |
| `{:` | last item           |
| `}.` | all but the first   |
| `}:` | all but the last    |

## Items of a table

The **items** of an array are its slices along the first axis.
The items of a table are its rows, so `#` counts rows and `{` selects rows.

```j
   t =: i. 2 3
   t
0 1 2
3 4 5
   # t
2
   1 { t
3 4 5
   # $ t       NB. the rank: the number of axes
2
```

`|.` reverses the items, and `|:` transposes a table.

```j
   |. t
3 4 5
0 1 2
   |: t
0 3
1 4
2 5
```

## Shapes must agree

Two lists of different lengths cannot be added.

```j
   1 2 3 + 4 5
|length error, executing dyad +
|shapes 3 and 2 do not conform
|   1 2 3    +4 5
```

When one shape is a prefix of the other, the items are paired up.
Here each atom on the left goes with one row on the right:

```j
   10 20 + t
10 11 12
23 24 25
```

## Reshape repeats and take fills

`$` reuses the data when there is not enough of it, while `{.` fills with zeros.

```j
   5 $ 1 2
1 2 1 2 1
   5 {. 1 2
1 2 0 0 0
```
