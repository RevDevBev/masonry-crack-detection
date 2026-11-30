# Deep Learning-Based Crack Detection in Masonry Structures

Systematic literature review plus a reproducible benchmark of CNN-based crack classification and segmentation (e.g. MobileNet, U-Net encoder-decoders) on public masonry datasets.

**Status:** scaffolding · **Author:** Hamzah Al-Zu'bi · **Licence:** MIT (code), data licences as stated in `data/`

## Research questions
1. Which architectures and datasets dominate masonry crack detection, and how are they evaluated?
2. How do false-negative rates (e.g. the ~10% reported by Dais et al., 2021) vary across methods and surfaces?
3. What is the cross-dataset generalisation gap, and which evaluation protocol should the field adopt?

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
