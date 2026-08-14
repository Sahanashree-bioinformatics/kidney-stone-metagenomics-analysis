#!/bin/bash
# Combine cleaned (host-removed) paired-end FASTQ files into a single
# file per sample, ready for MetaPhlAn input.

cd /mnt/e/mini_project/cleaned_reads

samples=(
  SRR6303059 SRR6303060 SRR6303061 SRR6303062 SRR6303063
  SRR6303064 SRR6303065 SRR6303066 SRR6303067 SRR6303068
)

for sample in "${samples[@]}"
do
  cat ${sample}_cleaned_1.fastq ${sample}_cleaned_2.fastq > ${sample}_combined.fastq
done
