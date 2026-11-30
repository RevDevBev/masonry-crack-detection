# Audit of LiteratureReview_v6.docx (Stage 0)

Scope: structure, internal consistency and claims that need checking. **I have not yet opened the cited papers.** Flags come from internal arithmetic, cross-references and my recollection, so each one is a task to verify, not a verdict.

## A. Structural issues (affect whether a journal will take it)
1. Written as thesis Chapter 2 ("This chapter…", numbered 2.x). Needs Abstract, Introduction, Methods, Results, Discussion, Conclusions.
2. No review method. A journal review needs a stated search, selection and appraisal process.
3. Narrow evidence base: about 22 studies are discussed. Dais et al. (2021) is cited about 19 times, so the argument leans on one study. Recent reviews found in scoping cover roughly 85–146 papers.
4. Novelty claims need proof. For example, the Summary says Dice + BCE losses "have not yet been evaluated on masonry-specific datasets". That needs a documented search before it can stay.
5. Several recommendations (augmentation ranges, gamma 0.4–0.7, skew ±30°) read like findings but are proposals. Label them as proposals or support them.
6. The recent masonry literature (2023–2026) is thin. Example to check: the masonry RGB-thermal dataset (Crack900) mentioned in a 2024 arXiv paper.

## B. Internal consistency
1. Table 2.2, Dais et al. (2021) classification row: precision 93.4 and recall 89.8 imply F1 ≈ 91.6, but the table and text give 95.3. One of the three numbers is wrong or from a different setting. Check the source.
2. Table 2.2 mixes concrete/pavement studies with masonry studies and patch-level with pixel-level tasks. FNRs are not comparable as laid out. Split by task and material, or add columns for both.
3. Section 2.1 roadmap says architectures are in "Sections 2.3.1 & 2.3.3" and omits 2.3.2.
4. Figure 2.2 has no caption style matching the others; several figure numbers contain stray formatting ("2.**1**").
5. Sentence in 2.5: "manifesting as many false negatives as possible" does not say what is meant.
6. References listed but never cited in the text: Chaiyasarn and Khan (2019), Isensee et al. (2021), Milletari et al. (2016). Standards cited in text but not in the list: BS EN 1996-1-1, ASTM C90, BS 8000-3.

## C. Claims to verify against the sources (highest risk first)
| Priority | Where | Claim | Why flagged |
|---|---|---|---|
| High | 2.2 | UK masonry is the primary structural material in over 70% of existing residential buildings (cited to Alipour and Harris 2020) | That paper is about cross-material crack detection, not UK housing stock. Find a proper source. |
| High | 2.4 | Dorafshan et al. (2018) compared 12 configurations on Crack500, CFD, SDNET2018 (56,092 images); augmentation gave +4.7% F1 | Does not match my recollection of that paper's design. Check carefully. |
| High | 2.4 | Tabernik et al. (2020): hard-example retraining cut FNR by 8.4 points | Check the exact setting and numbers. |
| High | 2.3.3 | Shamsabadi et al. (2022): "hybrid TransUNet" with CNN encoder and ViT decoder; mIoU 75.5%; recall 79.4% vs 68.9% on unseen facades | The architecture description looks unusual for TransUNet. Check every number. |
| High | 2.3.1 | Ali et al. (2019), Automation in Construction 102, 155–165, bespoke dataset of 3,200 images, 91.4% accuracy | I could not confirm this reference exists as cited. Check the authors, year and pages. |
| Medium | 2.3.1 | Cha et al. (2017): precision about 82%, recall about 78% | Check which metrics the paper actually reports, and for which test set. |
| Medium | 2.3.1 | Hallee et al. (2021): 1,428 images, MobileNetV2 balanced accuracy 93.1%, CLAHE +2.8 points | Check numbers. |
| Medium | 2.3.3 | Katsigiannis et al. (2023): 650 images, EfficientNet-B4 F1 88.4%, +5.2 recall | Check numbers and author list. |
| Medium | 2.6 | Ozgenel and Sorguc (2018) brick vs concrete precision and recall; Alipour and Harris r = 0.83 vs 0.61 | Check numbers. |
| Medium | 2.7 | König et al. (2019): F1 76.4% to 79.6% with attention gates | Check numbers. |
| Medium | Table 2.1 | Strength ranges and joint widths attributed to BS EN 1996-1-1, ASTM C90 and BS 8000-3 | Those standards do not contain this table as such. Cite the real source. |
| Low | 2.5 | Lin et al. focal loss cited as TPAMI 2020 | Original is ICCV 2017. Either is acceptable; be consistent. |
| Low | Table 2.3 / 2.5 | All Dais et al. loss-function numbers | Verify against the paper's tables. |

Arithmetic that does check out: FNR = 100 − recall in Tables 2.2 and 2.3; the 17% joint-area figure; the 6.1-point precision gain (66.6 to 72.7); the 14.0-point recall drop without pretraining.

## D. Verdict
Strong core and clear writing, and the FNR focus is a good safety-oriented angle. Before submission it needs (1) a real search method and a wider evidence base, (2) a cleaned comparison framework, and (3) full verification of every number and reference.
