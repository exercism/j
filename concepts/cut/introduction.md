# Introduction

`u;.n` cuts an array into pieces and applies `u` to each one.
The number `n` decides how the cutting is done, and it is what makes `;.` look strange at first.

## Splitting text

With `;._1`, the **first** item is the separator, and a piece starts at each one.
With `;._2`, the **last** item is the separator, and a piece ends at each one.
The negative sign means that the separators are left out of the pieces.

```j
   <;._1 ',red,green,blue'
+---+-----+----+
|red|green|blue|
+---+-----+----+
   <;._2 'red,green,blue,'
+---+-----+----+
|red|green|blue|
+---+-----+----+
```

Text rarely comes with the extra separator, so add it yourself:

```j
   s =: 'red,green,blue'
   <;._1 ',' , s
+---+-----+----+
|red|green|blue|
+---+-----+----+
```

Any verb can take the place of `<`.

```j
   #;._1 ',' , s
3 5 4
```
