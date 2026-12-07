# Population Genomics Notebook

**Course:** Ecological Genomics 2026

**Name:** Cormac Bassett

------------------------------------------------------------------------

## 10.13.2026 - Learning about working with VCF Files in the VACC

-   Learning about population genomics basics and VCF files in VACC!

**Working Directory:**

`/gpfs1/home/c/k/ckbasset/Projects/eco_genomics_2026/population_genomics`

**Input Files:**

`none`

**Output Files:**

`/gpfs1/home/c/k/ckbasset/Projects/eco_genomics_2026/population_genomics/Population_Genomics_Notebook.md`

**Programs and dependencies:**

-   `R version 4.5.1/tidyverse`

-   `R-Studio`

**Scripts**

```         
# A VCF (Variant Call Format) file stores the positions in the genome where 
# variants were found among our samples, along with every individual’s genotype
# at those positions. It has two parts:

# a header: lines starting with ## that record how the file was made and define 
# every field used in it
# a body: one line per variant
    
    
# nce the alignments are clean, we look for sites where the reads differ from the 
# reference genome, i.e. single nucleotide polymorphisms (SNPs) and small 
# insertions/deletions (indels). We used bcftools mpileup, which summarises the 
# reads covering each position and calculates genotype likelihoods, followed by 
# bcftools call, which decides which sites are variable and assigns each 
# individual a genotype. The output of this step is our VCF.
# module load gcc
# module load bcftools

# bcftools --version   # record the versions you use in your methods
# bcftools -h          # -h or --help usually gets you the manual

# bcftools head Lottia_gigantea_biallelic.vcf.gz

# Column    Contains
#CHROM  Chromosome (for us, scaffold) where the variants are found
# POS   Position of the variant on that chromosome/scaffold
# ID    Variant identifier; usually . (empty) unless you work on human genetics
# REF   Reference allele
# ALT   Alternative allele(s)
# QUAL  Phred-scaled quality of the variant call
# FILTER    PASS if the site passed all filters, otherwise the name of the filter it failed
# INFO  Site-level information, e.g. total depth and allele counts; each tag is defined in a ##INFO header line
# FORMAT    The order of the individual-level fields that follow, e.g. GT:PL:DP:AD:GQ

# Field     Value   Meaning
# GT    0/0     Genotype: 0/ = REF allele, /0 = ALT allele, so 0/0 is homozygous for the reference (A/A)
# PL    0,9,107     Phred-scaled likelihoods of the genotypes 0/0, 0/1 and 1/1; the most likely genotype is scaled to 0 and higher values are less likely
# DP    3   Number of reads covering this site in this individual
# AD    3,0     Allelic depth: 3 reads support the REF allele and 0 support the ALT allele
# GQ    127     Genotype quality: Phred-scaled confidence in the GT call
```

**Code:**

\`\`\` r

print("Hello World")

\`\`\`

**Table:**

| Col1 | Col2 | Col3 |
|------|------|------|
|      |      |      |
|      |      |      |
|      |      |      |
|      |      |      |

**Image:**

**Notes/Observations:**

**Next Steps:**

# 

# Transcriptomics Notebook

**Course:** Ecological Genomics 2026

**Name:** Cormac Bassett

------------------------------------------------------------------------

## 10.15.2026 - Learning more about the VCF and starting batch jobs

-   Love learning about VCF and how batch jobs work!

**Working Directory:**

`/gpfs1/home/c/k/ckbasset/Projects/eco_genomics_2026/population_genomics`

**Input Files:**

`none`

**Output Files:**

`/gpfs1/home/c/k/ckbasset/Projects/eco_genomics_2026/population_genomics/Population_Genomics_Notebook.md`

**Programs and dependencies:**

-   `R version 4.5.1/tidyverse`

-   `R-Studio`

**Scripts**

```         
#!/bin/bash
#SBATCH --job-name=vcf_stats
#SBATCH --partition=general
#SBATCH --nodes=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=5G 
#SBATCH --time=1:00:00
#SBATCH --output=./logs/%x.%j.out
#SBATCH --error=./logs/%x.%j.err
#SBATCH --mail-type=END
#SBATCH --mail-user=ckbasset@uvm.edu
cd ~/projects/eco_genomics_2026/population_genomics/mydata
module load gcc     
module load vcftools
vcftools --gzvcf Lottia_gigantea_pl_flt.renamed.vcf.gz --missing-indv --out missing_data
vcftools --gzvcf Lottia_gigantea_pl_flt3.renamed.vcf.gz --depth --out depth_data
```

**Code:**

\`\`\` r

print("Hello World")

\`\`\`

**Table:**

| Col1 | Col2 | Col3 |
|------|------|------|
|      |      |      |
|      |      |      |
|      |      |      |
|      |      |      |

**Image:**

**Notes/Observations:** - Using the SRA function in the NIH is really useful for finding target compared genomes for animals - can save a lot of money!

**Next Steps:**

# 

# Population Genomics Notebook

**Course:** Ecological Genomics 2026

**Name:** Cormac Bassett

------------------------------------------------------------------------

## 10.15.2026 - Learning more about the VCF and starting batch jobs

**Working Directory:**

`/gpfs1/home/c/k/ckbasset/Projects/eco_genomics_2026/population_genomics`

**Input Files:**

`none`

**Output Files:**

`/gpfs1/home/c/k/ckbasset/Projects/eco_genomics_2026/population_genomics/Population_Genomics_Notebook.md`

**Programs and dependencies:**

-   `R version 4.5.1/tidyverse`

-   `R-Studio`

**Scripts**

```         
# Run this before each use!
# DATA_DIR=/gpfs1/home/c/k/ckbasset/projects/eco_genomics_2026/population_genomics/mydata
```

**Code:**

```         
# BELOW IS ALL SHELL CODE
#echo $DATA_DIR - this is used to set the data directory as my data so we can 
# get into it from everywhere
# this sets the VCF that we're working in! VCF=Lottia_gigantea_flt3_sub0.01.vcf.gz
```

**Table:**

| Col1 | Col2 | Col3 |
|------|------|------|
|      |      |      |
|      |      |      |
|      |      |      |
|      |      |      |

**Image:**

**Notes/Observations:** - Type of plink: plink/1.9b7.7

**Next Steps:**

# 

# Population Genomics Notebook

**Course:** Ecological Genomics 2026

**Name:** Cormac Bassett

------------------------------------------------------------------------

## 10.22.2026 -

-   

**Working Directory:**

`/gpfs1/home/c/k/ckbasset/Projects/eco_genomics_2026/population_genomics`

**Input Files:**

`none`

**Output Files:**

`/gpfs1/home/c/k/ckbasset/Projects/eco_genomics_2026/population_genomics/Population_Genomics_Notebook.md`

**Programs and dependencies:**

-   `R version 4.5.1/tidyverse`

-   `R-Studio`

-   

    ```         
    1) vcftools/0.1.16
    ```

    **Code:**

```         

print("Hello World")
```

**Table:**

| Col1 | Col2 | Col3 |
|------|------|------|
|      |      |      |
|      |      |      |
|      |      |      |
|      |      |      |

**Image:** ![](~/projects/eco_genomics_2026/population_genomics/myresults/pi/pi_by_site.png) ![](~/projects/eco_genomics_2026/population_genomics/myresults/pi/pi_vs_latitude.png)

**Notes/Observations:**

**Next Steps:**

# 

**Course:** Ecological Genomics 2026

**Name:** Cormac Bassett

------------------------------------------------------------------------

## 10.27.2026 - Tail end of genetic diversity and checking signatures of selection

-   

**Working Directory:**

`/gpfs1/home/c/k/ckbasset/Projects/eco_genomics_2026/population_genomics`

**Input Files:**

`none`

**Output Files:**

`/gpfs1/home/c/k/ckbasset/Projects/eco_genomics_2026/population_genomics/Population_Genomics_Notebook.md`

**Programs and dependencies:**

-   `R version 4.5.1/tidyverse`

-   `R-Studio`

-   

    ```         
    1) vcftools/0.1.16
    ```

    **Code:**

```         

facet_wrap(~Site) 
# This code is really useful for splitting a bunch of combined variables in one graph into 
# a bunch of separated graphs for easy overall trend analysis and comparison
```

**Table:**

| Column | Contains | Col3 |
|------------------------|------------------------|------------------------|
| CHROM | The scaffold |  |
| BIN_START | The start of the window. Remember that this starts at 0 unlike pi which starts at 1 |  |
| N_SNPs | The number of SNPs from the scaffold |  |
| Tajima's D | Tajima's D for the window (will spit out nan if it can't be calculated) |  |

Heterozygosity table:

| F | Possible causes |
|------------------------------------|------------------------------------|
| Positive (too few heterozygotes) | Inbreeding (amting between relatives), genotyping errors esp at low coverage where heterozygotes are accidentally called as homozygotes |
| Negative (too many heterozygotes) | Mating between divergent populations, mapping errors where duplicated regions pile up in one locus and look like heterozygotes |

| Column  | Contains                                                       |
|---------|----------------------------------------------------------------|
| INDV    | The sample ID                                                  |
| O(HOM)  | number of sites at which homozygosity is observed              |
| E(HOM)  | number of homo sites expected under hardy-weinberg equilibrium |
| N_SITES | number of sites with a genotype for this individual            |
| F       | Inbreeding coefficient                                         |

: Heterozygosity Functions

**Image:**

**Notes/Observations:**

**Next Steps:**

# 

# Population Genomics Notebook

**Course:** Ecological Genomics 2026

**Name:** Cormac Bassett

------------------------------------------------------------------------

## 10.29.2026 - Understanding how BayPass works

-   Baypass is really cool because it can tackle three or more populations at the same time! It uses Bayesian analyses to run the genome and create a matrix (called omega) to understand balanced and positive selection outliers.
-   Baypass takes a LONG time so make sure to watch it!

**Working Directory:**

`/gpfs1/home/c/k/ckbasset/Projects/eco_genomics_2026/population_genomics`

**Input Files:**

`none`

**Output Files:**

`/gpfs1/home/c/k/ckbasset/Projects/eco_genomics_2026/population_genomics/Population_Genomics_Notebook.md`

**Programs and dependencies:**

-   `R version 4.5.1/tidyverse`

-   `R-Studio`

**Scripts**

```         
```

**Code:**

\`\`\` r

print("Hello World")

\`\`\`

**Table:**

| Col1 | Col2 | Col3 |
|------|------|------|
|      |      |      |
|      |      |      |
|      |      |      |
|      |      |      |

**Image:**

![](myresults/baypass_omega.png)This compares the Baypass data and shows a distinct population in the bottom left, but the bulk of the population resides in the top right!

![](myresults/baypass_xtx_scan.png)

This generated Manhattan plot is really useful to observe outliers in the genome!

![](myresults/baypass_bf_scan.png)

This one adds on and compares it to the mean sea surface temperature (tao). It seems like these two are slightly correlated

![](myresults/baypass_top_lat_snp.png)

THIS comparison shows much more clearly that mean sea surface temperature and genetic differences are both dependent on the latitude. Lurking variable!

![](myresults/baypass_top_sst_snp.png)

This shows how there is no clear pattern between the SST and the freq - no clear positive or negative trend can be observed, therefore SST does not strongly influence the allele freq.

-   If interested in pulling out multiple SNPs and check them, change the slicemax from n = 1 to n = 10 in the data!

**Notes/Observations:**

**Next Steps:**

# 
