# Introduction

<!-- DRAFT: not added to the track yet. -->

There are several idiomatic ways to find saddle points in J.
Among them are:

- Find the positions of the row maxima and of the column minima, and keep the positions found in both.
- Build a 0/1 mask of the saddle points and turn it into positions.
- Compare the row maxima with the column minima in an outer product, which gives the mask directly.
- Tag every cell with its row and column, then select the tagged cells.

## General guidance

A cell is a saddle point when it is the largest value in its row and the smallest value in its column.
Two J idioms do most of the work:

- `>./"1` gives the maximum of each row, and `<./` the minimum of each column.
- `$ #: I.@,` turns the 1s of a 0/1 matrix into a table of row and column indices: `I.@,` finds them in the ravelled matrix, and `$ #:` converts each one back using the shape of the matrix.

The result must keep two columns even when there are no saddle points, so check the empty case (`0 2` table) in each approach.

## Approach: intersect row maxima and column minima

```j
rowmax=: $ #: I.@,@(= >./"1)
colmin=: $ #: I.@,@(="1 <./)
saddle_points=: rowmax ([ #~ e.) colmin
```

For more information, check the [set intersection approach][approach-set-intersection].

## Approach: build a mask, then find its positions

```j
saddle=: (= >./"1) *. (="1 <./)
saddle_points=: $ #: I.@,@saddle
```

For more information, check the [mask to positions approach][approach-mask-to-positions].

## Approach: compare row maxima with column minima

```j
saddle_points=: $ #: I.@,@(>./"1 =/ <./)
```

For more information, check the [outer product approach][approach-outer-product].

## Approach: tag each cell with its position

```j
cells=: ,"0 1 (#: i.)@$
saddle=: (= >./"1) *. (="1 <./)
saddle_points=: }."1@(,@saddle # ,/@cells)
```

For more information, check the [tagged cells approach][approach-tagged-cells].

[approach-set-intersection]: https://exercism.org/tracks/j/exercises/saddle-points/approaches/set-intersection
[approach-mask-to-positions]: https://exercism.org/tracks/j/exercises/saddle-points/approaches/mask-to-positions
[approach-outer-product]: https://exercism.org/tracks/j/exercises/saddle-points/approaches/outer-product
[approach-tagged-cells]: https://exercism.org/tracks/j/exercises/saddle-points/approaches/tagged-cells
