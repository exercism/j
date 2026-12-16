load 'hello-world.ijs'

hello_test_01_ignore=: 0
test_hello_test_01  =: monad define
  Description=: 'Say Hi!'

  expected=. 'Hello, World!'
  assert expected -: hello_world
)
