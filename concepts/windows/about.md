# About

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

## Comparing neighbours

Windows of length two compare each item with the next.
The verb `-~` subtracts the first from the second, which gives the increases.

```j
   2 -~/\ 1 4 9 16
3 5 7
   2 </\ 3 5 4 8
1 0 1
```

## Suffixes

`u\. y` starts with the whole list, and drops one more item from the front each time.

```j
   <\. 'abcd'
+----+---+--+-+
|abcd|bcd|cd|d|
+----+---+--+-+
   +/\. 1 2 3 4
10 9 7 4
```

## Leaving items out

`n u\. y` applies `u` to what is left after removing each run of `n` items.

```j
   1 <\. 'abcd'
+---+---+---+---+
|bcd|acd|abd|abc|
+---+---+---+---+
   1 +/\. 1 2 3 4
9 8 7 6
```

## Summary

| Form     | Name   | Parts                       |
| -------- | ------ | --------------------------- |
| `u\ y`   | prefix | first 1, 2, 3… items        |
| `n u\ y` | infix  | each run of `n` items       |
| `u\. y`  | suffix | all items, then one fewer…  |
| `n u\. y` | outfix | all except a run of `n` items |

## Windows that are too long

If the window is longer than the list, there are no windows, and the result is empty.

```j
   # 5 <\ 'abc'
0
```
