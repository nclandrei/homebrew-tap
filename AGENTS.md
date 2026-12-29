# Homebrew tap

## Workflow

- Work directly on `main`; no feature branches or PRs. Ask before pushing, deploying, dispatching workflows or making live writes. Production is read-only for verification. Scheduled jobs commit and push; check upstream changes before an approved push.
- Mac work: only the `personal` runner. If offline, stop and report the gap; never use bridgit or satellite.

## Refresh and debug

- `scripts/snapshot_formulas.json` drives `scripts/update_snapshot_formulas.py`. Change the manifest or renderer for generated `Formula/*.rb`, not just output. `--all` bypasses age, not `snapshot: false`. Keep the highest semver tag, commit date and short SHA in the version, full SHA in the archive URL and digest of those exact bytes.
- `Casks/*.rb` use release assets, not source snapshots. Inspect `.github/workflows/update-*-cask.yml` and upstream release writers for drift. In particular preserve Reaper’s conflict with `homebrew/cask/reaper` across regeneration: the scheduled template currently lacks it. Verify `Reaper.zip`, not the installer DMG.

## Prove changes

- Check Ruby syntax with `for f in Formula/*.rb Casks/*.rb; do ruby -c "$f" || exit 1; done`. Use Python 3.12 as in CI for the real refresh below. If GitHub is unavailable, check a previously downloaded archive against its formula and report freshness as unverified.
- Use `proving-changes`: from separate disposable copies before and after, run `time python3 scripts/update_snapshot_formulas.py --window-hours 24 --summary-path summary.md`. This reads GitHub and writes local formulas. Compare identical upstream SHAs, timings, summaries and diffs. Repeat to confirm zero rewrites; verify disabled entries stay byte-identical even with `--all`. Independently download the changed public asset or archive and compare `shasum -a 256` against the Ruby file.
- For install changes use an isolated disposable Homebrew prefix and local tap copy, not the published tap. Record silent terminal video plus `brew info --json=v2`, installation logs and `brew test` for the changed formula; for casks inspect staged bundle identity without launching. A syntax pass alone does not verify installation.
