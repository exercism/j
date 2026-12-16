# About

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

The counts can be any non-negative integers.

```j
   2 0 3 # 'abc'
aaccc
```

## Booleans are numbers

Because the results are ordinary numbers, you can calculate with them instead of branching.
This charges 5 extra only where the price is below 20:

```j
   price =: 10 25 18
   price + 5 * price < 20
15 25 23
```

## Comparing whole arrays

`=` compares atom by atom, and it fails when two lists have different lengths.
To ask whether two nouns are identical, use `-:` (_match_), which always gives a single answer.

```j
   1 2 3 = 1 2 4
1 1 0
   1 2 3 -: 1 2 4
0
   1 2 3 -: 1 2
0
```

## Precedence

Comparisons and logic follow the usual right-to-left rule, so parenthesize the left-hand condition.
Without the parentheses, `n > 2 *. n < 9` means `n > (2 *. (n < 9))`.

On numbers other than 0 and 1, `*.` is the least common multiple and `+.` is the greatest common divisor.

```j
   4 *. 6
12
   4 +. 6
2
```
