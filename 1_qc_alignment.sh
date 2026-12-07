#!/bin/bash

#SBATCH --job-name=rnaseq
#SBATCH --partition=standard
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=8
#SBATCH --mem=60gb
#SBATCH --time=08:00:00
#SBATCH --array=1-20%5
#SBATCH --output=rnaseq_%A_%a.out
#SBATCH --error=rnaseq_%A_%a.err

#load modules
module load fastqc/0.12.1
module load jdk

#set working directory
cd /storage/home/rnaseq

#set exit on error, unset variable
set -euo pipefail

#sample ID (obtained from design file)
SAMPLE=$(sed -n "${SLURM_ARRAY_TASK_ID}p" scratch/design.txt | tr -d '\r\n')

#read ID
READS=scratch/reads/${SAMPLE}_R1_001.fastq

#trimmed read fastq files
TRIMMED_READS=scratch/trimmed/${SAMPLE}_trimmed.fastq

#genome directory
GENOME_DIR=scratch/genome

#genome fasta file
GENOME=${GENOME_DIR}/genome

#directory for qc reports
QC=scratch/qc

#directory for alignments
RSEM_OUTPUT_DIR=scratch/rsem_output

#sam files
RSEM_OUTPUT=${RSEM_OUTPUT_DIR}/${SAMPLE}

#path to trimmomatic
TRIMMOMATIC_PATH=scratch/software/Trimmomatic-0.39/trimmomatic-0.39.jar

#path to adapters for trimming
ADAPTERS=scratch/software/Trimmomatic-0.39/adapters/TruSeq3-SE.fa

#path to RSEM
RSEM_PATH=scratch/software/RSEM-1.3.3/bin

#path to STAR
STAR_PATH=scratch/software/STAR-2.7.9a/bin/Linux_x86_64

#--------------------------------------------------------------------------------------------------

#qc
fastqc ${READS} -o ${QC}

#trim reads
java -jar ${TRIMMOMATIC_PATH} SE -phred33 ${READS} ${TRIMMED_READS} ILLUMINACLIP:${ADAPTERS}:2:30:10 LEADING:3 TRAILING:3 SLIDINGWINDOW:4:20 MINLEN:36

#qc on trimmed reads
fastqc ${TRIMMED_READS} -o ${QC}

#align with rsem
${RSEM_PATH}/rsem-calculate-expression --strandedness reverse --star --star-path ${STAR_PATH} --num-threads ${SLURM_CPUS_PER_TASK} ${TRIMMED_READS} ${GENOME} ${RSEM_OUTPUT}
