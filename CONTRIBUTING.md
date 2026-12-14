# Contributing to MaterialColors

## Branches

MaterialColors has only one long-lived branch, `master`. It holds the code that we release, and it is the branch that pull requests target.

Every change is made on a feature branch created from `master`, named after the change, for example `fix-default-colors-on-pharo-11`. The feature branch is merged back into `master` through a pull request. We do not use a `development` branch anymore, so a pull request must not target it.

## Releases

We work on `master` and we release often. A change merged into `master` can be released as soon as it is ready, so keep each pull request small and self-contained.

Each release is a Git tag of the form `vX.Y.Z`, and the version follows semantic versioning:

- **X** is the major version. It changes for breaking changes.
- **Y** is the minor version. It changes for new features that stay backward compatible.
- **Z** is the patch version. It changes for bug fixes only.

Each release also moves the floating tags `vX.Y.x` and `vX.x.x` to the newest release of their line. The `floating-tags` workflow does this automatically when a release is published. Projects that depend on MaterialColors should depend on one of these floating tags rather than on `master`, so they receive compatible fixes without changing their baseline.

## Tests and CI

Each pull request runs the tests on every Pharo version listed in `.github/workflows/continuous.yml`. A pull request must pass on all of them before it is merged. If a version fails for a reason unrelated to your change, say so in the pull request.

## Code

Write the code in a Pharo image and export it to the Tonel files in `src`. Keep each class comment up to date, and put the tests in the `Material-Design-Colors-Tests` package.
