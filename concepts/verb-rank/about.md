# About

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

## Frame and cell

The shape of an argument splits into two parts.
The last axes, as many as the verb's rank, form the cell, and the axes before them are the **frame**.
For `+/"1` on an array of shape `2 3 4`, the cells have shape `4` and the frame is `2 3`.
Each row gives one atom, so the result has the shape of the frame.

```j
   $ +/"1 i. 2 3 4
2 3
```

A negative rank is counted from the argument's own rank, so `"_1` always means "each item".

```j
   |."_1 t
2 1 0
5 4 3
```

## Asking for the rank

`b. 0` shows the ranks of a verb: monadic, then left and right dyadic.

```j
   + b. 0
0 0 0
   +/ b. 0
_ _ _
```

## Left and right ranks

A dyadic verb has a rank for each side, so `"` accepts two numbers.
Here each atom on the left is joined to a whole row on the right:

```j
   7 8 ,"0 1 t
7 0 1 2
8 3 4 5
```

## Agreement

The two frames must be equal, or one must be a prefix of the other.
The shorter one is then repeated.

```j
   10 20 + t           NB. frames 2 and 2 3
10 11 12
23 24 25
```

Adding a row to every row of `t` fails, because 3 is not a prefix of `2 3`.

```j
   1 2 3 + t
|length error, executing dyad +
|shapes 3 and 2 3 do not conform
|   1 2 3    +t
```

With rank 1 on both sides, the left frame is empty, which agrees with everything:

```j
   1 2 3 +"1 t
1 3 5
4 6 8
```

## Fill

Results of different shapes are filled to a common shape when they are assembled.

```j
   i."0 ] 1 2 3
0 0 0
0 1 0
0 1 2
```

Box the results if you want to avoid that.
