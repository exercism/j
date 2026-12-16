# Introduction

## One verb after another

`u@:v` applies `v`, and then applies `u` to the result.

```j
   sum_of_squares =: +/@:*:
   sum_of_squares 1 2 3
14
```

It does the same as the train `[: +/ *:`.

## Fixing one argument

`&` joins a verb and a noun to make a verb that needs only one argument.

```j
   double =: 2&*
   double 5
10
   squared =: ^&2
   squared 5
25
```

The noun goes on the side where it would be in a sentence: `2&*` means `2 * y`, and `^&2` means `y ^ 2`.

## Preparing both arguments

`x u&:v y` applies `v` to each argument, and then `u` between the results.

```j
   same_length =: =&:#
   'cat' same_length 'dog'
1
   'cat' same_length 'horse'
0
```
