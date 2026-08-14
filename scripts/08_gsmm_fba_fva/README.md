# GSMM / FBA / FVA Analysis

This folder contains one reusable notebook — `gsmm_fba_fva_template.ipynb` — used to analyze
the genome-scale metabolic model (GSMM) of each candidate species identified from the
taxonomic profiling + abundance comparison step.

## How it was used

The same notebook was re-run once per species by editing only the **Config** cell at the top
(Section 1) and re-running all cells:

```python
SPECIES_NAME = "Akkermansia_muciniphila_ATCC_BAA_835"
MODEL_PATH   = "Akkermansia_muciniphila_ATCC_BAA_835.xml"
```

Outputs for each run are written to `outputs/<SPECIES_NAME>/` so results from different
species don't overwrite each other.

## Species analyzed

| Species | Model file (in `../../models/`) | Notes |
|---|---|---|
| *Akkermansia muciniphila* ATCC BAA-835 | `Akkermansia_muciniphila_ATCC_BAA_835.xml` | ⚠️ referenced in the original notebook but the .xml file itself hasn't been added to `models/` yet — add it so this run is reproducible |
| *Alistipes putredinis* DSM 17216 | `Alistipes_putredinis_DSM_17216.xml` | |
| *Bacteroides cellulosilyticus* DSM 14838 | `Bacteroides_cellulosilyticus_DSM_14838.xml` | |
| *Bacteroides faecis* MAJ27 | `Bacteroides_faecis_MAJ27.xml` | |
| *Bacteroides uniformis* ATCC 8492 | `Bacteroides_uniformis_ATCC_8492.xml` | |
| *Dialister invisus* DSM 15470 | `Dialister_invisus_DSM_15470.xml` | |

*(Fill in the "source" — e.g. VMH/AGORA, BiGG — and reasoning for why each species was selected as a candidate, e.g. differentially abundant between kidney stone vs. healthy groups.)*

## Pipeline steps in the notebook

1. Load the SBML/XML GSMM with COBRApy
2. Build reference exchange-reaction tables (all exchanges, carbon sources, non-carbon media)
3. Define a growth medium: base media (LB=-1) + amino acids (LB=-1) + glucose as sole carbon source (LB=-10)
4. Run FBA to confirm the model grows on this medium
5. Single-nutrient screen: test each exchange reaction alone as a carbon/nutrient source
6. Identify exchange reactions for target metabolites (SCFAs — acetate, propionate, butyrate — plus formate, succinate, isobutyrate)
7. Run FBA + FVA on those target reactions to determine flux direction and range (uptake vs. secretion potential)
8. Generate summary table and plots (FBA flux bar chart, FVA range chart, direction summary table)

## Requirements

```
cobra
pandas
openpyxl
matplotlib
```
Install with: `pip install cobra pandas openpyxl matplotlib`

## Note on oxalate

Since this project centers on kidney stone disease, if a species' model contains an oxalate
degradation/transport reaction, add oxalate search patterns to the `target_patterns` dictionary
in Section 8 of the notebook so oxalate flux is captured alongside the SCFAs.
