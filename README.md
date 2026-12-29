# Variant Calling Pipeline (BWA + SAMtools + BCFtools)

A clean, reproducible genomics **Variant Calling** workflow using **BWA-MEM**, **SAMtools**, and **BCFtools** to detect and filter **SNPs** and **Indels** from simulated diploid DNA reads across a 2,000 bp `TP53` reference region.

## Pipeline Overview
1. **Indexing:** `bwa index` and `samtools faidx` on `ref/tp53_ref.fa`
2. **Alignment:** `bwa mem` maps `reads/patient_1.fastq` (300 reads x 100 bp) to the reference
3. **Processing:** `samtools sort` and `samtools index` produce a sorted, indexed BAM file
4. **Variant Calling:** `bcftools mpileup` piped into `bcftools call -mv` generates `variants/patient_1.vcf`
5. **Filtering:** `bcftools filter -s LowQual -e 'QUAL < 150'` tags low-confidence calls in `variants/patient_1_filtered.vcf`

## Verified Results (`variants/patient_1_filtered.vcf`)

| CHROM | POS | REF | ALT | Type | Genotype (GT) | Allele Depth (AD) | QUAL | FILTER |
| :--- | ---: | :--- | :--- | :--- | :--- | :--- | ---: | :--- |
| TP53_region | 400 | A | G | SNP | 1/1 (Homozygous) | 0,17 | 182.416 | PASS |
| TP53_region | 950 | A | G | SNP | 0/1 (Heterozygous) | 9,10 | 129.393 | LowQual |
| TP53_region | 1399 | CAG | C | Deletion (2 bp) | 1/1 (Homozygous) | 2,20 | 183.384 | PASS |

## Note on Left-Alignment
The 2 bp deletion planted at coordinates `1400-1401` is represented in VCF format at `POS 1399` (`CAG -> C`), including the preceding anchor base `C` according to standard VCF normalization.

## Repository Structure
- `scripts/run_variant_calling.sh`: Complete end-to-end Bash pipeline
- `ref/tp53_ref.fa`: 2,000 bp reference FASTA sequence
- `variants/patient_1.vcf`: Raw variant calls (SNPs and Indels)
- `variants/patient_1_filtered.vcf`: Filtered VCF (`PASS` vs `LowQual`)

## How to Run
- Activate Conda environment: `conda activate bioinfo`
- Run pipeline: `bash scripts/run_variant_calling.sh`

## Author
**Mohamed Hossam** - Biotechnology & Bioinformatics
