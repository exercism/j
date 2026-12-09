# Instructions append

## Track specific instructions

`map`, `filter`, `foldl` and `foldr` are adverbs: the function is their verb operand.
`append`, `concat`, `length` and `reverse` are verbs.

```j
>: map 1 3 5 7          NB. 2 4 6 8
(2&|) filter 1 2 3 5    NB. 1 3 5
5 + foldl 1 2 3 4       NB. 15
1 2 append 3 4          NB. 1 2 3 4
```

The verb given to `foldl` and `foldr` takes the accumulator as its left argument and the element as its right argument: `acc u el`.

```j
0 (+ *:) foldl 1 2 3    NB. 14
```
