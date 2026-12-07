NB. command line entry: writes the test file of one exercise
NB. Usage:  jconsole tools/generator/run.ijs <slug> [<dir>]
NB.   slug  the exercise, e.g. leap
NB.   dir   optional: a directory holding a custom canonical-data.json (only it is read)
NB. Works from any directory: it changes to the repository root (two levels above
NB. this file) before loading the generator. Exits with 0 on success, 1 on failure.

cocurrent 'base'

usage=: 'usage: jconsole tools/generator/run.ijs <slug> [<dir>]'

NB. y is the path of this script
NB. Outputs the repository root, two levels up, with a trailing /
rootof=: {{
  y=. jpathsep y
  d=. (>: y i: '/') {. y
  d , '../../'
}}

NB. Reads the arguments, generates the test file and outputs the exit code
main=: {{
  args=. 2 }. ARGV
  if. -. (# args) e. 1 2 do.
    echo usage
    1 return.
  end.
  1!:44 rootof > 1 { ARGV
  if. -. fexist 'tools/generator/generate.ijs' do.
    echo 'run.ijs: cannot find the repository root from ', > 1 { ARGV
    1 return.
  end.
  load 'tools/generator/generate.ijs'
  slug=. > {. args
  dir=. > {: 1 }. args , <''
  bytes=. dir generate slug
  if. bytes -: _1 do.
    echo 'run.ijs: could not write ', testpath slug
    1 return.
  end.
  echo 'wrote ', (testpath slug), ' (', (": bytes), ' bytes)'
  0
}}

3 : 0 ''
try.
  code=. main ''
catch.
  echo 'run.ijs: ', 13!:12 ''
  code=. 1
end.
exit code
)
