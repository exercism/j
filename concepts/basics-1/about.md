# About

J is an array programming language designed by Kenneth E. Iverson and Roger Hui in the early 1990s as a successor to APL.
It borrows its terms from grammar: data are **nouns**, functions are **verbs**, and a line of code is a **sentence**.

In the examples, lines indented by three spaces are typed by you, and the lines below them are J's reply.

## Comments

`NB.` (from the Latin _nota bene_, "note well") starts a comment that runs to the end of the line.

## Nouns

Nouns are data: numbers, characters, and arrays of them.
A list of numbers is written with spaces between the items.
A negative number starts with an underscore, because `-` is a verb.

```j
   3
3
   1 2 3
1 2 3
   _5
_5
```

## Verbs

A verb takes either one argument, on its right, or two arguments, one on each side.
Used with one argument it is a **monad**, with two it is a **dyad**.
Most symbols have both meanings, and the arguments decide which one applies.

```j
   10 - 4     NB. dyad: subtract
6
   - 4        NB. monad: negate
_4
   8 % 2      NB. dyad: divide
4
   % 2        NB. monad: reciprocal
0.5
```

## Right to left

All verbs have the same precedence.
Each verb takes everything to its right as its right argument, so evaluation runs from right to left.
Use parentheses to change the order.

```j
   2 * 3 + 4
14
   (2 * 3) + 4
10
   10 - 5 - 2
7
```

## Assignment

`=:` gives a name to a value.
A sentence that ends in an assignment displays nothing, so type the name to see its value.

```j
   price =: 20
   price * 3
60
```

## Defining verbs

Write the body of a verb between `{{` and `}}`.
Inside it, `y` is the right argument and `x` is the left argument.
The result is the value of the last sentence.

```j
   double =: {{ 2 * y }}
   double 5
10
   add_twice =: {{ x + 2 * y }}
   1 add_twice 10
21
```

A definition that mentions only `y` is a monad, and one that also mentions `x` is a dyad.

Avoid `m`, `n`, `u` and `v` as names inside `{{ }}`.
They stand for the operands of adverbs and conjunctions, so using one of them defines a modifier instead of a verb.

## Global and local assignment

There are two copulas, as J calls its assignment symbols:

- `=:` assigns globally.
- `=.` assigns locally when it is used inside a definition, so the name disappears when the verb finishes.

```j
   area =: {{
  height =. 10
  y * height
}}
   area 3
30
```

Typed directly into a session there is no enclosing definition, so `=.` creates an ordinary global name.

## Older definition forms

Direct definitions with `{{ }}` arrived with J 9.
Older code uses these equivalent forms, which you will meet in books and libraries:

```j
triple =: 3 : '3 * y'
times  =: 4 : 'x * y'

triple_again =: monad define
  3 * y
)
```

```j
   triple 5
15
   4 times 5
20
   triple_again 5
15
```
