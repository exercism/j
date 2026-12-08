# Tests

## TL;DR

- Head to the exercise directory (e.g. `~/Exercism/j/hello-world`).
- Start a `jconsole` session in a terminal.
- Load your solution file (e.g. `load 'hello-world.ijs'`).
- Load the unit test framework by typing `load 'general/unittest'`.
- Test your solution by typing `unittest 'test.ijs'`.

Alternatively, you can run the tests with a single command:

```shell
jconsole -js "load 'hello-world.ijs'" "echo unittest 'test.ijs'" "exit 0"
```

## J console session

If you're working on an exercise, say `hamming`, here's how the work should flow.

Edit `hamming.ijs` to write your solution, then start a J console in the exercise directory and load it:

```j
   load 'hamming.ijs'
```

Load the unit test framework:

```j
   load 'general/unittest'
```

To run the tests (after you have loaded your solution), type:

```j
   unittest 'test.ijs'
```

And then observe the results.
After changing your solution, load it again and rerun the tests.

## Command line

You can run the tests with a single command in the terminal using the `-js` flag:

```shell
jconsole -js "load 'hamming.ijs'" "echo unittest 'test.ijs'" "exit 0"
```

Each argument is a J sentence, and they are executed in order.
