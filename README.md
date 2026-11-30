# Deep Learning-Based Crack Detection in Masonry Structures

Systematic literature review plus a reproducible benchmark of CNN-based crack classification and segmentation (e.g. MobileNet, U-Net encoder-decoders) on public masonry datasets.

**Status:** Stage 0 (scope and protocol drafted) · **Author:** Hamzah Al-Zu'bi · **Licence:** MIT (code), data licences as stated in `data/`

## Start here
- `docs/PROTOCOL.md`: scope, research questions, review method
- `docs/DRAFT_AUDIT.md`: audit of the current draft
- `docs/TARGET_JOURNALS.md` and `docs/TIMELINE.md`: venue shortlist and effort estimates
- `docs/WORKFLOW.md`: the stage-by-stage paper workflow

## Research questions
1. Which tasks, architectures, datasets and metrics are used in DL-based masonry crack detection, 2015–2026?
2. What false-negative rates are reported, and how comparable are they?
3. Which masonry-specific factors drive misses, and which mitigations are evidenced?
4. How well do models generalise across masonry types, structures and sites?
5. What minimal reporting and evaluation protocol would make masonry studies comparable?

## Repository layout
```
├── README.md
├── data/            raw/ (git-ignored), interim/, processed/, DATA.md
├── dev/src/data/
├── dev/src/models/
├── dev/src/eval/
├── dev/notebooks/
├── dev/tests/
├── dev/configs/
├── manuscript/      LaTeX source, figures, references.bib
├── docs/            protocol, decisions, AI_USAGE.md
├── results/         generated tables and figures (git-ignored by default)
└── .github/workflows/
```

## Data
Use public datasets only. Record source, licence and download date for each in `data/DATASETS.md`.

## Getting started
```bash
python -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt
pytest
```

## Results
_To be filled as experiments complete: a results table, one headline figure, and the command that reproduces them._

## Citation
See `CITATION.cff`. Preprint/paper link: _TBD_.

## AI assistance
AI tools (Claude) are used for drafting, code scaffolding and review. All claims, results and citations are verified by the author. Details are logged in `docs/AI_USAGE.md`.
