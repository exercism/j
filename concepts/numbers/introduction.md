# Introduction

## Writing numbers

An underscore is part of a number: `_5` is negative five, and `_` alone is infinity.
The symbol `-` is always a verb.

```j
   3 - _5
8
   % 0
_
```

Division is `%`, and it gives a fraction when the result is not whole.
Power is `^`.

```j
   7 % 2
3.5
   2 ^ 10
1024
```

## Rounding and remainders

As monads, `<.` rounds down and `>.` rounds up.
As dyads they give the smaller and the larger of two numbers.

```j
   <. 3.7
3
   >. 3.2
4
   3 <. 8
3
   3 >. 8
8
```

The verb `|` gives the remainder (_residue_).
The divisor goes on the **left**.

```j
   5 | 17
2
```
