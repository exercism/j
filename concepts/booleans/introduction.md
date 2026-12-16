# Introduction

J has no separate boolean type: true is `1` and false is `0`.
Comparisons work on whole arrays and give one answer for each atom.

```j
   3 < 5
1
   1 5 3 > 2
0 1 1
   1 2 3 = 1 0 3
1 0 1
```

| Verb | Meaning (dyad)        |
| ---- | --------------------- |
| `=`  | equal                 |
| `~:` | not equal             |
| `<`  | less than             |
| `>`  | greater than          |
| `<:` | less than or equal    |
| `>:` | greater than or equal |

## Logic

`*.` is "and", `+.` is "or", and monadic `-.` is "not".

```j
   n =: 1 4 6 9
   (n > 2) *. n < 9
0 1 1 0
   (n < 2) +. n > 8
1 0 0 1
   -. 1 0 0
0 1 1
```

## Filtering

Dyadic `#` (_copy_) repeats each item on the right as many times as the number on the left says.
With zeros and ones it keeps or removes items.

```j
   1 0 0 1 # 10 20 30 40
10 40
   (n > 3) # n
4 6 9
```
