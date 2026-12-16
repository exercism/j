# About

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

## Finding names

An object has no verb `deposit` of its own.
When a name is missing, J searches the locales on the object's **path**: first the class, and then `z`.

```j
   copath ann
+-------+-+
|account|z|
+-------+-+
```

The locale `z` is on every path and holds the standard library.
That is why `toupper` and `each` work everywhere.

## Inheritance

`coinsert` puts another class on the path, so its names are found too.

```j
coclass 'savings'
coinsert 'account'

add_interest =: {{ balance =: balance * 1 + y % 100 }}

cocurrent 'base'
```

```j
   eve =: 200 conew 'savings'
   deposit__eve 100
300
   add_interest__eve 5
315
   balance__eve
315
```

`savings` has no `create`, so the one from `account` is used.

## Cleaning up

Objects stay in memory until they are destroyed, so call `destroy` when you are done.
Inside it, `codestroy ''` removes the object's locale.
