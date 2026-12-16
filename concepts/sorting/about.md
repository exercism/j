# About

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

## Ties

Items with equal keys keep their original order, both up and down.

```j
   /: 2 1 2 1
1 3 0 2
   \: 2 1 2 1
0 2 1 3
```

## Tables and boxes

A table is sorted by rows: by the first column, then the second, and so on.

```j
   /:~ 3 2 $ 2 9 1 5 2 3
1 5
2 3
2 9
```

This gives a way to sort by several keys: make the keys the columns of a table.
Monadic `-` on a numeric key reverses its order.

Boxed words sort alphabetically, with capital letters before lowercase ones.

```j
   /:~ ;: 'pear Fig apple'
+---+-----+----+
|Fig|apple|pear|
+---+-----+----+
```

## Position in the ranking

Grading twice gives the position of each item in the sorted order.

```j
   /: /: 30 10 20
2 0 1
```

## The best few

Sort down, then take.

```j
   2 {. \:~ 5 9 1 7
9 7
```
