# Introduction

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
