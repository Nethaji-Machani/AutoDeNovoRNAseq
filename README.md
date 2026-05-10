# Automated De Novo RNA-seq Pipeline

## Project Overview
This project demonstrates an automated de novo RNA-seq analysis workflow from raw FASTQ reads to transcriptome assembly, quantification, exploratory differential expression analysis, and functional annotation.

## Workflow
Raw FASTQ files  
→ FastQC quality control  
→ fastp trimming  
→ Trinity de novo transcriptome assembly  
→ Assembly statistics  
→ Salmon transcript quantification  
→ Exploratory expression comparison  
→ BLASTX functional annotation  

## Dataset
Two paired-end RNA-seq samples from the same study were used:

- S1: Untreated sample
- S2: Dexamethasone-treated sample

## Tools Used
- FastQC
- fastp
- Trinity
- Salmon
- R
- DESeq2 / tximport
- BLASTX
- Swiss-Prot database

## Key Results
- Total Trinity genes: 48,080
- Total Trinity transcripts: 60,771
- GC content: 48.54%
- Contig N50: 2444 bp
- Salmon mapping rate:
  - S1: ~91.48%
  - S2: ~90.28%
- Exploratory expression comparison:
  - Upregulated in Dex: 1,864 transcripts
  - Downregulated in Dex: 7,904 transcripts

## Annotation
Top upregulated transcripts were annotated using BLASTX against the Swiss-Prot database. Example annotated genes include:

- TSC22D3
- SPARCL1
- C7
- FKBP5
- SERPINA3
- SPATS2L

## Important Note
Because only one sample per condition was used, statistically validated differential expression testing was not performed. Instead, an exploratory fold-change-based transcript comparison was performed. The DESeq2 workflow script is included and can be applied properly when biological replicates are available.

## Folder Contents
- `scripts/`: R scripts used for exploratory DEG analysis
- `workflow/`: command history used to run the pipeline
- `results/trinity_out/`: Trinity assembled transcriptome
- `results/salmon_quant/`: Salmon quantification for S1
- `results/salmon_quant_S2/`: Salmon quantification for S2
- `results/deg/`: exploratory DEG outputs and plots
- `results/annotation/`: BLASTX annotation results

## Author
Prepared as a skill-test project demonstrating practical knowledge of automated de novo RNA-seq analysis.
