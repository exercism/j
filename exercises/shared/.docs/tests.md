# Tests

To run the tests, follow these steps:

- Head to the exercise directory (e.g. `~/Exercism/j/hello-world`).
- Start a `jconsole` session (e.g. by typing `jconsole` or `ijconsole`) in a terminal.
- Load your solution file (e.g. `load 'hello-world.ijs'`).
- Load the unit test framework by typing `load 'general/unittest'`.
- Test your solution by typing `unittest 'test.ijs'`.

Alternatively, you can run the tests with a single command:

```shell
jconsole -js "load 'hello-world.ijs'" "echo unittest 'test.ijs'" "exit 0"
```

## Skipped tests

At first, only the initial test will be enabled.
This approach encourages you to solve the exercise step by step.
Each test includes a noun above its definition, with a name ending in `_ignore`.
To run the test, change its value to 0.

### Example

```j
leap_test_02_ignore=: 1 NB. Change this value to 0 to run this test
test_leap_test_02  =: monad define
...                     NB. test definitions
)
```
