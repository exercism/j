# About

A **conjunction** takes two operands and makes a new verb.
`u^:n` applies the verb `u` to its argument `n` times.

```j
   +: 1
2
   +:^:3 ] 1
8
```

The `]` gives back its argument unchanged.
It is there to separate two numbers: `+:^:3 1` would read `3 1` as one list.

## A dynamic "if"

Applying a verb once does something, and applying it zero times does nothing.
So a boolean on the right of `^:` works as an "if".

```j
   halve_if_even =: {{ -:^:(0 = 2 | y) y }}
   halve_if_even 10
5
   halve_if_even 7
7
```

The right operand can also be a verb.
It is applied to the argument first, and its result is the number of repetitions.

```j
   is_even =: {{ 0 = 2 | y }}
   -:^:is_even 10
5
   -:^:is_even 7
7
```

## Repeat until stable

With infinity (`_`), the verb is repeated until the result stops changing.

```j
   {{ <. y % 2 }}^:_ ] 100
0
```

## A dynamic "while"

Combine the last two forms to repeat a verb for as long as a test holds.
When the test fails, the verb is applied zero times, the result stops changing, and `^:_` ends.

```j
   -:^:is_even^:_ ] 40
5
```

The loop never ends if the result never settles, for example when it alternates between two values.

## Keeping every step

A list of counts gives one result for each count.

```j
   +:^:(i. 5) 1
1 2 4 8 16
```

## With a left argument

`x u^:n y` uses the same `x` every time.

```j
   3 +^:4 ] 100
112
```

If the right operand is a verb, it also receives both `x` and `y`.

## Undoing a verb

A power of `_1` applies the inverse of a verb, when J knows one.

```j
   *:^:_1 ] 49
7
```
