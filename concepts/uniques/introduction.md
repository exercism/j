# Introduction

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
