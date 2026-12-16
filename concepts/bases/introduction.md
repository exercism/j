# Introduction

`#.` turns a list of digits into a number, and `#:` turns a number into its digits.
As monads they use base 2.

```j
   #. 1 0 1
5
   #: 5
1 0 1
```

As a dyad, `#.` takes the base on the left.

```j
   10 #. 1 2 3
123
   16 #. 1 15
31
```

Dyadic `#:` needs one number on the left for each digit that you want.

```j
   2 2 2 2 #: 5
0 1 0 1
   10 10 10 #: 123
1 2 3
```
