# Build a mask, then find its positions

```j
saddle=: (= >./"1) *. (="1 <./)
saddle_points=: $ #: I.@,@saddle
```

This approach splits the problem in two: first decide which cells are saddle points, then report where they are.

- `(= >./"1)` marks the row maxima and `(="1 <./)` the column minima; `*.` keeps the cells marked by both.
- `I.@,` ravels the mask and gives the indices of its 1s.
- `$ #:` converts each index back to a row and a column, using the shape of the matrix as the base.

`$ #:` gives a two-column table even when there are no indices, so the empty case needs no special handling.
