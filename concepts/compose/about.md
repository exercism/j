# About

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

## `@:` and `@` are different

`u@v` keeps the rank of `v`, so `u` is applied separately to the result for each cell.
`u@:v` waits for the complete result of `v`.

```j
   +/@:*: 1 2 3
14
   +/@*: 1 2 3
1 4 9
```

`*:` works on atoms, so in the second line `+/` receives one number at a time and there is nothing to add.
If you are not sure which one you need, use `@:`.

The pair `&:` and `&` differ in the same way.

| Form     | Monad     | Dyad            |
| -------- | --------- | --------------- |
| `u@:v`   | `u (v y)` | `u (x v y)`     |
| `u&:v`   | `u (v y)` | `(v x) u (v y)` |

## Under

`u&.v` applies `v`, then `u`, and then undoes `v`.
The surrounding step can be opening a box, which makes `&.>` the definition behind `each`.

```j
   |.&.> 'abc' ; 'de'
+---+--+
|cba|ed|
+---+--+
```

Formatting a number as text can be undone too, so this reverses its digits:

```j
   |.&.": 1234
4321
```

`&.:` is the version that waits for the complete result of `v`.
The length of a vector is a sum "under" squaring:

```j
   +/&.:*: 3 4
5
```

## Reading modifiers

Conjunctions bind before verbs are applied, and a chain of them groups from the left.
So `f@:g@:h` is `(f@:g)@:h`, and a train on the right of a conjunction needs parentheses: `>:@:(+/ % #)`.

```j
   >:@:(+/ % #) 1 2 3
3
```
