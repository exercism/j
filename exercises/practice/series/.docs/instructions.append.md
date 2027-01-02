# Instructions append

## Input and output

`slices` is a dyad: the slice length is the left argument and the string of digits is the right argument.
The result is a character table with one slice per row, in the order that they appear:

```j
   3 slices '49142'
491
914
142
   $ 3 slices '49142'
3 3
```

A single slice is still a table, with one row:

```j
   $ 2 slices '35'
1 2
```

## Handling Invalid Inputs

There are no slices to take when the slice length is greater than the length of the string, when it is smaller than `1`, or when the string is empty.

For these inputs your verb should return an **empty result**, that is, one with no rows, such as `''` or a table with `0` rows.
It is a common idiom in array languages to return a value that can't be a valid answer instead of stopping with an error: `i.` gives the length of the list when an item isn't found, and `fread` returns `_1` when it fails.
Here a valid answer always has at least one row, so no slices simply means an empty result.

For the purposes of this exercise, signaling a `domain error` for an invalid input is also accepted, for example with `13!:8 (3)`.

### Examples

```j
   # 6 slices '12345'     NB. either no rows or a domain error
0
   # 0 slices '12345'
0
```
