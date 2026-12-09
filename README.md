# Unsupported fork

This fork is for mirroring an upstream repository and maintaining change
branches until they are integrated upstream.

Please don't rely on this fork and instead use the upstream repository,
[owenthereal/upterm](https://github.com/owenthereal/upterm).

Branches here:

- `fork-allow-exec`: `allow-exec` (guests run commands without a terminal) and
  `session-limits` (idle timeout, end time) merged with `fork-ci`. Release tags
  are built from this branch.
- `allow-exec`, `session-limits`: each feature alone, the basis for an upstream
  pull request.
- `fork-ci`: the release workflow for this fork, and the guard that keeps
  upstream's `release.yaml` from running here.

Releases here are prereleases built by `.github/workflows/fork-release.yaml`.
They are not upstream releases.
