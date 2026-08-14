#!/bin/bash
# Download hg38 reference genome and build a Bowtie2 index
# used for host (human) DNA removal in script 05.

wget http://hgdownload.soe.ucsc.edu/goldenPath/hg38/bigZips/hg38.fa.gz
gunzip hg38.fa.gz

nohup bowtie2-build --threads 2 hg38.fa hg38 > build.log 2>&1 &
tail -f build.log
