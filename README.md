## Juvenile hormone links dietary sugar to oogenesis in bumble bees ##

This repository contains the bioinformatics pipelines associated with _Juvenile hormone links dietary sugar to oogenesis in bumble bees_. Raw reads are available on NCBI Sequence Read Archive under BioProject accession PRJNA1558248.

### Workflow ###
+ Read quality was evaluated using FastQC.
+ Reads were trimmed and filtered using Trimmomatic.
+ Reads were aligned to the _Bombus impatiens_ reference genome GCF_000188095.3 using STAR implemented through RSEM.
+ Differential expression analysis was performed using DEseq2.


### Description of files ###
+ 1_qc_alignment.sh: Script used to trim, filter, and align reads using a high performance computing cluster.
+ 2_DEseq_visualization.Rmd: R script used to perform differential gene expression analysis with DEseq2 and visualize RNAseq data.
+ design.csv: Sample metadata
