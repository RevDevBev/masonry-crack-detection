#!/usr/bin/env bash
# Creates a milestone and one issue per stage, each with a tickable checklist.
# Run inside the repo after `gh auth login`. Run it ONCE.
set -euo pipefail
MS="Masonry paper v1"
gh api repos/{owner}/{repo}/milestones -f title="$MS" >/dev/null 2>&1 || true
gh issue create --title "Week 1 — Decisions and database search" --body-file ".github/issue-bodies/01.md" --milestone "$MS"
gh issue create --title "Week 2 — Deduplicate and screen titles and abstracts" --body-file ".github/issue-bodies/02.md" --milestone "$MS"
gh issue create --title "Weeks 3–4 — Full-text screening" --body-file ".github/issue-bodies/03.md" --milestone "$MS"
gh issue create --title "Weeks 5–9 — Extraction and appraisal" --body-file ".github/issue-bodies/04.md" --milestone "$MS"
gh issue create --title "Weeks 10–14 — Drafting" --body-file ".github/issue-bodies/05.md" --milestone "$MS"
gh issue create --title "Weeks 15–17 — Verify every reference and number" --body-file ".github/issue-bodies/06.md" --milestone "$MS"
gh issue create --title "Week 18 — Hostile-reviewer pass" --body-file ".github/issue-bodies/07.md" --milestone "$MS"
gh issue create --title "Week 19 — Submission" --body-file ".github/issue-bodies/08.md" --milestone "$MS"
