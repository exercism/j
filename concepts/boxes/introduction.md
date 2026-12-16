# Introduction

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
