# MaxGuard: handoff for the next session (December 15, 2026)

Read this first, then `README.md` in this folder. Everything below is on this branch
(`claude/happy-newton-h26wx7`) or on `main`.

## Where the project stands

- `main` = `a73b083` (November 27): two unreviewed direct pushes by Karthik on top of the
  November 13 merges. It carries his KAR-01 captures (his own recordings, not the reference
  ones), KAR-02 fixtures made from them, Jakub's JAK-01 Zeek files, Jakub's JAK-02 Suricata
  config, the entire reference test suite (194 test files for code that does not exist yet),
  and 185 files of this scratch folder (`wip/reference-build/ref/...`) that must be deleted
  from `main`.
- Merged through pull requests: AHM-00 (Ahmad's row), KAR-00 (Karthik's row), KAR-01 (#18),
  the revert of the early AHM-02 merge (#16). Week 0 is done for Ahmad and Karthik only.
- Not on `main`: JAI-01, JAI-02 and every other W0–W3 task. Jaiden's branches hold mostly
  empty files; Jakub's `jakub/zeek-scripts` (correct code) has no pull request.
- Ahmad's own work: AHM-02 and AHM-03 are built, browser-verified (four review rounds) and
  sit on `ahmad/dashboard-queue` (tip `850a1b9`, both tasks) waiting for JAI-07, JON-02 and
  JON-04. AHM-04's attack review is done (results in `results/security-review/`); the
  document `docs/security-review-alpha.md` was never written; the ARCHITECTURE.md threat-table
  fix is on `ahmad/security-review-alpha`.
- `main` is still unprotected. No issues, milestones or labels exist
  (`scripts/create_issues.sh` never ran). The Fall alpha did not ship; Spring starts
  January 20, 2027.

## Open decisions for Ahmad (asked repeatedly, unanswered)

1. Protect `main` (ruleset `main-protection`, JAI-01 step 10 of `docs/roadmap/jaiden.md`).
2. Captures: swap in the 14 reference captures in `ref/tests/pcaps/` here (0 of 875 unit
   tests fail) or keep Karthik's (17 fail; list in the December 29 report).
3. Revoke the OpenRouter key that is in `main`'s history (five commits, tag
   `v0.8.0-Spring2026`); decide on a history rewrite (also five `scan_results.json` commits).
4. Re-date the roadmap for Spring (`docs/roadmap/README.md` and the eight guides).
5. A `GH_TOKEN` secret with admin rights, or run `ASSIGN=1 bash scripts/create_issues.sh`.
6. Ollama test with a real model: needs the network allow-list (`registry.ollama.ai`,
   `ollama.com`, `huggingface.co`, `github.com`) or Remote Control to Ahmad's laptop.

## Where things are in this folder

- `ref/`: the reference implementation (872 unit tests pass; `ref/tests/pcaps/` holds the
  reference captures, restored on November 15 after an ignore rule dropped them).
- `docgen/`: the roadmap generator; `python3 build_stage.py <TASK> <dir>` rebuilds the repo
  as it looks after any task; `render.py` regenerates `docs/roadmap/`.
- `results/dashboard-review/`: the four fix rounds and browser scripts.
- `results/security-review/`: AHM-04 attack scripts, findings, the lead's extra findings
  (archive file-count gap, impossible timestamps, wording), and the verifier verdicts.
- `results/team-audit/`: per-person W0–W3 audit and the team to-do list.
- `prs/`: the pull request texts.

## Gmail drafts waiting in Ahmad's mailbox (no recipients)

- October 29: the team's Week 3 to-do list.
- November 29: note to Karthik about the direct pushes (branch + PR, delete `wip/`, trim
  KAR-03 to its 16 files).

## Routine

The "MaxGuard lead week" check-in (Thursdays and Sundays, 8:58 AM ET) is bound to the old
session. Recreate it in the new one, or switch it off.
