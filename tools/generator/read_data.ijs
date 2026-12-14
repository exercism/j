NB. read_data.ijs: reads canonical-data.json of an exercise and outputs its tests as boxed data
NB. Entry point: test_data_readdata_
require 'strings regex convert/pjson web/gethttp'

cocurrent 'readdata'

NB. validation
NB. ____________________________________________________________________

NB. Also:  *./@e.&'0123456789abcdefghijklmnopqrstuvwxyz-' *. *@# *. -.@(+./)@({. , {: , [: +./ 2 *./\ ])@('-'&E.)
valid_slug=: '[a-z0-9]+(-[a-z0-9]+)*'&rxeq


NB. sources
NB. ____________________________________________________________________

NB. configlet_cache_dir '' returns the exercises dir of configlet's cached problem-specifications as described in the docs
configlet_cache_dir=:{{
  exe=. hostpathsep 'bin/configlet' , #&'.exe' IFWIN
  'PREFIX len'=. (] ; #) 'Using cached ''problem-specifications'' dir: '

  NB. take the first line of configlet output, if it starts with PREFIX drop it (the rest is the path), else ''
  parse_dir=. (''"_)`(len&}.) @. (PREFIX -: len&{.) @ ({.~ i.&1@:(e.&CRLF))

  dir=. parse_dir shell exe , ' info -o -v d'
  dir=. (,&'/exercises/')^:(*@#) dir
  dir
}}

fetch_remote=: ''"_ ^: ('{'~:{.) @ ('-s'&gethttp)
fetch_local =: ''"_ ^: (-:&_1) @ freads @ hostpathsep

FILE=: '/canonical-data.json'
gh=: {{ fetch_remote 'https://raw.githubusercontent.com/exercism/problem-specifications/main/exercises/' , y , FILE }}
sm=: {{ fetch_local 'problem-specifications/exercises/' , y , FILE }}
cc=: {{ if. *@# d=. configlet_cache_dir '' do. fetch_local d , y , FILE else. '' end. }}    NB. also: (configlet_cache_dir '') fetch_local@([ , FILE ,~ ])^:(*@#@[) ]


NB. additional_cases y   y: slug
NB. TODO: additional_cases=: valid_file @ hostpathsep @ (,&'/additional-test-cases.json')


NB. monad case: y is exercise slug. Returns the first hit of the git submodule, GitHub, or the configlet cache, in that order
NB. dyad case : x is directory that contains a custom canonical-data.json, y is the exercise slug; Only x is tried, with no fallback
fetch_data=:{{
  if.     *@# r=. sm y do.
  elseif. *@# r=. gh y do. 
  elseif. *@# r=. cc y do. 
  else.
    ('Cannot locate ' , y , '/canonical-data.json (tried submodule problem-specifications, GitHub and configlet cache)') 13!:8 (48)
  end.
  r
  :
  if. (0 e. $) x do. fetch_data y return. end.
  if. *@# r=. fetch_local x , FILE do.
  else.
    ('Cannot locate canonical-data.json in ' , x) 13!:8 (48)
  end.
  r
}}

NB. decode
NB. ____________________________________________________________________
NB. workaround for bigint values in JSON
NB. The available parser converts 19+ digits number to float, this verb makes sure the value is stored as extended precision (x:)
fix_bigint=: '(:|,|\[)\s*-?\d{19,}(?![\d.eE])'&((,&'x')rxapply)
NB. workaround for null values inside lists in JSON
NB. The available parser converts it to 0, this verb forces a null value inside a list to become an empty list
fix_null=: '(:|,|\[)\s*null(?!\w)'&((rplc&('null';'[]'))rxapply)

fix_json=: fix_bigint@fix_null

decode=:{{
  try.
    assert. *./ ((0~:L.),(2 = # , {:)@$) data=. dec_pjson_ fix_json y
  catch.
    'canonical-data.json: not a valid JSON object' 13!:8 (3)
  end.
  data
}}

NB. test extraction
NB. ____________________________________________________________________
get_cases=:{{
  CASES        =. <'cases'
  tests_idx    =. {::~ 1 ,~ [: i.&CASES {."1
  test_cases    =. $:^:([: CASES&e. {."1)each @ tests_idx
  flatten_cases=. ([: ; (<^:(1 -.@-: #@$))each)^:_
  group        =. flatten_cases`(,@<) @. (2 = #@$) each
  group @: test_cases y
}}

NB. included tests
NB. ____________________________________________________________________

NB. y is the text of tests.toml
NB. Outputs the boxed uuids of its tests that are not marked `include = false`
included_tests=:{{
  lines=. dltb each cutLF y                 NB. trimmed lines
  tests=. (<;.1~ '[' = {.@>) lines          NB. one box per [uuid] section
  incl =. (#~ -.@((<'include = false')&e.)every) tests
  (}.@}:@>@{.) each incl                    NB. '[abc]' -> 'abc'
}}

NB. x is the boxed list of extracted tests, y is the exercise slug
NB. Keeps the tests tests.toml lists and does not exclude: a canonical case
NB. missing from tests.toml has not been synced with configlet, so it is left out.
NB. Without a tests.toml every test is kept.
drop_excluded=:{{
  toml=. freads hostpathsep 'exercises/practice/' , y , '/.meta/tests.toml'
  if. toml -: _1 do. x return. end.
  incl=. included_tests toml
  uuid=. ({:"1 {~ [: i.&(<'uuid') {."1)
  keep=. (#~ uuid every e. incl"_)each
  (#~ 0 < #every) keep x
}}

NB. entry points
NB. ____________________________________________________________________

load_exercise=:{{
  data =. decode x fetch_data y
  name =. ({::~ 1 ,~ [: i.&(<'exercise') {."1) data
  if. name -.@-: y do. 
    ('canonical-data.json is for exercise ''' , name , ''', expected ''' , y , '''') 13!:8 (3) 
  end.
  tests=. get_cases data
  tests=. tests drop_excluded y
  name ; <tests
}}

NB. monad case: y is exercise slug. Look for canonical-data.json at the problem-specifications submodule, the problem-specifications GitHub repo, and configlet cache
NB. dyad case : x is directory that contains a custom canonical-data.json, y is the exercise slug; Only x is tried, with no fallback
test_data=:{{
  '' test_data y
  :
  'path slug'=. x;y
  if. -. valid_slug slug do. ('Invalid exercise slug: ' , slug) 13!:8 (3) end.
  path load_exercise slug
}}

cocurrent 'base'
