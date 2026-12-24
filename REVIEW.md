# Review guide

Instructions for the AI reviewer (and for me when I review). Keep this short and
specific; every line should change what gets flagged.

Today this repo is a public plan, not an app: `plan.md`, `AGENTS.md`, a
scripts-only `package.json`, and one wrapper script. The review risk is therefore
mostly about what the plan commits to in public, not about code paths.

## What a failure looks like here

- A client name, church name, logo, or case-study URL added to `plan.md` or to
  site copy. `plan.md` "Open decisions" lists these as explicitly ungated — they
  need written permission before they go anywhere public, and this repo is public.
- Anything pulled across from `proposal-management` (private) — pricing for a
  named client, deal status, contact names. `plan.md` says not to surface those.
- A change that moves the canonical URL off `churchtech.jbc.dev`, or that drops
  the `jbc.dev/churchtech` → `churchtech.jbc.dev` redirect. `plan.md` commits this
  URL as the destination for footer attributions on shipped JBC platforms, so
  changing it is a change to links that live outside this repo.
- Real email addresses or phone numbers as the discovery CTA. The CTA URL is still
  an open decision; a placeholder is correct, a live personal inbox is not.
- `scripts/vendor-compound-engineering.sh` changed to run anything other than the
  global installer at `~/.cursor/scripts/`, or to fetch an unpinned/renamed
  release. It executes on a maintainer machine with no sandbox.
- A `package.json` script that runs a remote package not already named there
  (`bunx @every-env/compound-plugin`), or that drops the `$HOME/.bun/bin` PATH
  pin the existing scripts rely on.
- Loosening `.gitignore` so `.env`, `.env.*`, or `dist/` can land in a public repo.
- Once the site is scaffolded: a form, analytics tag, or CTA posting to a host
  that is not named in `plan.md`, and any member, donor, or attendee data touched
  by it.

## Always flag

- Secrets, tokens or personal data in code, logs, fixtures or docs.
- A new endpoint, action or page with no auth check where its neighbors have one.
- Changes to the High-risk paths below without a "How to revert" in the PR.
- A behavior change with no test, or a test that cannot fail.

## High-risk paths

Changes here are never "low risk", whatever the diff size.

- `plan.md` — the positioning, the canonical URLs, and the permission gates on
  client names and case studies all live here.
- `scripts/vendor-compound-engineering.sh` — executes a script from `$HOME`.
- `package.json` — its scripts run remote packages on a maintainer machine.
- `.gitignore` — the only thing keeping `.env` out of a public repo.

Add the real ones as they appear: CI workflows, deploy and redirect config
(`vercel.json`), and anything handling form submissions or member data. None of
those exist yet.

## Skip

"Always flag" wins over this list: secrets and personal data get flagged even
in a skipped path.

- `node_modules/`, `dist/`, lockfiles, and anything else `.gitignore` covers.
- Wording and ordering churn inside `plan.md`'s "Open decisions" and
  "Implementation phases" sections — those are meant to move. Flag only the
  client names, URLs and private-repo spillover called out above.
- `AGENTS.md` skill-version and install-command updates.
- Markdown formatting and heading-style nits.

## Output rules

- Start the summary with a count: "N important, N nits".
- Tag each finding Important, Nit, or Pre-existing.
- Every finding cites a file and line and says what breaks, not just what looks odd.
- At most 5 nits per review.
- Do not repeat a finding already posted on this PR.
- After three rounds, say so and ask me to reconsider the approach.
- After the first two passes, review only the new diff.
