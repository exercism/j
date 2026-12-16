# Introduction

The rank of a noun is its number of axes.
A **verb** has a rank too: the rank of the pieces, called **cells**, that it works on.

- `+` has rank 0, so it works on atoms.
- `+/` has infinite rank, so it receives the whole argument.

The conjunction `"` makes a verb with a different rank.
Boxing shows which cells a verb receives:

```j
   t =: i. 2 3
   <"0 t      NB. each atom
+-+-+-+
|0|1|2|
+-+-+-+
|3|4|5|
+-+-+-+
   <"1 t      NB. each row
+-----+-----+
|0 1 2|3 4 5|
+-----+-----+
   <"2 t      NB. the whole table
+-----+
|0 1 2|
|3 4 5|
+-----+
```

## Totals of rows and columns

Applied to the whole table, `+/` adds the rows together.
With rank 1 it receives one row at a time.

```j
   t
0 1 2
3 4 5
   +/ t
3 5 7
   +/"1 t
3 12
```

J applies the verb to each cell and assembles the results.
This is how you loop in J without writing a loop.
