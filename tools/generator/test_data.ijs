NB. Exercism test-data reader.
NB. TODO convert/json mis-encodes negative numbers. If encoding is ever needed, switch to convert/pjson. 
NB. convert/pjson outputs a 3 2-table, so all_cases, drop_excluded and load_exercise must change too.
require 'strings regex convert/json web/gethttp'

NB. validation
NB. ____________________________________________________________________

NB. Also:  *./@e.&'0123456789abcdefghijklmnopqrstuvwxyz-' *. *@# *. -.@(+./)@({. , {: , [: +./ 2 *./\ ])@('-'&E.)
valid_slug=: '[a-z0-9]+(-[a-z0-9]+)*'&rxeq

valid_file=: ''"_ ^: (-:&_1) @ freads


NB. tests.toml
NB. ____________________________________________________________________

NB. retrieve the boxed uuids of the tests marked `include = false`.
excluded_tests=:{{
  lines=. dltb each @: cutLF                NB. trimmed lines
  tests=. <;.1~ '[' = {.@>                  NB. one box per [uuid] section
  flags=. #~ (<'include = false')&e.S:1     NB. keep the excluded sections
  uuid =. [: }.@}:L:0 {.@>                  NB. '[abc]' -> 'abc'
  uuid @: flags @: tests @: lines :: (''"_) y
}}

NB. configlet
NB. ____________________________________________________________________

NB. configlet_data_dir ''  Returns the exercises dir of configlet's cached problem-specifications
configlet_data_dir=:{{
  exe=. hostpathsep 'bin/configlet' , #&'.exe' IFWIN
  'PREFIX len'=. (] ; #) 'Using cached ''problem-specifications'' dir: '

  NB. take the first line of the configler output, if it starts with PREFIX drop it (the rest is the path), else ''
  parse_dir=. (''"_)`(len&}.) @. (PREFIX -: len&{.) @ ({.~ i.&1@:(e.&CRLF))

  dir=. parse_dir shell exe , ' info -o -v d'
  dir=. ,&'/exercises/'^:(*@#) dir
  hostpathsep dir
}}

NB. providers
NB. ____________________________________________________________________
NB. Each returns the file text, or '' if the file is not available.

canonical_github=:{{
  url=. 'https://raw.githubusercontent.com/exercism/problem-specifications/main/exercises/' , y , '/canonical-data.json'
  '-s' gethttp url
}}

read_canonical=: valid_file @ hostpathsep @ (,&'/canonical-data.json')

NB. x canonical_local y   x: exercises dir (trailing '/'), y: exercise slug.
canonical_local=: ''"_`(read_canonical@,) @. (*@#@[)

NB. additional_cases y   y: path
NB. TODO: additional_cases=: valid_file @ hostpathsep @ (,&'/additional-test-cases.json')

NB. canonical
NB. ____________________________________________________________________

NB. monad case: y is exercise slug. Returns the first hit of git submodule, GitHub, configlet cache.
NB. dyad case : x is dir that directly contains a custom canonical-data.json, y is the exercise slug; Only x is tried, with no fallback.
canonical=:{{
  if.     *@# r=. 'problem-specifications/exercises/' canonical_local y do.
  elseif. *@# r=. canonical_github y                                    do.
  elseif. *@# r=. (configlet_data_dir '') canonical_local y             do.
  else.
    ('Cannot locate ' , y , '/canonical-data.json (tried submodule problem-specifications, GitHub and configlet cache)') 13!:8 (48)
  end.
  r
  :
  if. 0 = # x do. canonical y return. end.
  NB. custom path: the file must be directly inside x
  if. *@# r=. read_canonical x do.
  else.
    ('Cannot locate canonical-data.json in ' , x) 13!:8 (48)
  end.
  r
}}

decode=:{{
  try.
    assert. ((0~:L.) *. 2 = #) data=. dec_json y
  catch.
    'canonical-data.json: not a valid JSON object' 13!:8 (3)
  end.
  data
}}

NB. test extraction
NB. ____________________________________________________________________

all_cases=:{{
  NB. value stored under 'cases' at the top level
  tests_idx=. {::~ (1 , (<'cases') i.~ {.)

  NB. take the values, spread level-2 boxes, keep the 2-row tables and then recurse into nested 'cases' groups
  get_cases    =. $:^:((<'cases') e. {.)each @: (#~ 2 = # every) @: (<S:_1) @ tests_idx
  flatten_cases=. ([: ; (<^:(1 -.@-: #@$))each)^:_

  flatten_cases @: get_cases y
}}

NB. dyad case:   x are the extracted tests, y is exercise slug.
drop_excluded=:{{
  toml =. hostpathsep 'exercises/practice/' , y , '/.meta/tests.toml'
  excl =. excluded_tests freads toml        NB. '' if the file is missing: nothing is excluded
  uuids=. ({: {~ (<'uuid') i.~ {.)every x
  x #~ uuids -.@e. excl
}}

load_exercise=:{{
  data =. decode x canonical y
  name =. ;@({: {~ (<'exercise') i.~ {.) data
  tests=. all_cases data
  tests=. tests drop_excluded y
  name ; <tests
}}


NB. monad case: y is exercise slug. Look for canonical-data.json at the problem specs submodule, problem specs github repo, and configlet cache.
NB. dyad case : x is dir that directly contains a custom canonical-data.json, y is the exercise slug; Only x is tried, with no fallback.
get_data=:{{
  '' get_data y
  :
  'path slug'=. x;y
  if. -. valid_slug slug do. ('Invalid exercise slug: ' , slug) 13!:8 (3) end.
  path load_exercise slug
}}
