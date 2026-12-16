# About

`x u/. y` groups the items of `y` that have the same key in `x`, and applies `u` to each group.

```j
   city =: 'RPRRP'
   sale =: 10 20 30 40 50
   city </. sale
+--------+-----+
|10 30 40|20 50|
+--------+-----+
   city +//. sale
80 70
```

`+//.` is the verb `+/` followed by the adverb `/.`, so it adds up each group.

The groups come in the order in which the keys first appear.
That is the order of the nub, so `~.` supplies the labels.

```j
   (~. city) ; city +//. sale
+--+-----+
|RP|80 70|
+--+-----+
```

## Counting

With `~`, the list is its own key, and `#` gives the size of each group.
This is the idiom `#/.~`.

```j
   #/.~ city
3 2
```

## Using the key in the result

The adverb `/..` calls its verb with the unique key as `x` and the group as `y`.

```j
   city {{ < x ; +/ y }}/.. sale
+------+------+
|+-+--+|+-+--+|
||R|80|||P|70||
|+-+--+|+-+--+|
+------+------+
```

## Calculated keys

The keys can be the result of any calculation, as long as there is one for each item of `y`.
Here words are grouped by length:

```j
   words =: ;: 'a bee ant is in'
   (# every words) </. words
+---+---------+-------+
|+-+|+---+---+|+--+--+|
||a|||bee|ant|||is|in||
|+-+|+---+---+|+--+--+|
+---+---------+-------+
```

## Results must fit together

The group results are assembled into one array, so groups of different sizes are filled.
Use a verb that gives an atom, such as `+/`, `#` or `<`, to avoid unwanted fill.

```j
   city ]/. sale
10 30 40
20 50  0
```

## Diagonals

As a monad, `/.` has nothing to do with keys.
It applies the verb to the diagonals of a table, starting at the top left corner.

```j
   </. i. 3 3
+-+---+-----+---+-+
|0|1 3|2 4 6|5 7|8|
+-+---+-----+---+-+
```
