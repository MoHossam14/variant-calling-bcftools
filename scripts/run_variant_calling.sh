#!/usr/bin/env bash
set -euo pipefail

# Index reference FASTA for BWA and SAMtools
bwa index ref/tp53_ref.fa
samtools faidx ref/tp53_ref.fa

# Align DNA reads to reference (FASTQ -> SAM)
bwa mem ref/tp53_ref.fa reads/patient_1.fastq > aligned/patient_1.sam

# Sort and index BAM file
samtools sort -o aligned/patient_1.sorted.bam aligned/patient_1.sam
samtools index aligned/patient_1.sorted.bam

# Call variants (SNPs and Indels) into VCF
bcftools mpileup -Ou -f ref/tp53_ref.fa aligned/patient_1.sorted.bam | \
  bcftools call -mv -Ov -o variants/patient_1.vcf

# Soft-filter variants (QUAL < 150 tagged as LowQual)
bcftools filter -s LowQual -e 'QUAL < 150' variants/patient_1.vcf -o variants/patient_1_filtered.vcf
