# Introduction

Every global name lives in a **locale**, which is J's kind of namespace.
Your session starts in the locale `base`.

A name ending in `_locale_` refers to that locale.

```j
   rate_shop_ =: 3
   rate_shop_ * 10
30
```

## Classes

A class is a locale that holds the verbs its objects share.
`coclass` starts one, and the definitions that follow belong to it.
`create` is called when an object is made, and `destroy` cleans it up.

```j
coclass 'account'

create =: {{ balance =: y }}

deposit =: {{ balance =: balance + y }}

destroy =: {{ codestroy '' }}

cocurrent 'base'
```

`cocurrent 'base'` returns to the starting locale.

## Objects

`conew` makes an object and passes its left argument to `create`.
Write two underscores and the name of the object to reach what is inside it.

```j
   ann =: 100 conew 'account'
   bob =: 50 conew 'account'
   deposit__ann 25
125
   balance__ann
125
   balance__bob
50
   destroy__bob ''
1
```

Each object is a locale of its own, so `=:` in `create` and `deposit` sets a name in that object only.
