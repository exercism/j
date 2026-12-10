# Tag each cell with its position

```j
cells=: ,"0 1 (#: i.)@$
saddle=: (= >./"1) *. (="1 <./)
saddle_points=: }."1@(,@saddle # ,/@cells)
```

This approach keeps each value together with its position, and selects from those.

- `(#: i.)@$` gives the position of every cell: `i.` numbers the cells and `#:` turns each number into a row and a column.
- `,"0 1` joins each value to its position, giving a 3-dimensional array: rows × columns × (value, row, column).
- `,/` joins the first two axes into one row per cell, `#` keeps the rows marked by the saddle mask, and `}."1` drops the value.

The positions are built without boxes, so the array keeps its last axis even for an empty matrix, and the result is a `0 2` table when there are no saddle points.
A version with a boxed table of cells (`{` on `i.each@$`) reads similarly but loses that axis for an empty matrix.
