# Instructions append

## Numbers in J

J's integers are 64 bits wide: the largest integer possible is `9223372036854775807`, that is `2^63 - 1`.
A result above that becomes a floating-point number, which can't tell nearby integers apart beyond `2^53` (about 16 digits), as shown below:

```j
   (<: 2 ^ 64) = 2 ^ 64    NB. Subtracting 1 makes no difference: the float can't tell the two numbers apart.
1
```

For this purpose J has extended integers, which have no size limit.
Write a number with an `x` suffix, or convert one with `x:`.
A calculation that involves an extended integer stays extended:

```j
   (<: 2x ^ 64) = 2x ^ 64    NB. extended integers keep the difference
0
```

## Invalid squares

For a square outside 1 to 64, `square` should return `0`.

- Returning a neutral value instead of stopping is a common idiom in J: `1 % 0` gives `_`, and `i.` gives the length of the list when an item isn't found.

For the purposes of this exercise, signaling a domain error for an invalid square is also accepted.

## Hints

For this exercise the following J features come in handy:

- [Extended Precision (`x:`)][xco], to keep large numbers exact
- [Error Messages][errors], if you'd rather signal an error

[xco]: https://code.jsoftware.com/wiki/Vocabulary/xco
[errors]: https://code.jsoftware.com/wiki/Vocabulary/ErrorMessages
