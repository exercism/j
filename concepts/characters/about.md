# About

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

## One character is an atom

`'a'` is an atom, not a list of length one, so its shape is empty.
This matters when you compare whole arrays.
Monadic `,` turns an atom into a list.

```j
   $ 'a'

   $ , 'a'
1
   'a' -: , 'a'
0
```

`''` is the empty list.

## Arithmetic on letters

There is no arithmetic on characters.
Convert to codes, calculate, and convert back.

```j
   (1 + a. i. 'HAL') { a.
IBM
```

## Rows have equal length

Arrays are rectangular.
When `,:` stacks two strings of different lengths, the shorter one is filled with spaces.

```j
   $ 'ab' ,: 'cde'
2 3
```

## Evaluate with care

`".` runs any J sentence, so never use it on untrusted text.
Its dyadic form only reads numbers, and uses the left argument wherever it finds something else.

```j
   _1 ". '12 abc 7'
12 _1 7
```

## Unicode

An ordinary string holds bytes, so a character outside ASCII takes more than one position.
The call `7 u: y` converts UTF-8 bytes to wide characters.

```j
   # 'é'
2
   # 7 u: 'é'
1
```
