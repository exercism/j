require 'general/unittest'

Note 
# TODO: rational-numbers (on hold)

## Decided

- A rational number is a pair `numerator denominator`, as in the canonical data: `[1, 2]` -> `1 2`.
  Results are pairs in lowest terms with a positive denominator.
- All groups are kept, including reduce. Results are compared with `-:`.
- In `expreal` the json input `x` is renamed to `base`: `base expreal r`.
- The template (`template.ijs.tmpl`) has one loop per group.

## Open

- Difficulty: likely 2 or 3 (arithmetic on pairs, gcd with `+.`, sign normalization).
- Instructions append: say that results must be in lowest terms with a positive
  denominator (`reduce 3 _4` gives `_3 4`).
- A solution can convert to J rationals and back with `2 x:` and still pass. Decide
  whether that is fine (it teaches the built-in type) or should be prevented.
- `expreal` returns a float, compared with tolerant `-:`. Check the generated
  literals (`0.333333333333333`) once the template runs.

## Rejected

- Built-in J rationals (`1r2`) as input: the exercise becomes naming primitives, and
  J reduces rational constants as it reads them (`2r4` is `1r2`), so reduce tests
  check nothing.
- Excluding the reduce tests: removes the only part with real content.
)



add=: 'You need to implement this verb.'13!:8 (55)
sub=: 'You need to implement this verb.'13!:8 (55)
mul=: 'You need to implement this verb.'13!:8 (55)
div=: 'You need to implement this verb.'13!:8 (55)
abs=: 'You need to implement this verb.'13!:8 (55)
exprational=: 'You need to implement this verb.'13!:8 (55)
expreal    =: 'You need to implement this verb.'13!:8 (55)
reduce     =: 'You need to implement this verb.'13!:8 (55)
