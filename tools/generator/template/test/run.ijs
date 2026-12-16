NB. template engine tests
NB. Usage:  jconsole tools/generator/template/test/run.ijs   (from the repository root)
NB. Exits with 0 when every test passes, 1 on the first failure.

load 'tools/generator/template/template.ijs'

3 : 0 ''
try.
  load TMPL_DIR,'test/template_test.ijs'
  code=. 0
catch.
  echo 'template tests failed: ', 13!:12 ''
  code=. 1
end.
exit code
)
