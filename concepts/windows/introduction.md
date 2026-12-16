# Introduction

Some adverbs apply a verb to several parts of an array, chosen by their **position**.
Boxing makes the parts visible.

## Prefixes

`u\ y` applies `u` to the first item, then to the first two, and so on.
With insert, this gives running totals.

```j
   <\ 'abcd'
+-+--+---+----+
|a|ab|abc|abcd|
+-+--+---+----+
   +/\ 1 2 3 4
1 3 6 10
   >./\ 3 1 4 1 5
3 3 4 4 5
```

## Sliding windows

`n u\ y` applies `u` to every run of `n` neighbouring items.

```j
   3 <\ 'abcde'
+---+---+---+
|abc|bcd|cde|
+---+---+---+
   2 +/\ 1 2 3 4
3 5 7
```

A negative number gives blocks that do not overlap.
The last one may be shorter.

```j
   _2 <\ 'abcde'
+--+--+-+
|ab|cd|e|
+--+--+-+
```
