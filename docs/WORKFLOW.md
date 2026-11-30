# Paper workflow (reusable template)

| Stage | What happens | Where it lives |
|---|---|---|
| 0 Scope | Contribution sentence, research questions, target venue, constraints | `docs/PROTOCOL.md`, `docs/TARGET_JOURNALS.md` |
| 1 Protocol | Fix the method before starting (search and screening rules, or datasets, metrics, baselines) | `docs/PROTOCOL.md` |
| 2 Evidence | Run the search or the experiments; log every result with its source or command | `data/`, `dev/`, `results/` |
| 3 Draft | Write section by section; introduction last | `manuscript/` |
| 4 Verify | Check every citation against its source; trace every number to a file | `docs/REFERENCE_CHECK.csv`, `docs/DECISIONS.md` |
| 5 Stress test | Hostile-reviewer pass; author fixes weaknesses | `docs/` |
| 6 Submit | Cover letter, AI-use disclosure, formatting, preprint | `manuscript/` |
| 7 Revise | Reviewer-response letter; tag each version | Git tags |

Rules: the author owns every claim, result and reference. AI use is logged in `docs/AI_USAGE.md`. Decisions go in `docs/DECISIONS.md`. One GitHub issue per stage, one milestone per paper.
