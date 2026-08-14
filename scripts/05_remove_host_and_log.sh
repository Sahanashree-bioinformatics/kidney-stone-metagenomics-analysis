#!/bin/bash

# Directories
OUTPUT_DIR="/mnt/e/mini_project/mapped_bams"   # where your BAM files are
CLEAN_DIR="/mnt/e/mini_project/cleaned_reads"
LOG_DIR="/mnt/e/mini_project/logs"
SUMMARY_FILE="${LOG_DIR}/alignment_summary.csv"

mkdir -p $CLEAN_DIR
mkdir -p $LOG_DIR

# Prepare CSV header
echo "Sample,Total_Reads,Mapped_Reads,Unmapped_Reads,Percent_Mapped,Percent_Unmapped" > $SUMMARY_FILE

# List of samples
samples=(
  "SRR6303059" "SRR6303060" "SRR6303061" "SRR6303062" "SRR6303063"
  "SRR6303064" "SRR6303065" "SRR6303066" "SRR6303067" "SRR6303068"
)

for sample in "${samples[@]}"
do
  BAM="${OUTPUT_DIR}/${sample}.bam"
  UNMAPPED_BAM="${OUTPUT_DIR}/${sample}_unmapped.bam"
  CLEAN_R1="${CLEAN_DIR}/${sample}_cleaned_1.fastq"
  CLEAN_R2="${CLEAN_DIR}/${sample}_cleaned_2.fastq"
  LOG="${LOG_DIR}/${sample}_alignment.log"

  echo "Processing $sample ..."

  # 1. Extract unmapped reads (host removal)
  samtools view -b -f 12 -F 256 $BAM > $UNMAPPED_BAM

  # 2. Convert unmapped reads to paired FASTQ
  samtools fastq -1 $CLEAN_R1 -2 $CLEAN_R2 $UNMAPPED_BAM

  # 3. Generate alignment stats
  TOTAL=$(samtools view -c $BAM)
  MAPPED=$(samtools view -c -F 4 $BAM)
  UNMAPPED=$(samtools view -c -f 12 -F 256 $BAM)

  PERC_MAPPED=$(awk -v m=$MAPPED -v t=$TOTAL 'BEGIN {printf "%.2f", (m/t)*100}')
  PERC_UNMAPPED=$(awk -v u=$UNMAPPED -v t=$TOTAL 'BEGIN {printf "%.2f", (u/t)*100}')

  # Write per-sample log
  {
    echo "=== Samtools flagstat report for $sample ==="
    samtools flagstat $BAM
    echo -e "\nTotal reads: $TOTAL"
    echo "Mapped reads: $MAPPED ($PERC_MAPPED %)"
    echo "Unmapped reads kept for analysis: $UNMAPPED ($PERC_UNMAPPED %)"
  } > $LOG

  # Append to CSV
  echo "$sample,$TOTAL,$MAPPED,$UNMAPPED,$PERC_MAPPED,$PERC_UNMAPPED" >> $SUMMARY_FILE

  echo "$sample host removal completed. Log saved to $LOG"
done

echo "All samples processed."
echo "Cleaned reads are in $CLEAN_DIR"
echo "Logs are in $LOG_DIR"
echo "Summary CSV generated: $SUMMARY_FILE"
