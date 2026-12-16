# About

## Nub

Monadic `~.` (_nub_) removes duplicates.
The items stay in the order in which they first appear.

```j
   ~. 3 1 3 2 1
3 1 2
   ~. 'banana'
ban
```

## Nub sieve

Monadic `~:` marks the first occurrence of each item with a `1`.

```j
   ~: 'banana'
1 1 1 0 0 0
```

As a dyad, `~:` means "not equal".

## Counting each item

`#/.~` counts how often each unique item occurs, in the same order as the nub.

```j
   #/.~ 'banana'
1 3 2
   (~. 'banana') ; #/.~ 'banana'
+---+-----+
|ban|1 3 2|
+---+-----+
```

For now, treat `#/.~` as a single idiom.
It is built from the adverb `/.`, which has a concept of its own.

## Whole items

These verbs compare items, so they work on the rows of a table and on lists of boxes.

```j
   ~. 3 2 $ 1 2 3 4 1 2
1 2
3 4
   ~. ;: 'to be or not to be'
+--+--+--+---+
|to|be|or|not|
+--+--+--+---+
```

## Are there duplicates?

Nub sieve answers this without building the nub: there are no duplicates when all marks are `1`.

```j
   */ ~: 3 1 4
1
   */ ~: 3 1 3
0
```

## Keeping the duplicates

Negate the sieve to find the repeated occurrences.

```j
   v =: 3 1 3 2 1 3
   (-. ~: v) # v
3 1 3
```

## Labelling groups

Looking up each item in its own list gives equal items the same number: the index of the first occurrence.

```j
   i.~ 'banana'
0 1 2 1 2 1
```
