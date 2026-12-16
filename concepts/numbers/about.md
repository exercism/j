# About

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

As a monad, `|` is the absolute value.
With a positive divisor the remainder is never negative.

```j
   | _17
17
   5 | _3
2
```

## Exact numbers

An integer that outgrows 64 bits becomes a floating-point number and loses digits.
Add `x` to a constant to make it an **extended** integer, which has no size limit.
Write `r` between two integers to make an exact **rational**.

```j
   2 ^ 100
1.26765e30
   2x ^ 100
1267650600228229401496703205376
   1r3 + 1r6
1r2
```

## Comparing floats

J compares numbers with a small tolerance, so rounding noise rarely matters.
Dyadic `=` gives `1` for true and `0` for false.

```j
   0.3 = 0.1 + 0.2
1
```

## Other useful verbs

| Verb | As a monad    | As a dyad  |
| ---- | ------------- | ---------- |
| `+:` | double        | not-or     |
| `-:` | halve         | match      |
| `*:` | square        | not-and    |
| `%:` | square root   | root       |
| `>:` | add one       | at least   |
| `<:` | subtract one  | at most    |
| `!`  | factorial     | combinations |
