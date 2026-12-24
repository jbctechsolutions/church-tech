# church-tech

Workflow and skill setup live in `AGENTS.md`; this file holds only the checks.

## Checks (run before opening a PR)

This repo is planning docs plus a two-line wrapper script — there is no app yet,
so most of these are honestly "none". Show whatever you did run in the PR under
Testing.

- Install: none — `package.json` declares no dependencies and there is no lockfile
- Lint: none
- Types: none
- Tests: none
- Build: none — nothing deploys from this repo yet; `churchtech.jbc.dev` is still
  unscaffolded per `plan.md`
- Shell script changes: `bash -n scripts/vendor-compound-engineering.sh`
- No CI: there is no `.github/workflows/`, so nothing is gated on push. Run your
  checks locally or they do not happen.

When the site is scaffolded, replace these lines with the real install, lint,
types, test and build commands — do not leave "none" standing once there is code.

Repeated review comments get fixed at the source: add the rule here, to a
skill, or to a lint rule, instead of fixing the same thing PR after PR.
See REVIEW.md for what the reviewer flags and which paths are high risk.
