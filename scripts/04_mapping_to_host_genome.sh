#!/bin/bash

INDEX="/mnt/e/mini_project/hg38_index/hg38"
THREADS=1
FASTQ_DIR="/mnt/e/mini_project/trimmed_fastq"
OUTPUT_DIR="/mnt/e/mini_project/mapped_bams"

mkdir -p $OUTPUT_DIR

samples=(
  "SRR6303059" "SRR6303060" "SRR6303061" "SRR6303062" "SRR6303063"
  "SRR6303064" "SRR6303065" "SRR6303066" "SRR6303067" "SRR6303068"
)

for sample in "${samples[@]}"
do
  R1="${FASTQ_DIR}/${sample}_1.trimmed.fastq"
  R2="${FASTQ_DIR}/${sample}_2.trimmed.fastq"
  OUT_BAM="${OUTPUT_DIR}/${sample}.bam"

  echo "Aligning $sample..."

  bowtie2 -x $INDEX -1 $R1 -2 $R2 -p $THREADS --very-sensitive | samtools view -bS - > $OUT_BAM

  echo "$sample alignment completed."
done

echo "All samples aligned sequentially."
