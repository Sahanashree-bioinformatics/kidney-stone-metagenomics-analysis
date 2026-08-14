# Computational Approach to Elucidate Gut Microbiome Associations in Kidney Stone Disease

Shotgun metagenomic analysis comparing gut microbiome composition between kidney stone patients and healthy controls, using publicly available sequencing data. The pipeline covers quality control, host DNA removal, taxonomic profiling, and (in progress) genome-scale metabolic modeling to characterize microbial metabolic potential relevant to stone formation.

## Background

Kidney stone disease (nephrolithiasis) is influenced by gut microbial composition, which regulates urinary lithogenic compounds such as oxalate through metabolic and short-chain fatty acid (SCFA) pathways. This project investigates microbiome differences between kidney stone formers and healthy individuals using shotgun metagenomic sequencing data, and explores the metabolic capabilities of key differentially abundant species through constraint-based modeling.

## Data

- **Source:** NCBI SRA, BioProject [PRJNA418941](https://www.ncbi.nlm.nih.gov/bioproject/PRJNA418941)
- **Samples:** 10 total — 5 kidney stone patients, 5 healthy controls (see `data/sample_list.txt`)

## Pipeline

| Step | Script | Description |
|---|---|---|
| 0 | `scripts/00_environment_setup.md` | Conda/mamba environment and tool installation |
| 1 | `scripts/01_download_data.sh` | Download raw FASTQ from SRA |
| 2 | `scripts/02_qc_and_trimming.sh` | FastQC (pre) → Sickle trimming → FastQC (post) → MultiQC |
| 3 | `scripts/03_build_host_index.sh` | Build Bowtie2 index for hg38 reference genome |
| 4 | `scripts/04_mapping_to_host_genome.sh` | Align trimmed reads to hg38 with Bowtie2 |
| 5 | `scripts/05_remove_host_and_log.sh` | Extract unmapped (non-host) reads, generate alignment stats |
| 6 | `scripts/06_combine_cleaned_reads.sh` | Combine paired cleaned reads into one file per sample |
| 7 | `scripts/07_taxonomic_profiling.sh` | Taxonomic profiling with MetaPhlAn |
| 8 | *(pending)* | Group-wise abundance comparison, candidate species selection |
| 9 | `scripts/08_gsmm_fba_fva/gsmm_fba_fva_template.ipynb` | GSMM retrieval, medium definition, FBA/FVA via COBRApy — reusable template, run once per species (6 species analyzed) |

Tools used: FastQC, MultiQC, Sickle, Bowtie2, Samtools, SRA Toolkit, MetaPhlAn (v3, later re-run with v4.1), COBRApy.

## Repository Structure

```
kidney-stone-repo/
├── README.md
├── environment.yml
├── data/
│   └── sample_list.txt
├── models/                    # GSMM .xml files (5 of 6 species currently added)
└── scripts/
    ├── 00_environment_setup.md
    ├── 01_download_data.sh
    ├── 02_qc_and_trimming.sh
    ├── 03_build_host_index.sh
    ├── 04_mapping_to_host_genome.sh
    ├── 05_remove_host_and_log.sh
    ├── 06_combine_cleaned_reads.sh
    ├── 07_taxonomic_profiling.sh
    └── 08_gsmm_fba_fva/
        ├── README.md
        └── gsmm_fba_fva_template.ipynb
```

## Repository Status

This repo is being actively populated. Steps 0–7 (QC through taxonomic profiling) and step 9 (GSMM/FBA/FVA) are documented and reproducible from the scripts/notebook above. Step 8 (abundance comparison / candidate species selection) is part of the completed project but the original script is still being recovered — see Roadmap below.

## Roadmap

- [ ] Add abundance comparison / candidate species selection script
- [ ] Add the missing 6th model file (*Akkermansia muciniphila*) to `models/`
- [ ] Fill in model source (VMH/AGORA/BiGG) and selection rationale for each species in `scripts/08_gsmm_fba_fva/README.md`
- [ ] Add results tables (MetaPhlAn abundance tables, FBA growth rates, FVA SCFA flux ranges) for all 6 species
- [ ] Add figures (species abundance plots, FVA visualizations)
- [ ] Add full written report/summary

## Reference

Full methodology and results are documented in the accompanying project report: *Computational Approach to Elucidate Gut Microbiome Associations in Kidney Stone Disease*, SASTRA Deemed University, BIN499 Project Phase-I (Nov 2025).
