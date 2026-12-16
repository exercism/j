# About

A sequence of verbs with no noun to act on is a **train**, and it is itself a verb.
Verbs defined this way, without mentioning `x` or `y`, are called **tacit**.

## Fork

Three verbs make a **fork**.
The outer two are applied to the argument, and the middle one combines their results.

`(f g h) y` means `(f y) g (h y)`

The average is the sum divided by the count:

```j
   mean =: +/ % #
   mean 1 2 3 4
2.5
```

## Hook

Two verbs make a **hook**.
The right verb is applied to the argument, and the left one combines the original argument with the result.

`(g h) y` means `y g (h y)`

A number is whole if it equals its own floor:

```j
   is_whole =: = <.
   is_whole 3 3.5 4
1 0 1
```

## Parentheses matter

Without parentheses or a name, there is no train, just verbs applied one after the other from right to left.

```j
   (+/ % #) 1 2 3 4
2.5
   +/ % # 1 2 3 4
0.25
```

The second line takes the reciprocal of the count, and the sum of that single number changes nothing.

## Cap

To apply one verb after another inside a train, start with `[:` (_cap_).

`([: g h) y` means `g (h y)`

```j
   total_of_squares =: [: +/ *:
   total_of_squares 1 2 3
14
```

## The accidental hook

Giving a name to two verbs does **not** apply one after the other.
This looks as if it counts the different letters, but it is a hook, and means `y # ~. y`:

```j
   count_unique =: # ~.
```

```j
   count_unique 'banana'
|length error in count_unique, executing dyad #
|x is a list of 6 values but y has 3 items
|       count_unique'banana'
```

With a cap it does what was intended:

```j
   count_unique =: [: # ~.
   count_unique 'banana'
3
```

## Two arguments

| Train     | Monad           | Dyad                |
| --------- | --------------- | ------------------- |
| `f g h`   | `(f y) g (h y)` | `(x f y) g (x h y)` |
| `g h`     | `y g (h y)`     | `x g (h y)`         |
| `[: g h`  | `g (h y)`       | `g (x h y)`         |

Inside a train, `[` stands for the left argument and `]` for the right one.
With a single argument, both give `y`.

```j
   percent_of =: 100 * [ % ]
   5 percent_of 20
25
```

As this shows, the leftmost part of a fork can be a noun.

## Longer trains

J groups a long train from the right, three verbs at a time.
`percent_of` above is the fork `100 * ([ % ])`.
A train with an odd number of verbs is made only of forks, and one with an even number starts with a hook.

## Explicit or tacit?

Both styles are normal J, so choose the one that is easier to read.
`13 :` translates an explicit body, which is a good way to learn:

```j
   13 : '(+/ y) % # y'
+/ % #
```
