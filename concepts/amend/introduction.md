# Introduction

`new index } array` gives a copy of the array with the item at that index replaced.

```j
   a =: 10 20 30 40
   99 (1) } a
10 99 30 40
```

The index is an operand of the adverb `}`, and here the parentheses keep it apart from the new value.
Otherwise `99 1` would be read as one list.

Several items can change at once, to the same value or to different ones.

```j
   0 (1 3) } a
10 0 30 0
   7 8 (1 3) } a
10 7 30 8
```

## The original does not change

Amend gives a new array.
To keep the result, assign it.

```j
   a
10 20 30 40
   a =: 99 (1) } a
   a
10 99 30 40
```
