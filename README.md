# Exercism J Track

[![Configlet][configlet-badge]][configlet-workflow-link] [![Test][test-badge]][test-workflow-link]

Exercism exercises in J.

```exercism/note
This track is not yet launched.
The list of implemented exercises can be viewed [on Exercism][exercises-link].
If you wish to work on this track, please post in the [Exercism Community Forum][forum-link] to discuss it with the team.
```

## Testing

The test scripts require a local J installation (with `jconsole` on your `PATH`) and the `general/unittest` package.
See [docs/INSTALLATION.md][installation-link] for setup instructions.

To test all exercises, run `./bin/verify-exercises.sh`.
This command will iterate over all exercises and check to see if their example implementation passes all the tests.

To test a single exercise, run `./bin/verify-exercise.sh <exercise-slug>`.

### Using Docker

The `./bin/verify-exercises-in-docker` script can also be used to test all exercises.
This script pulls (_downloads_) the track's [test runner][test-runners-link] [Docker image][docker-link] and then uses Docker to run that image to test an exercise.

```exercism/note
The main benefit of this approach is that it best mimics how exercises are tested in production (on the website).
Another benefit is that you don't have to install J locally, you just need Docker installed.
```

To test a single exercise, run `./bin/verify-exercises-in-docker <exercise-slug>`.

### Linting

[`configlet`][configlet-link] is an Exercism-wide tool for working with tracks. You can download it by running:

```shell
$ ./bin/fetch-configlet
```

Run its [`lint` command][lint-link] to verify if exercises have the required files and if config files are correct:

```shell
$ ./bin/configlet lint

The lint command is under development.
Please re-run this command regularly to see if your track passes the latest linting rules.

Basic linting finished successfully:
- config.json exists and is valid JSON
- config.json has these valid fields:
    language, slug, active, blurb, version, status, online_editor, key_features, tags
- Every concept has the required .md files
- Every concept has a valid links.json file
- Every concept has a valid .meta/config.json file
- Every concept exercise has the required .md files
- Every concept exercise has a valid .meta/config.json file
- Every practice exercise has the required .md files
- Every practice exercise has a valid .meta/config.json file
- Required track docs are present
- Required shared exercise docs are present
```

## Adding exercises

New (practice) exercises can be scaffolded with configlet:

```shell
$ ./bin/configlet create --practice-exercise <exercise-slug>
```

Optionally, you can also specify the exercise's difficulty (via `--difficulty`) and/or author's GitHub username (via `--author`):

```shell
$ ./bin/configlet create --practice-exercise <exercise-slug> --difficulty 3 --author foobar
```

Then:

1. Write a stub in `<exercise-slug>.ijs` and an example solution in `.meta/example.ijs`.
2. Write the test template in `.meta/template.ijs.tmpl` (see [Test generator](#test-generator)).
3. Generate `test.ijs` with `jconsole bin/test_generator.ijs <exercise-slug>`.
4. Verify the example solution with `./bin/verify-exercise.sh <exercise-slug>`.

If you are creating an exercise that is not in [problem-specifications][problem-specifications-link], write a `canonical-data.json` for it in the [problem-specifications format][canonical-data-link] and pass its directory to the generator (see [Test generator](#test-generator)):

```shell
$ jconsole bin/test_generator.ijs <exercise-slug> path/to/dir
```

## Updating exercises

To pull in new or changed test cases from [problem-specifications][problem-specifications-link], update the `problem-specifications` submodule, sync the exercise with configlet, and regenerate its tests:

```shell
$ git submodule update --remote problem-specifications
$ ./bin/configlet sync --update --tests include --exercise <exercise-slug>
$ jconsole bin/test_generator.ijs <exercise-slug>
```

Update the submodule first: the generator reads the canonical data from it, so if it is older than the data configlet synced `tests.toml` from, the new test cases are left out of `test.ijs`.
Commit the submodule update along with the regenerated tests.

To leave out a canonical test, set `include = false` for it in `.meta/tests.toml` and add a comment saying why.
The generator skips excluded tests.

If the exercise has a `.meta/template.ijs.tmpl`, its `test.ijs` is generated: do not edit it by hand; change the template and regenerate instead.
Exercises without a template have a hand-written `test.ijs`, which is edited directly.

## Test generator

The `test.ijs` of a practice exercise is generated from the exercise's canonical data and a template in `.meta/template.ijs.tmpl`.
The template syntax follows [Jinja][jinja-link], the template language most Exercism generators use, but everything inside a tag is plain J.

Run the generator from the repository root:

```shell
$ jconsole bin/test_generator.ijs <exercise-slug>
```

This writes `exercises/practice/<exercise-slug>/test.ijs` and prints a warning for every test that is missing its ignore line, its test verb, `Description`, `assert`, or (for tests expecting an error) its `_expect` line.

The canonical data is read from the first of these that has it:

1. the `problem-specifications` git submodule at the repository root (after cloning the track, fetch it with `git submodule update --init`),
2. the [problem-specifications][problem-specifications-link] repository on GitHub,
3. configlet's cached copy of problem-specifications.

To use a custom `canonical-data.json` instead, pass the directory holding it as a second argument:

```shell
$ jconsole bin/test_generator.ijs <exercise-slug> path/to/dir
```

The template syntax, the names and helpers available in a template, and worked examples are documented in the [test generator's README][generator-readme-link].


[configlet-badge]: https://github.com/exercism/j/actions/workflows/configlet.yml/badge.svg
[configlet-workflow-link]: https://github.com/exercism/j/actions/workflows/configlet.yml
[test-badge]: https://github.com/exercism/j/actions/workflows/test.yml/badge.svg
[test-workflow-link]: https://github.com/exercism/j/actions/workflows/test.yml
[exercises-link]: https://exercism.org/tracks/j/exercises
[forum-link]: https://forum.exercism.org/c/exercism/building-exercism/125
[installation-link]: docs/INSTALLATION.md
[test-runners-link]: https://exercism.org/docs/building/tooling/test-runners
[docker-link]: https://exercism.org/docs/building/tooling/test-runners/docker
[configlet-link]: https://exercism.org/docs/building/configlet
[lint-link]: https://exercism.org/docs/building/configlet/lint
[problem-specifications-link]: https://github.com/exercism/problem-specifications
[canonical-data-link]: https://github.com/exercism/problem-specifications/blob/main/README.md#test-data-canonical-datajson
[jinja-link]: https://jinja.palletsprojects.com/
[generator-readme-link]: tools/generator/README.md
