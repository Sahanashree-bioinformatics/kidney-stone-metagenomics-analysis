#!/bin/bash
# Download raw FASTQ files from NCBI SRA
# BioProject: PRJNA418941
# Samples: SRR6303059–SRR6303068 (5 kidney stone, 5 healthy)
#
# Source: https://hcc.unl.edu/docs/applications/app_specific/bioinformatics_tools/data_manipulation_tools/sratoolkit/

# sra_id.txt should contain one SRR accession per line, e.g.:
# SRR6303059
# SRR6303060
# ...

prefetch --option-file sra_id.txt

for sra_file in */*.sra; do
  fastq-dump --split-files "$sra_file"
done
