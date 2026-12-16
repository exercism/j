# Introduction

When a sentence fails, J stops and displays the kind of error.

```j
   1 2 3 + 4 5
|length error, executing dyad +
|shapes 3 and 2 do not conform
|   1 2 3    +4 5
   1 + 'a'
|domain error, executing dyad +
|y is character
|   1    +'a'
   no_such_name + 1
|value error: no_such_name
|       no_such_name+1
```

The most common kinds are:

| Error          | Usual cause                              |
| -------------- | ---------------------------------------- |
| `length error` | the shapes do not agree                  |
| `domain error` | an argument has the wrong type or value  |
| `index error`  | an index is out of range                 |
| `value error`  | a name has no value                      |
| `rank error`   | an argument has the wrong number of axes |
| `syntax error` | the sentence makes no sense              |

## Handling an error

Inside an explicit definition, `try.` runs some code, and `catch.` runs only if that code fails.

```j
safe_add =: {{
  try. x + y
  catch. 'cannot add these'
  end.
}}
```

```j
   1 2 safe_add 3 4
4 6
   1 2 safe_add 3 4 5
cannot add these
```

## Checking a condition

`assert.` stops with an `assertion failure` unless every atom of its argument is `1`.

```j
square_root =: {{
  assert. y >: 0
  %: y
}}
```

```j
   square_root 9
3
```

```j
   square_root _9
|assertion failure in square_root
|the result was expected to be all 1
|       y>:0
```
