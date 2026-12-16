# About

An array must be rectangular, and all its atoms must have the same type.
A **box** gets around both limits: it wraps any array into a single atom.

`;` links its arguments into a list of boxes, and J draws the boxes when it displays them.

```j
   'cat' ; 1 2 3 ; 'horse'
+---+-----+-----+
|cat|1 2 3|horse|
+---+-----+-----+
```

Monadic `<` makes one box, and monadic `>` opens it.

```j
   < 'cat'
+---+
|cat|
+---+
   > < 'cat'
cat
```

## Lists of words

`;:` splits a string into boxed words.

```j
   words =: ;: 'the quick fox'
   words
+---+-----+---+
|the|quick|fox|
+---+-----+---+
   # words
3
   1 { words
+-----+
|quick|
+-----+
```

The result of `{` is still a box, because an item of a boxed list is a box.
Open it with `>`.

```j
   > 1 { words
quick
```

## Working inside boxes

`each` opens every box, applies a verb, and boxes the result again.

```j
   |. each words
+---+-----+---+
|eht|kciuq|xof|
+---+-----+---+
   # each words
+-+-+-+
|3|5|3|
+-+-+-+
```

Monadic `;` (_raze_) removes one level of boxing and joins the contents.

```j
   ; words
thequickfox
```

## Arithmetic needs open boxes

Verbs such as `+` do not look inside boxes.

```j
   1 + 2 ; 3
|domain error, executing dyad +
|y is boxed
|   1    +2;3
```

Use `each`, or open the boxes first.

```j
   1 + > 2 ; 3
3 4
```

## Opening several boxes

`>` opens all the boxes and assembles one array from the contents.
Items of different lengths are filled, with spaces for text and zeros for numbers.

```j
   > words
the
quick
fox
   $ > words
3 5
```

When you want one result per box, use `every`, which works like `each` but leaves the results open.

```j
   # every words
3 5 3
```

## Fetching

`i {:: y` selects an item and opens it in one step.

```j
   2 {:: words
fox
```

## Comparing boxes

`=`, `i.` and `e.` compare the contents of boxes.
The item you look for must be boxed too.

```j
   words = <'fox'
0 0 1
   (<'quick') e. words
1
```

## Linking the last item

`x ; y` always boxes `x`, but boxes `y` only if it is not already boxed.
That is why `1 ; 2 ; 3` gives three boxes instead of boxes inside boxes.

`;:` follows the rules for J words, so it keeps quoted text together and treats punctuation specially.
To split ordinary text at a separator, use cut (`;.`).
