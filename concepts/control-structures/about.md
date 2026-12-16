# About

J has the control structures you know from other languages.
Their names end in a dot, each structure closes with `end.`, and they work only inside explicit definitions.

Before you use one, check whether an array operation does the job.
Most loops in other languages are a single verb or adverb in J.

## Choosing

```j
sign =: {{
  if. y > 0 do. 'positive'
  elseif. y < 0 do. 'negative'
  else. 'zero'
  end.
}}
```

```j
   sign 5
positive
   sign 0
zero
```

## Looping

`for_name.` goes through the items of an array.

```j
shout =: {{
  result =. ''
  for_letter. y do.
    result =. result , (toupper letter) , '!'
  end.
  result
}}
```

```j
   shout 'hey'
H!E!Y!
```

`while.` repeats as long as its condition is true.

```j
digits_needed =: {{
  count =. 0
  while. y > 0 do.
    y =. <. y % 10
    count =. count + 1
  end.
  count
}}
```

```j
   digits_needed 12345
5
```

## The result

A verb gives the value of the last sentence executed, not counting the conditions.
End with the name of the result when the last line is a loop.

`return.` leaves the verb immediately.

```j
first_negative =: {{
  for_number. y do.
    if. number < 0 do. number return. end.
  end.
  0
}}
```

```j
   first_negative 3 _1 4 _5
_1
```

## The loop index

In a `for_name.` loop, `name_index` holds the position of the current item.

```j
number_lines =: {{
  result =. ''
  for_line. y do.
    result =. result , < (": line_index) , ': ' , > line
  end.
  result
}}
```

```j
   number_lines 'first' ; 'second'
+--------+---------+
|0: first|1: second|
+--------+---------+
```

## Select

`select.` compares a value with each `case.`, and a `case.` without a value matches anything.

```j
legs =: {{
  select. y
  case. 'cat' ; 'dog' do. 4
  case. 'hen' do. 2
  case. do. _1
  end.
}}
```

```j
   legs 'dog'
4
   legs 'hen'
2
   legs 'snake'
_1
```

## Conditions

A condition should be a single `0` or `1`.
If it is a list, only its **first** item is tested, and an empty list counts as true.
Both are common sources of bugs when a comparison works atom by atom.

```j
   check =: {{ if. y do. 'true' else. 'false' end. }}
   check 1 0 0
true
   check 0 1 1
false
   check ''
true
```

Use `-:` to compare whole arrays, or `*./` and `+./` to ask about all or any of the items.

## Other words

- `break.` leaves a loop, and `continue.` goes to the next step.
- `whilst.` is like `while.`, but always runs the body once.
