# Hints

## General

J already has a primitive for most of these operations, such as `,` to append, `#` for the length and `|.` to reverse.
The tests don't stop you from using them, but the exercise is about treating a list as a data structure.
For that, these are the building blocks:

| Operation | J |
| --- | --- |
| head (first item) | `{.` |
| tail (all but the first) | `}.` |
| cons (one item in front of a list) | `item , list` |
| is the list empty? | `0 = # list` |

The folds can then be written with recursion on head and tail, and the other operations with the folds.
