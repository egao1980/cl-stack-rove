# cl-stack-rove

The parts of [egao1980/rove](https://github.com/egao1980/rove) that need a cl-stack system. Rove depends on none; it has hooks, and loading this system fills them in.

```lisp
(defsystem "my-app/tests"
  :depends-on ("my-app" (:version "rove" "0.16.0") "cl-stack-rove")
  …)
```

Nothing to call: loading is enough.

## What it adds

| Rove feature | Rove alone | With cl-stack-rove |
|---|---|---|
| `rove:with-local-envs`, `rove:run :env` | SBCL, CCL, ECL, LispWorks, Miser. On ABCL: `rove:environment-setter-missing`, with a message that names this system | ABCL too, through [process-protocol](https://github.com/egao1980/process-protocol): the variables change for `uiop:getenv` and for child processes |

A suite needs it only when it changes environment variables on ABCL. Timeouts, `deftest-parametrize`, JUnit XML, `rove/mock` and `rove/property` need plain Rove only, and fixtures are in [rove-fixtures](https://github.com/egao1980/rove-fixtures).

It sets `rove:*environment-setter*` to a function of a name and a string (or `NIL`, to unset). To go back to Rove's own, bind or set that variable again.

The tests of process-protocol and concurrency-protocol must not depend on this system: that would be a loop.

## Tests

```bash
cl-repo test
```

The suite also runs Rove's own tests that change the environment (`rove/tests/cli-help`, `github-annotations`, `agent-default-reporter`, `fork`) with the setter of this system. On ABCL Rove's own run leaves them out.

## Changelog

- 0.1.0: `rove:*environment-setter*` through process-protocol.

MIT.
