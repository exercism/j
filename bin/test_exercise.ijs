#! /opt/j9.7/bin/jconsole

NB. Test the example solution of an exercise with the `general/unittest` addon.
NB.
NB. usage: jconsole bin/test_exercise.ijs exercises/practice/leap/
NB.
NB. Prints the unittest report.
NB. The exit code is 0 if every test passed, 1 otherwise.

NB. x: absolute path of the example solution,  y: content of test.ijs
NB. Test the example solution instead of the stub, and run the ignored tests too
prepare=: dyad define
  y=. ('load ''[^'']+[.]ijs''' ; 'load <' , quote x) rxrplc y
  ('_ignore *=: *\d+' ; '_ignore=: 0') rxrplc y
)

NB. x: content of test.ijs,  y: unittest report
NB. Every test must be reported as OK, without errors outside of the tests (e.g. in `after_all`)
passed=: dyad define
  tests=. # '^test_\w+ *=:' rxmatches x
  ok   =. # '^\w+ [ .]*OK$' rxmatches y
  error=. # '^(Suite|Test) Error:$' rxmatches y
  (0 < tests) *. (tests = ok) *. 0 = error
)

main=: monad define
  require 'regex general/unittest'
  1!:44 > _1 { ARGV
  example=. (jpathsep 1!:43 '') , '/.meta/example.ijs'   NB. absolute, as the tests are run from `~temp`
  tests=. example prepare 1!:1 < 'test.ijs'
  temp_path=. jpath '~temp/test_exercise.ijs'
  tests 1!:2 < temp_path
  report=. unittest temp_path
  1!:55 < temp_path
  echo report
  exit -. tests passed report
)

NB. Without this, jconsole waits for input after an uncaught error
main_or_fail=: monad define
  try. main '' catch. echo 13!:12 '' end.
  exit 1
)

main_or_fail ''
