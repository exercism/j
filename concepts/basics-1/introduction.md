# Introduction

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
