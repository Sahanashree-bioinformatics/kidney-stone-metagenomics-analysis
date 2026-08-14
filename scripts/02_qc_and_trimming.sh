#!/bin/bash
# Quality control (pre-trim) -> Sickle trimming -> Quality control (post-trim)

BASE="/mnt/e/mini_project"

# ---- 1. Pre-trim FastQC ----
mkdir -p ${BASE}/fastqc_results
fastqc ${BASE}/fastq_files/*/*.fastq -o ${BASE}/fastqc_results

# Aggregate with MultiQC (run inside the fastqc_results folder)
cd ${BASE}/fastqc_results
multiqc .
cd -

# ---- 2. Quality trimming with Sickle ----
mkdir -p ${BASE}/trimmed_fastq

for sample in ${BASE}/fastq_files/*; do
  name=$(basename $sample)
  echo "Trimming $name ..."

  sickle pe \
    -f $sample/${name}_1.fastq \
    -r $sample/${name}_2.fastq \
    -t sanger \
    -o ${BASE}/trimmed_fastq/${name}_1.trimmed.fastq \
    -p ${BASE}/trimmed_fastq/${name}_2.trimmed.fastq \
    -s ${BASE}/trimmed_fastq/${name}_singletons.fastq \
    -q 20 \
    -l 50
done
# Source: https://github.com/najoshi/sickle

# ---- 3. Post-trim FastQC ----
mkdir -p ${BASE}/fastqc_results2
fastqc ${BASE}/trimmed_fastq/* -o ${BASE}/fastqc_results2

multiqc ${BASE}/fastqc_results2 -o ${BASE}/multiqc_report
