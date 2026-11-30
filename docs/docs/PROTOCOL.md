# Protocol (Stage 0 + 1) — Masonry crack detection paper

Status: DRAFT for author sign-off. Nothing below is final until recorded in `DECISIONS.md`.

## 1. Working title
Deep learning for crack detection on masonry: a safety-focused review of false negatives, generalisation and evaluation practice

## 2. Contribution statement (one sentence, to be tested)
A masonry-specific systematic review that (i) maps architectures, datasets and metrics, (ii) compares studies on a common footing for false-negative rate (FNR = 1 − recall), (iii) identifies why masonry differs from concrete/pavement, and (iv) proposes a minimal evaluation protocol the field can adopt. Optional strengthening (Path B): a small reproducible benchmark in this repo.

## 3. Why this is needed (gap to be confirmed by the search)
Recent reviews found during scoping are mostly material-generic (concrete, pavement, mixed infrastructure): König et al. (2022, "What's Cracking?"), Kaveh and Alhajj (2024, Frontiers in Built Environment), Forlesi et al. (2025, IEEE Instrumentation & Measurement Magazine), a 2026 building-cracks systematic review (Encyclopedia), and a 2025 arXiv survey on crack-segmentation learning paradigms. Masonry-specific DL work (Dais, Loverdos, Dang, Shamsabadi, Katsigiannis, Hallee and others) is, as far as I can tell, rarely synthesised on its own. **The gap claim must be proven by the Stage 2 search, not assumed.** Details of these reviews are not yet verified.

## 4. Research questions
1. Which tasks, architectures, datasets and metrics are used in DL-based masonry crack detection, 2015–2026?
2. What false-negative rates are reported, and how comparable are they (task, patch vs pixel, split, dataset)?
3. Which masonry-specific factors (mortar joints, bond pattern, efflorescence, thin cracks, viewing angle, contrast) drive misses, and which mitigations are evidenced?
4. How well do models generalise across masonry types, structures and sites?
5. What minimal reporting and evaluation protocol would make masonry studies comparable?

## 5. Review method (PRISMA-style, to be finalised)
- Databases: Scopus, Web of Science, IEEE Xplore, ScienceDirect, plus Google Scholar and arXiv for grey/preprint checks.
- Draft search string (title/abstract/keywords): (masonry OR brick* OR "stone wall*" OR "heritage building*") AND (crack* OR defect* OR damage) AND ("deep learning" OR CNN OR "convolutional" OR segmentation OR transformer OR "neural network") — refine after a pilot run.
- Period: 2015 to the search date. Language: English.
- Include: peer-reviewed or archival preprints; masonry (brick, stone, block) surfaces; learning-based detection, classification or segmentation; reports at least one quantitative metric.
- Exclude: concrete/pavement-only studies (used only as background); no metrics; duplicates; non-image methods (kept for a short "complementary sensing" section only).
- Screening: title/abstract then full text; record counts at each step for the PRISMA diagram; log reasons for exclusion.
- Extraction table (one row per study/experiment): task, architecture, pretraining, dataset (source, size, masonry type), split protocol (random vs cross-structure), metrics, FNR as reported or derived, failure modes discussed, code/data availability.
- Quality appraisal: simple checklist (leakage risk, split protocol, dataset size, reporting completeness).
- Reproducibility: search date, exact strings and exports stored in `data/` (not the full texts).

## 6. Scope decision: Fast path (chosen)
Masonry-only (brick, stone, block) with a PRISMA-lite process, about 50–70 studies, no benchmark. Concrete and pavement studies are background only. The benchmark below is deferred to a possible follow-up paper.

## 6a. Optional benchmark (deferred)
Re-train 2–3 architectures (e.g. MobileNet classifier; U-Net with MobileNet encoder; one transformer-based model) on public masonry data under one fixed protocol, reporting FNR with confidence intervals, plus a cross-dataset test. Datasets and licences recorded in `data/DATA.md`. Decide after the search shows which datasets exist.

## 7. Paper structure (journal paper, not thesis chapter)
Abstract; 1 Introduction (problem, gap, contributions); 2 Background (masonry and failure modes, short); 3 Review method; 4 Results (landscape, performance synthesis, masonry-specific challenges, generalisation); 5 Discussion (evaluation protocol, open problems, limitations); 6 Conclusions. The current draft (v6) maps mostly onto sections 2 and 4.

## 8. Target journals
See `TARGET_JOURNALS.md`. Final choice recorded in `DECISIONS.md` before drafting Section 1.
