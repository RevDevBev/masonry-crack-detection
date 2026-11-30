#!/usr/bin/env bash
# Creates the milestone and one issue per workflow stage. Run inside the repo after `gh auth login`.
set -euo pipefail
MS="Masonry paper v1"
gh api repos/{owner}/{repo}/milestones -f title="$MS" >/dev/null 2>&1 || true
mk() { gh issue create --title "$1" --body "$2" --milestone "$MS"; }
mk "Stage 0: sign off scope, path and target journal" "Decide Fast/Standard/Strong (docs/TIMELINE.md) and primary journal (docs/TARGET_JOURNALS.md). Record in docs/DECISIONS.md."
mk "Stage 1: finalise review protocol and pilot the search" "Finalise docs/PROTOCOL.md; run a pilot search; store strings and exports in data/."
mk "Stage 2: search, screen, extract, appraise" "PRISMA flow, exclusion reasons, extraction table."
mk "Stage 3: draft the paper" "Results first, introduction last. Reframe v6 as journal sections."
mk "Stage 4: verify every reference and number" "Work through docs/REFERENCE_CHECK.csv. Start with the HIGH-risk rows in docs/DRAFT_AUDIT.md."
mk "Stage 5: hostile-reviewer pass" "Claude lists likely reviewer objections; author fixes."
mk "Stage 6: submission pack" "Cover letter, AI-use statement, formatting, preprint if allowed."
mk "Stage 7: revision" "Reviewer responses; tag each version."
