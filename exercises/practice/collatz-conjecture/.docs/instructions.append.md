# Instructions append

## Handling Invalid Inputs

The Collatz function is only defined for positive integers, and `steps` always returns a natural number: `steps 1` is `0`.
So `0` can't be used to report a failure.

For an input smaller than `1` your verb can do either of these:

- **Stop** with a `domain error`, for example with `13!:8 (3)`.
- **Return the sentinel value `_1`**, which can't be a number of steps.
  This is a common idiom in array languages: `fread` returns `_1` when it fails, because `0` bytes is a valid result.
  The next verb in the chain can then check for it.

### Examples

```j
   steps 12
9
   steps 0     NB. either a domain error or _1
_1
```
