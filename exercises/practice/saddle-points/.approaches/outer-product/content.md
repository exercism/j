# Compare row maxima with column minima

```j
saddle_points=: $ #: I.@,@(>./"1 =/ <./)
```

This approach builds the mask without comparing anything with the matrix itself.

`>./"1` gives one maximum per row and `<./` one minimum per column.
`=/` compares every row maximum with every column minimum, giving a table with one row per row of the matrix and one column per column.

That table is the saddle mask: a value can't be larger than its row's maximum or smaller than its column's minimum.
So when the maximum of row *i* equals the minimum of column *j*, the value at that position lies between two equal numbers and must be equal to both: it is a saddle point.
The rest is the same as in the mask approach: `$ #: I.@,` turns the 1s into positions.

For a matrix with an empty row, the row maximum is `__` and there are no column minima, so the table and the result are empty.
