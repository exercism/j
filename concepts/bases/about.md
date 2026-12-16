# About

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

## Unknown number of digits

If there are too few positions on the left, the higher digits are lost.

```j
   10 10 #: 123
2 3
```

To get exactly as many digits as needed, use the inverse of `#.`.

```j
   10 #.^:_1 ] 12345
1 2 3 4 5
```

## Mixed bases

The positions do not need to have the same base.
Hours, minutes and seconds use 24, 60 and 60:

```j
   24 60 60 #: 3661
1 1 1
   24 60 60 #. 1 1 1
3661
```

An infinite first position collects everything that is left over.

```j
   _ 60 #: 135
2 15
```

## Several numbers

Each number gets its own row, filled on the left to the same length.

```j
   #: 1 2 5
0 0 1
0 1 0
1 0 1
```

`#.` works on rows, so it converts the table back.

```j
   #. #: 1 2 5
1 2 5
```

## Sets as bits

Each binary digit can stand for one yes-or-no option.
Combined with copy (`#`), the digits select items.

```j
   (2 2 2 #: 5) # 'rwx'
rx
```
