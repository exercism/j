NB. template engine tests: tokenizer and rendering against a fake object

cocurrent 'base'
T=: tokenize_jtemplate_
kinds=: }. @ (> @ (0 {"1 ]))
bodies=: }. @ (1 {"1 ])
texts=: 2 {"1 ]
failed=: {{ try. 0 [ T y catch. 1 end. }}

NB. tokenizer
assert (kinds T 'a{% s %}b{= e =}{# c #}') -: 0 1 2
assert (texts T 'a{% s %}b') -: (,'a');,'b'
assert failed '{% x'
assert (bodies T '{% a ''%}'' %}') -: ,<' a ''%}'' '        NB. closer inside a J string
assert (texts T 'a',LF,'  {% x %}',LF,'b') -: ('a',LF);,'b'   NB. standalone line removed
assert (texts T '{% a %}',LF,'{% b %}',LF,'z') -: '';'';,'z'
assert (texts T 'a {% x %} b') -: 'a ';' b'                  NB. inline tag untouched
assert (texts T '{= x =}',LF) -: '';,LF                      NB. {= =} never removes a line

NB. lone { before a tag stays text (merge relies on this)
assert (texts T '{{{% a %}') -: '{{';''
assert (kinds T 'a{b{= x =}') -: ,1

NB. rendering against a fake object: the template gets name and tests
cocurrent 'fakecase'
create=: {{ 'description property iserror'=: y [ '' }}
cocurrent 'fakesuite'
create=: {{ name=: 'demo' [ groups=: tests=: y [ '' }}
cocurrent 'base'

NAMES_jtemplate_=: 'name';'tests'
suite=: (('one';'add';0) conew 'fakecase') , ('two';'sub';1) conew 'fakecase'
suite=: suite conew 'fakesuite'
r=: {{ x render_jtemplate_ suite }}
j=: {{ ; y ,&.> LF }}

assert 'it''s' -: 'it''s' r ''
assert ('a',LF,'b') -: ('a',LF,'b') r ''
assert 'ab' -: 'a{# hidden #}b' r ''
assert 'demo5' -: '{= name =}{% x =. 5 %}{= x =}' r ''
assert ('add_1',LF,'sub_2',LF) -: (j '{% for_t. tests do. %}';'{= property__t =}_{= >: t_index =}';'{% end. %}') r ''
assert ('O one',LF,'E two',LF) -: (j '{% for_t. tests do. %}';'{% if. iserror__t do. %}';'E {= description__t =}';'{% else. %}';'O {= description__t =}';'{% end. %}';'{% end. %}') r ''

smoutput 'template tests passed'
