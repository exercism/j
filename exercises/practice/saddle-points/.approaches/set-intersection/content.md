# Intersect row maxima and column minima

```j
rowmax=: $ #: I.@,@(= >./"1)
colmin=: $ #: I.@,@(="1 <./)
saddle_points=: rowmax ([ #~ e.) colmin
```

This approach follows the definition word for word: a saddle point is a position that is both a row maximum and a column minimum.

- `= >./"1` is a hook: each value compared with the maximum of its row, giving a 0/1 matrix.
- `="1 <./` compares each row with the minima of the columns.
- `$ #: I.@,` turns each 0/1 matrix into a table of positions.
- `[ #~ e.` keeps the rows of the left table that also appear in the right table. `e.` works on whole rows here, because the items of a table are its rows.

The result keeps the order of the row maxima, which is fine: the tests accept the points in any order.
With no saddle points, `#~` selects nothing from a two-column table, so the result is a `0 2` table.
