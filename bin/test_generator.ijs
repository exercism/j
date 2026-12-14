NB. command line entry: writes the test file of one exercise from its template
NB. Usage:  jconsole bin/test_generator.ijs <slug> [<dir>]
NB.   slug  the exercise, e.g. leap
NB.   dir   optional: a directory holding a custom canonical-data.json (only it is read)
NB. Run it from the repository root. The exercise needs .meta/template.ijs.tmpl
NB. Exits with 0 on success, 1 on failure. See tools/generator/README.md

cocurrent 'base'

NB. Reads the arguments, generates the test file and outputs the exit code
main=: {{
  args=. 2 }. ARGV
  if. -. (# args) e. 1 2 do.
    echo 'usage: jconsole ', (> 1 { ARGV), ' <slug> [<dir>]'
    1 return.
  end.
  if. -. fexist 'tools/generator/generate.ijs' do.
    echo 'test generator: run it from the repository root'
    1 return.
  end.
  load 'tools/generator/generate.ijs'
  slug=. > {. args
  dir=. > {. 1 }. args , <''
  bytes=. dir generate slug
  if. bytes -: _1 do.
    echo 'test generator: could not write ', testpath slug
    1 return.
  end.
  echo 'wrote ', (testpath slug), ' (', (": bytes), ' bytes)'
  0
}}

3 : 0 ''
try.
  code=. main ''
catch.
  echo 'test generator: ', 13!:12 ''
  code=. 1
end.
exit code
)
