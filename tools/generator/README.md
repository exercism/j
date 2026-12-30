# J track test generator

Generates the `test.ijs` of a practice exercise from its canonical data and a
template. The templates follow the style of Jinja, the template language most
Exercism generators use, but everything inside a tag is plain J.

## Usage

From the repository root, in a terminal:

```
jconsole bin/test_generator.ijs leap                  # writes exercises/practice/leap/test.ijs
jconsole bin/test_generator.ijs leap path/to/dir      # reads path/to/dir/canonical-data.json only
```

Without a directory, `canonical-data.json` is read from the first of: the
`problem-specifications` submodule (`git submodule update --init` fetches it),
GitHub, and configlet's cache.

Or in a J session:

```j
load 'tools/generator/generate.ijs'
generate 'leap'                NB. writes exercises/practice/leap/test.ijs
'path/to/dir' generate 'leap' NB. same, reading path/to/dir/canonical-data.json only
echo generated 'leap'          NB. the J the template compiles to
```

## Templates

Three kinds of tag, as in Jinja:

| Tag | Jinja | Does |
|---|---|---|
| `{% J statement %}` | `{% for x in y %}` | runs a J line: `for_t. tests do.`, `if. iserror__t do.`, `else.`, `end.`, `k =. 0` |
| `{= J expression =}` | `{{ x }}` | writes the value of a J expression (`":` is applied) |
| `{# comment #}` | `{# comment #}` | nothing |

Jinja's `{{ }}` is replaced by `{= =}` so that `{{ }}`, a direct definition in J,
can be written in a template as plain text, without escaping.
Inside `{% %}` and `{= =}` a J string may contain `%}` or `=}`.
A template runs as one J verb that collects its text in the local `out` and reads the testsuite
from `y`: do not assign either name in a template.

A line holding only a `{% %}` or `{# #}` tag disappears from the output,
newline included; `{= =}` never removes a line:

```
{% for_t. tests do. %}          ->  (no line)
NB. {= description__t =}        ->  NB. ability modifier for score 5 is -3
{% end. %}                      ->  (no line)
```

### Names available in the testsuite

| Name | Contains | Example |
|---|---|---|
| `name` | the exercise slug | `'dnd-character'` |
| `tests` | every test, in canonical order (excluded tests removed) | loop with `for_t. tests do.` |
| `groups` | the tests per group: one box per group of the canonical data, and one per case outside a group | `0 {:: groups` is the first group |
| `suite` | the testsuite object itself | |
| `solutionfile` | the solution file name, quoted for `load` | `'dnd-character.ijs'` |

### Names available for a test `t`

Each field of the test's json becomes a name; the generator adds the `*lit` names
(J literals, ready to be written into the test file) and a few derived ones.
Examples for `ability modifier for score 5 is -3` (dnd-character) and for
`zero is an error` (collatz-conjecture, an error):

| Name | Contains | dnd-character | collatz-conjecture (error) |
|---|---|---|---|
| `description__t` | the description, as a string | `ability modifier for score 5 is -3` | `zero is an error` |
| `descriptionlit__t` | the description as a J literal: quoted, `'` doubled | `'ability modifier for score 5 is -3'` | `'zero is an error'` |
| `property__t` | the property, as in the json (camelCase) | `modifier` | `steps` |
| `argnames__t` | input field names (boxed) | `score` | `number` |
| `argslit__t` | input values as J literals (boxed) | `5` | `0` |
| `expectlit__t` | the whole expected value as a J literal (a string) | `_3` | the literal of the error object |
| `expnames__t` | for an object: its keys (boxed); empty otherwise | (empty) | `error` |
| `expectlits__t` | for an object: one literal per key (boxed), parallel to `expnames__t`; empty otherwise | (empty) | `'Only positive integers are allowed'` |
| `order__t` | the test's position in `tests`, from 1, counting all groups | `3` | `5` |
| `iserror__t` | 1 when the expected value is an error | `0` | `1` |
| `errmsg__t` | the canonical error message, or `''` | `''` | `Only positive integers are allowed` |
| `uuid__t`, `input__t`, `expected__t`, ... | the remaining json fields, as decoded | | |

Two verbs of `suite.ijs` can also be called from a template:

| Verb | Does | Example |
|---|---|---|
| `isobject` | 1 when a decoded value is a json object | `{% if. isobject expected__t do. %}` |
| `lit` | the J literal of a value | `{= lit 1 2 3 =}` writes `1 2 3` |

JSON `null` decodes to `0$0`, the same value as an empty list `[]`, so a template
cannot tell them apart. Where the difference matters for an exercise, the template
writer decides how to handle it.

## Helpers

Defined in `tools/generator/helpers.ijs`; every template can call them.
The examples assume `name` is `'dnd-character'` and `t` is its third test
(`order__t` 3): property `modifier`, input `{"score": 5}`, expected value `-3`.

### The lines every test needs

`y` is the test. Test names follow the track's format `test_<property>_test_<order>`:
the property in snake_case and `order__t`, zero-padded.

```
{= ignoreline t =}              modifier_test_03_ignore=: 1 NB. Change this value to 0 to run this test
{= testname t =}                test_modifier_test_03
{= descriptionline t =}         Description=: 'ability modifier for score 5 is -3'
{= testid t =}_expect=: 'domain error'     modifier_test_03_expect=: 'domain error'
```

`ignoreline` gives `0` for the first test only, so only the first test runs.

None of these indents: the template writes the indentation, as in `  {= descriptionline t =}`.

### Calls

These verbs output, as text, the call of the verb under test with the test's input
values written in. `y` is the test. The verb's name is the property; give another
name as `x` when the solution uses a different one.

```
{= asmonad t =}                          modifier 5
{= 'modifier_character_' asmonad t =}    modifier_character_ 5
```

| Verb | Inputs | Output |
|---|---|---|
| `asmonad` | one, or none | `leapYear 2015`, `total ''` |
| `asdyad` | two | `(2 2$'RCGG') plants 'Alice'` |
| `asdyadswap` | two, in reverse order | `('Alice') plants 2 2$'RCGG'` |
| `asboxes` | any number | `verb (a);(b);(c)` |

Inputs are used in the order of the canonical data. The left argument of a dyad is
always in parentheses. A verb given the wrong number of inputs stops with an error.

### Values

`assignlines t` outputs the test's values as assignments, one per line, with the
copulas aligned. It is the one helper that indents: every line gets two spaces, so
write it at the start of the line:

- each input, by its name;
- the expected value: as `expected` when it is a plain value, one line per key when
  it is an object, and nothing when the test expects an error.

```
{= assignlines t =}
  score   =. 5
  expected=. _3
```

For values the template builds itself, give the names as `x` and the J literals as
`y`, both boxed and of the same length:

```
{= (argnames__t , <'expected') assignlines lits , <expectlit__t =}
```

### Text

```
{= snake 'leapYear' =}          leap_year
{= snake name =}                dnd_character
{= pad2 4 =}                    04
{= quote 'it''s' =}             'it''s'   (the standard library's quote)
```

### A complete test

```
{% for_t. tests do. %}
{= ignoreline t =}
{= testname t =}  =: monad define
  {= descriptionline t =}

{= assignlines t =}
  assert expected -: {= asmonad t =}
)

{% end. %}
```

### A test that expects an error

The test needs an `_expect` line and calls the verb without `assert`. From the
hamming template:

```
{% for_t. tests do. %}

{= ignoreline t =}
{% if. iserror__t do. %}
{= testid t =}_expect=: 'length error'
{% end. %}
{= testname t =}  =: monad define
  {= descriptionline t =}

{= assignlines t =}
{% if. iserror__t do. %}
  {= asdyad t =}
{% else. %}
  assert expected -: {= asdyad t =}
{% end. %}
)
{% end. %}
```

For `disallow second strand longer` this writes:

```j
distance_test_07_ignore=: 1 NB. Change this value to 0 to run this test
distance_test_07_expect=: 'length error'
test_distance_test_07  =: monad define
  Description=: 'disallow second strand longer'

  strand1=. 'ATA'
  strand2=. 'AGTG'
  ('ATA') distance 'AGTG'
)
```

### Several groups

Loop over each group with `n {:: groups` when the groups need different bodies. The
numbering continues across groups, since the helpers use `order__t`. From the
dnd-character template, the first two of its four groups:

```
{% for_t. 0 {:: groups do. %}
{= ignoreline t =}
{= testname t =}  =: monad define
  {= descriptionline t =}

  assert {= expectlit__t =} -: {= 'modifier_character_' asmonad t =}
)

{% end. %}
{% for_t. 1 {:: groups do. %}
{= ignoreline t =}
{= testname t =}  =: monad define
  {= descriptionline t =}

  assert ability_within_range ability_character_ ''
)

{% end. %}
```

The first group gives `test_modifier_test_01` to `test_modifier_test_16`; the second
group's test is `test_ability_test_17`.

## Files

```
bin/test_generator.ijs      command line: jconsole bin/test_generator.ijs <slug> [<dir>]
tools/generator/
  generate.ijs              entry: context, generate 'slug', generated 'slug'
  read_data.ijs             canonical-data.json -> boxed data (locale readdata)
  suite.ijs                 boxed data -> testsuite, test, input and expected locales
  helpers.ijs               the helpers templates call (locale jhelpers)
  template/                 the engine; it knows nothing about Exercism
    template.ijs            loads tokenizer and compiler, runs templates (render)
    tokenizer.ijs           template text -> tags and text (dyadic ;:)
    compiler.ijs            tags -> source of a J verb (compile)
    test/
      run.ijs               jconsole tools/generator/template/test/run.ijs (exit 0 or 1)
      template_test.ijs
exercises/practice/<slug>/
  .meta/template.ijs.tmpl   the template of that exercise
  test.ijs                  generated
problem-specifications/     submodule: the canonical data
```

`generate.ijs` connects the engine to the rest: it sets `NAMES_jtemplate_`, the
names of the testsuite a template gets (`suite`, `name`, `tests`, `groups`,
`solutionfile`), and puts the `jhelpers` locale in the engine's path.
