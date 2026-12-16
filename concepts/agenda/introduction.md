# Introduction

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
