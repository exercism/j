# Introduction

Characters are written between single quotes.
A string is a list of characters, so everything you know about arrays applies to it.

```j
   s =: 'hello'
   # s
5
   |. s
olleh
   1 { s
e
   s , ' world'
hello world
```

Comparisons are made character by character.

```j
   'hello' = 'l'
0 0 1 1 0
```

To include a single quote, write it twice.

```j
   'it''s'
it's
```

## Numbers and text

`":` formats a number as text, and `".` evaluates text as J code.

```j
   'Total: ' , ": 42
Total: 42
   1 + ". '10 20 30'
11 21 31
```

## The alphabet

`a.` is the list of all 256 byte values, and dyadic `i.` looks up positions in a list.
Together they convert characters to codes and back.

```j
   a. i. 'AZ'
65 90
   72 105 { a.
Hi
```

The library verbs `toupper` and `tolower` change the case.

```j
   toupper 'hello'
HELLO
```
