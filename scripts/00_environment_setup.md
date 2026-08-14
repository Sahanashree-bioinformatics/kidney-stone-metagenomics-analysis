# Environment Setup

## 1. Install Miniconda
```bash
wget https://repo.anaconda.com/miniconda/Miniconda3-latest-Linux-x86_64.sh
bash Miniconda3-latest-Linux-x86_64.sh
source ~/.bashrc
```
Source: https://www.anaconda.com/docs/getting-started/miniconda/install

## 2. Install mamba (faster conda solver)
```bash
conda install -n base -c conda-forge mamba
```

## 3. Create the analysis environment
```bash
mamba create -n metagenomics3 -c biobakery -c bioconda -c conda-forge \
  python=3.9 \
  bowtie2=2.5.4 \
  sra-tools \
  fastqc \
  sickle-trim \
  humann \
  metaphlan

conda activate metagenomics3
```

Or simply:
```bash
conda env create -f ../environment.yml
conda activate metagenomics3
```

## 4. Verify installed tool versions
```bash
bowtie2 --version
humann --version
metaphlan --version
fastq-dump --version
fastqc --version
sickle --version
```

## 5. Install MultiQC
```bash
pip install multiqc
multiqc --version
```

## 6. (Optional) Separate environment for MetaPhlAn 4.1
Used for a later/updated taxonomic profiling run:
```bash
conda create -n metaphlan41 python=3.10 -y
conda activate metaphlan41
conda config --add channels defaults
conda config --add channels bioconda
conda config --add channels conda-forge
conda install metaphlan=4.1 -y
metaphlan --version
```
