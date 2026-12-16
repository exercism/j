# About

The conjunction `` ` `` (_tie_) joins verbs into a list called a **gerund**.
`@.` (_agenda_) uses a number to choose one of them.

```j
   +:`-:`*:@.0 ] 10
20
   +:`-:`*:@.2 ] 10
100
```

Usually the index comes from a verb that looks at the argument.
That makes a "switch".

```j
   halve_or_double =: +:`-: @. {{ y > 100 }}
   halve_or_double 30
60
   halve_or_double 300
150
```

The test gives `0` or `1`, which selects the first or the second verb.
So the "false" case comes first.

## More than two cases

Adding up conditions gives an index for several ranges.

```j
   size =: {{ (y > 10) + y > 100 }}
   label =: 'small'"_`('medium'"_)`('large'"_) @. size
   label 5
small
   label 50
medium
   label 500
large
```

`'small'"_` is a verb that ignores its argument and always gives `'small'`.

## Agenda or power?

`u^:v` is simpler when the choice is between doing something and doing nothing.
Use `@.` when the cases do different things.

## One decision for each atom

The index must be a single number, and it selects one verb for the entire argument.
To decide separately for each atom, give the verb rank 0.

```j
   halve_or_double"0 ] 30 300 50
60 150 100
```

## Gerunds with other modifiers

Other modifiers accept gerunds too.
Insert uses the verbs in turn:

```j
   +`*/ 1 2 3 4 5      NB. 1 + 2 * 3 + 4 * 5
47
```
