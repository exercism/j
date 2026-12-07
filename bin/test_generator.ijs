NB. command line entry: writes the test file of one exercise from its template
NB. Usage:  jconsole bin/test_generator.ijs <slug> [<dir>]
NB.   slug  the exercise, e.g. leap
NB.   dir   optional: a directory holding a custom canonical-data.json (only it is read)
NB. Run it from the repository root. The exercise needs .meta/template.ijs.tmpl
NB. See tools/generator/README.md

load 'tools/generator/run.ijs'
