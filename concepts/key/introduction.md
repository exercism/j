# Introduction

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
