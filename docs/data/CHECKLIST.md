# Masonry paper checklist (Fast path, 19 weeks)

Tick items in the matching GitHub **Issue** (task lists are only clickable in issues, not in this file). This file is the readable overview; keep both in step.

## Week 1 — Decisions and database search
*Week 1 (1–7 Dec)*

- [ ] Confirm target journal (proposed: Journal of Building Engineering) and record it in `docs/DECISIONS.md`
- [ ] Check JBE in the Jisc Open Policy Finder (Transitional Agreement Lookup) for Liverpool Hope; note the result in `docs/DECISIONS.md`
- [ ] Read JBE author guidelines: article types, review articles, word limit, reference style, preprint policy
- [ ] Confirm Hope library access to Scopus and Web of Science (if not, use OpenAlex and note it in the protocol)
- [ ] Create a Zotero library for this project
- [ ] Run the Scopus search (string in `docs/SEARCH_STRINGS.md`); export all fields incl. abstract as CSV to `data/search/`
- [ ] Run the Web of Science search; export full records as RIS to `data/search/`
- [ ] Fill in `docs/SEARCH_LOG.md` (date, database, string, filters, number of records)
- [ ] Commit and push the exports
- [ ] Send the exports to Claude in chat

## Week 2 — Deduplicate and screen titles and abstracts
*Week 2 (8–14 Dec)*

- [ ] Claude: deduplicate records and report counts for the PRISMA diagram
- [ ] Claude: screen titles and abstracts against the inclusion/exclusion rules; log decisions and reasons
- [ ] You: spot-check about 10% of the screening decisions and report disagreements
- [ ] Add the 15 pilot candidates (`data/search/candidates_pilot.csv`) if they are missing from the exports
- [ ] Freeze the full-text list and commit it

## Weeks 3–4 — Full-text screening
*Weeks 3–4 (15–28 Dec)*

- [ ] Download full-text PDFs through Hope access (keep them local, never commit PDFs)
- [ ] Upload PDFs to Claude in batches of 5–10
- [ ] Claude: full-text screening with exclusion reasons
- [ ] Final included-study list agreed (about 50–70 studies) — **gate 2**
- [ ] Update PRISMA counts in `docs/PROTOCOL.md`

## Weeks 5–9 — Extraction and appraisal
*Weeks 5–9 (Jan–early Feb)*

- [ ] Claude: pre-fill the extraction table for each included study from its PDF
- [ ] You: verify each row against the paper (task, architecture, dataset, split, metrics, FNR)
- [ ] Quality appraisal checklist completed for all studies
- [ ] Comparison tables built (by task, material and metric; FNR comparability)
- [ ] Fix the masonry-specific findings (mortar joints, thin cracks, generalisation, datasets)
- [ ] Paper outline agreed — **gate 3**

## Weeks 10–14 — Drafting
*Weeks 10–14 (Feb–Mar)*

- [ ] Reframe draft v6 into journal sections (not a thesis chapter)
- [ ] Fix the known draft errors listed in `docs/DRAFT_AUDIT.md` (Dais accuracy vs F1, Hallee, Loverdos)
- [ ] Results sections drafted
- [ ] Discussion and proposed evaluation protocol drafted
- [ ] Introduction and abstract drafted last
- [ ] Figures, PRISMA diagram and tables finished
- [ ] Full manuscript v1 complete — **gate 4**

## Weeks 15–17 — Verify every reference and number
*Weeks 15–17 (Mar)*

- [ ] Every reference checked in `docs/REFERENCE_CHECK.csv` (exists, authors, venue, DOI)
- [ ] Every number in text and tables traced to its source paper
- [ ] Novelty claims re-checked against the final search
- [ ] Unused references removed; standards cited properly
- [ ] Verification complete — **gate 5**

## Week 18 — Hostile-reviewer pass
*Week 18 (early Apr)*

- [ ] Claude: list likely reviewer objections
- [ ] You: fix each objection or write the reason you will not
- [ ] Language and consistency pass (UK English, terms, abbreviations)

## Week 19 — Submission
*Week 19 (mid Apr)*

- [ ] Format to JBE guidelines
- [ ] Cover letter written
- [ ] AI-use statement written from `docs/AI_USAGE.md`
- [ ] Preprint posted (only if JBE policy allows)
- [ ] Submit as corresponding author with Hope email and affiliation
- [ ] Tag the repo `v1-submitted`
