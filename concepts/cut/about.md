# About

`u;.n` cuts an array into pieces and applies `u` to each one.
The number `n` decides how the cutting is done, and it is what makes `;.` look strange at first.

## Splitting text

With `;._1`, the **first** item is the separator, and a piece starts at each one.
With `;._2`, the **last** item is the separator, and a piece ends at each one.
The negative sign means that the separators are left out of the pieces.

```j
   <;._1 ',red,green,blue'
+---+-----+----+
|red|green|blue|
+---+-----+----+
   <;._2 'red,green,blue,'
+---+-----+----+
|red|green|blue|
+---+-----+----+
```

Text rarely comes with the extra separator, so add it yourself:

```j
   s =: 'red,green,blue'
   <;._1 ',' , s
+---+-----+----+
|red|green|blue|
+---+-----+----+
```

Any verb can take the place of `<`.

```j
   #;._1 ',' , s
3 5 4
```

## Keeping the separators

The positive forms `;.1` and `;.2` keep the separator in each piece.

```j
   <;.1 ',red,green'
+----+------+
|,red|,green|
+----+------+
   <;.2 'red,green,'
+----+------+
|red,|green,|
+----+------+
```

## Marking the cuts yourself

As a dyad, the left argument is a list of booleans that marks where the pieces start (`1`) or end (`2`).
This starts a new piece whenever the next number is smaller:

```j
   v =: 3 5 8 2 4 1
   1 , 2 >/\ v
1 0 0 1 0 1
   (1 , 2 >/\ v) <;.1 v
+-----+---+-+
|3 5 8|2 4|1|
+-----+---+-+
```

## Tiles

`;._3` applies a verb to every tile of a given size, which makes it a sliding window for tables.

```j
   t =: i. 3 4
   t
0 1  2  3
4 5  6  7
8 9 10 11
   2 2 <;._3 t
+---+----+-----+
|0 1|1 2 |2 3  |
|4 5|5 6 |6 7  |
+---+----+-----+
|4 5|5  6| 6  7|
|8 9|9 10|10 11|
+---+----+-----+
```

To move more than one step at a time, give a table with the step first and the size second.

```j
   (2 2 ,: 2 2) <;._3 i. 4 4
+-----+-----+
|0 1  |2 3  |
|4 5  |6 7  |
+-----+-----+
| 8  9|10 11|
|12 13|14 15|
+-----+-----+
```

Plain `;.3` also includes the incomplete tiles at the edges.

## One piece

`;.0` takes a single piece, given its starting position and its size.

```j
   (1 1 ,: 2 3) ];.0 t
5  6  7
9 10 11
```

## Summary

| `n`       | Pieces                                     |
| --------- | ------------------------------------------ |
| `1`, `_1` | start at each mark                         |
| `2`, `_2` | end at each mark                           |
| `3`, `_3` | tiles, with or without incomplete ones     |
| `0`       | one piece                                  |
