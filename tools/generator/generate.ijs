NB. generator: writes the test file of one exercise from its canonical data and template
NB. Usage:  load 'tools/generator/generate.ijs'
NB.         generate 'leap'
NB.         'path/to/dir' generate 'leap'
NB. Stages, in the order they run:
NB.   read_data.ijs  canonical-data.json -> boxed data
NB.   suite.ijs      boxed data -> testsuite, test, input and expected locales
NB.   template/      template and testsuite -> text of the test file
NB.                  (templates call the verbs of helpers.ijs)

load 'tools/generator/read_data.ijs'
load 'tools/generator/suite.ijs'
load 'tools/generator/template/template.ijs'
load 'tools/generator/helpers.ijs'

NB. the names of the testsuite a template gets, and the verbs it can call:
NB. the helpers, and isobject and lit of suite.ijs
NAMES_jtemplate_=: 'suite';'name';'tests';'groups';'solutionfile'
coinsert_jtemplate_ 'jhelpers';'jsonobject'

cocurrent 'base'

NB. data
NB. _____________________________________________________________________

NB. monad case: y is the exercise slug
NB. dyad case : x is a directory holding a custom canonical-data.json, y is the exercise slug
NB. Outputs the testsuite
context=: {{
  (test_data_readdata_ y) conew 'testsuite'
  :
  (x test_data_readdata_ y) conew 'testsuite'
}}

tmplpath=: {{ 'exercises/practice/',y,'/.meta/template.ijs.tmpl' }}
testpath=: {{ 'exercises/practice/',y,'/test.ijs' }}

NB. checks
NB. _____________________________________________________________________

definition=: {{
  p=. (y E. x) i. 1
  if. p = #x do. '' return. end.
  d=. p }. x
  (2 + ((LF,')') E. d) i. 1) {. d
}}

NB. y is testsuite ; rendered text
NB. Prints a warning for each line a test is missing
checks=: {{
  'suite text'=. y
  for_t. tests__suite do.
    id=. testid_jhelpers_ t
    has=. +./@(E.&text)
    miss=. ''
    if. -. has id , '_ignore=:' do. miss=. miss , <'ignore line' end.
    def=. text definition 'test_' , id
    if. 0 = #def do.
      miss=. miss , <'test verb test_' , id
    else.
      if. -. +./ 'Description=:' E. def do. miss=. miss , <'Description' end.
      if. iserror__t do.
        if. -. has id , '_expect' do. miss=. miss , <id , '_expect (canonical error: ' , errmsg__t , ')' end.
      elseif. -. +./ 'assert' E. def do. miss=. miss , <'assert'
      end.
    end.
    if. #miss do. echo 'warning ' , id , ': missing ' , ', ' joinstring miss end.
  end.
  ''
}}

NB. entry points
NB. _____________________________________________________________________

NB. monad case: y is the exercise slug; canonical-data.json is searched as test_data_readdata_ does
NB. dyad case : x is a directory holding a custom canonical-data.json, y is the exercise slug
NB. Writes the test file and outputs the number of bytes written
generate=: {{
  '' generate y
  :
  suite=. x context y
  text=. (tmplpath y) renderfile_jtemplate_ suite
  checks suite ; text
  destroy__suite ''
  text fwrite testpath y
}}

NB. y is the exercise slug
NB. Outputs the J source its template compiles to, for debugging
generated=: {{ compile_jtemplate_ readtemplate_jtemplate_ tmplpath y }}
