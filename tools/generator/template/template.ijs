NB. template engine: loads the tokenizer and the compiler, runs templates.
NB. It knows nothing about Exercism: the caller chooses, in NAMES, the names
NB. a template gets from y, and puts its helpers in the path of jtemplate.
NB. Usage:  NAMES_jtemplate_=: 'name';'tests'
NB.         text=. 'file.tmpl' renderfile_jtemplate_ data
NB.         echo compile_jtemplate_ 'text {= name =}'

require 'strings'
cocurrent 'base'
TMPL_DIR=: 'tools/generator/template/'
load TMPL_DIR,'tokenizer.ijs'
load TMPL_DIR,'compiler.ijs'

cocurrent 'jtemplate'

NB. running
NB. _____________________________________________________________________

NB. x is the template text, y is the object the template reads
NB. Outputs the rendered text
render=: {{ (3 : (compile x)) y }}

NB. y is the template file
NB. Outputs its text; a missing or blank file is an error
readtemplate=: {{
  t=. freads y                NB. freads: CRLF -> LF, as git may check templates out with CRLF
  if. t -: _1 do. ('template not found: ',y) 13!:8 (48) end.
  if. 0 = # t -. WS do. ('template is empty: ',y) 13!:8 (3) end.
  t
}}

renderfile=: {{ (readtemplate x) render y }}

cocurrent 'base'
