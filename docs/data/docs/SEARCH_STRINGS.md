# Search strings (protocol v1)

Period: 2015–2026. Language: English. Document types: article, conference paper, review (book chapters optional). Record the search date and the number of records in `SEARCH_LOG.md` straight away.

## Scopus (Advanced search)
```
TITLE-ABS-KEY (
  ( masonry OR brick* OR "stone wall*" OR "stone masonry" OR "heritage building*" OR "historic* building*" OR "historic* masonry" )
  AND ( crack* OR damage* OR defect* )
  AND ( "deep learning" OR "convolutional neural network*" OR CNN OR "neural network*" OR segmentation OR transformer* OR YOLO OR "U-Net" OR "computer vision" )
)
AND PUBYEAR > 2014 AND PUBYEAR < 2027
AND LANGUAGE ( english )
AND ( LIMIT-TO ( DOCTYPE , "ar" ) OR LIMIT-TO ( DOCTYPE , "cp" ) OR LIMIT-TO ( DOCTYPE , "re" ) )
```
Export: select all, then Export, CSV, with all fields including abstract and references. Scopus caps one export at 2,000 records; split by year if needed.

## Web of Science Core Collection (Advanced search)
```
TS=( ( masonry OR brick* OR "stone wall*" OR "stone masonry" OR "heritage building*" OR "historic* building*" OR "historic* masonry" )
 AND ( crack* OR damage* OR defect* )
 AND ( "deep learning" OR "convolutional neural network*" OR CNN OR "neural network*" OR segmentation OR transformer* OR YOLO OR "U-Net" OR "computer vision" ) )
```
Then refine: publication years 2015–2026, language English, document types Article, Proceedings Paper, Review Article. Export: Full record, RIS format.

## Notes
- The strings are deliberately broad. "brick*" and "damage*" will bring noise; the screening step removes it.
- Pilot-run the string first and check that the known core papers (Dais 2021, Loverdos 2022, Hallee 2021) appear. If one is missing, adjust the string and record the change.
- Optional extras for grey literature: arXiv (search "masonry crack"), and Google Scholar (first 100 results).
