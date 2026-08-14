#!/bin/bash

samples=(
  SRR6303059 SRR6303060 SRR6303061 SRR6303062 SRR6303063
  SRR6303064 SRR6303065 SRR6303066 SRR6303067 SRR6303068
)

MAX_JOBS=3
THREADS=1
OUTPUT_DIR="/mnt/e/mini_project/taxonomic_files"
TMP_DIR="/mnt/e/mini_project/tmp_metaphlan_mapping"

mkdir -p $OUTPUT_DIR
mkdir -p $TMP_DIR

for sample in "${samples[@]}"
do
  metaphlan /mnt/e/mini_project/trimmed_fastq/${sample}_1.trimmed.fastq,/mnt/e/mini_project/trimmed_fastq/${sample}_2.trimmed.fastq \
    --input_type fastq \
    --mapout ${TMP_DIR}/${sample}_bowtie2.bz2 \
    --nproc $THREADS \
    -o ${OUTPUT_DIR}/${sample}_metaphlan.txt &

  if [[ $(jobs -r -p | wc -l) -ge $MAX_JOBS ]]; then
    wait -n
  fi
done

wait

echo "MetaPhlAn profiling finished for all samples. Results saved in $OUTPUT_DIR"
