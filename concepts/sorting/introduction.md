# Introduction

## Sorting a list

`/:~` sorts up and `\:~` sorts down.

```j
   /:~ 30 10 20
10 20 30
   \:~ 30 10 20
30 20 10
   /:~ 'banana'
aaabnn
```

## Grade

Monadic `/:` (_grade up_) does not sort.
It gives the indexes that would put the items in order.

```j
   /: 30 10 20
1 2 0
   (/: 30 10 20) { 30 10 20
10 20 30
```

The smallest item is at index 1, the next at index 2, and the largest at index 0.

## Sorting by something else

Dyadic `x /: y` puts the items of `x` in the order given by the keys in `y`.

```j
   names =: 'Ann' ; 'Bob' ; 'Cid'
   ages  =: 41 19 33
   names /: ages
+---+---+---+
|Bob|Cid|Ann|
+---+---+---+
   names \: ages
+---+---+---+
|Ann|Cid|Bob|
+---+---+---+
```

This explains `/:~`: the `~` uses the list as its own key.
