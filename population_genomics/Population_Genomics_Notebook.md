# Population Genomics Notebook

**Course:** Ecological Genomics 2026

**Name:** Cormac Bassett

------------------------------------------------------------------------

## 10.13.2026 - Learning about working with VCF Files in the VACC

- Learning about population genomics basics and VCF files in VACC!

**Working Directory:**

`/gpfs1/home/c/k/ckbasset/Projects/eco_genomics_2026/population_genomics`

**Input Files:**

`none`

**Output Files:**

`/gpfs1/home/c/k/ckbasset/Projects/eco_genomics_2026/population_genomics/Population_Genomics_Notebook.md`

**Programs and dependencies:**

- `R version 4.5.1/tidyverse`

- `R-Studio`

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

Excited to learn about how the VCF files can be used to make sense of population data!

**Next Steps:**

# 

# Transcriptomics Notebook

**Course:** Ecological Genomics 2026

**Name:** Cormac Bassett

------------------------------------------------------------------------

## 10.15.2026 - Learning more about the VCF and starting batch jobs

- Love learning about VCF and how batch jobs work!

**Working Directory:**

`/gpfs1/home/c/k/ckbasset/Projects/eco_genomics_2026/population_genomics`

**Input Files:**

`none`

**Output Files:**

`/gpfs1/home/c/k/ckbasset/Projects/eco_genomics_2026/population_genomics/Population_Genomics_Notebook.md`

**Programs and dependencies:**

- `R version 4.5.1/tidyverse`

- `R-Studio`

**Scripts**

```         
This is the general format for how an sbatch job is submitted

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

| Col1 | Col2 |   |
|----|----|----|
| #!/bin/bash | Tells the system which language the script is in |  |
| #SBATCH –job-name+vcf_stats | Name of the job |  |
| #SBATCH –partition=general | Which group of nodes to use - will always use regular |  |
| #Sbatch –nodes=1 | How many nodes to use |  |
| #SBATCH –cpus-per-task=1 | How many cpus to use |  |
| #SBATCH –mem=40g | How much memory the job should need |  |
| #SBATCH –time=30:00:00 | TIme limit |  |
| #SBATCH –output=./logs/%x.%j.out | WHere anything the job would print to terminal is saved |  |
| #SBATCH –error=./logs/%x.%j.err | Where error msgs get saved |  |
| #SBATCH –mail-type=ALL | Emails you when the job starts and ends |  |
| #SBATCH –mail-user=NETID\@uvm.edu | The email address to send these to (replace with your own!) |  |

**Image:**

**Notes/Observations:** - Using the SRA function in the NIH is really useful for finding target compared genomes for animals - can save a lot of money!

**Next Steps:**

# 

# Population Genomics Notebook

**Course:** Ecological Genomics 2026

**Name:** Cormac Bassett

------------------------------------------------------------------------

## 10.20.2026 - Learning about what linkage disequilibrium is and how to prune

**Working Directory:**

`/gpfs1/home/c/k/ckbasset/Projects/eco_genomics_2026/population_genomics`

**Input Files:**

`none`

**Output Files:**

`/gpfs1/home/c/k/ckbasset/Projects/eco_genomics_2026/population_genomics/Population_Genomics_Notebook.md`

**Programs and dependencies:**

- `R version 4.5.1/tidyverse`

- `R-Studio`

**Scripts**

```         
# Run this before each use! This is really useful for letting the shell pull from a specific data area and just use DATA_DIR instead of having to do the whole song and dance of writing it out
# DATA_DIR=/gpfs1/home/c/k/ckbasset/projects/eco_genomics_2026/population_genomics/mydata
```

**Code:**

```         
# BELOW IS ALL SHELL CODE
#echo $DATA_DIR - this is used to set the data directory as my data so we can 
# get into it from everywhere
# this sets the VCF that we're working in! VCF=Lottia_gigantea_flt3_sub0.01.vcf.gz
module load plink
plink --version   # note the version in your notebook

plink --vcf $VCF --double-id --allow-extra-chr \
    --set-missing-var-ids @:# \
    --indep-pairwise 50 10 0.2 \
    --out Lg_LD_0.2
#Above code filters with plink, use plink --help to find all code associated

plink --vcf $VCF --double-id --allow-extra-chr --set-missing-var-ids @:# \
    --extract Lg_LD_0.2.prune.in \
    --make-bed --pca --out Lg_LD_0.2
#Above code runs a PCA on the SNPs kept after plink filtering

module load admixture

INPUT="Lg_LD_0.2.bed"
K_MIN=1
K_MAX=10
THREADS=1   # we can increase this when running as a batch job

# start with an empty results file (>> below adds to the end of a file,
# so without this, re-running the loop would add duplicate rows)
rm -f cv_errors.tsv

for K in $(seq ${K_MIN} ${K_MAX}); do
    admixture --cv -j${THREADS} "${INPUT}" ${K} | tee "admixture_K${K}.out"
    CV=$(grep "CV error" "admixture_K${K}.out" | awk '{print $NF}')
    echo -e "${K}\t${CV}" >> cv_errors.tsv
done
# Above chunk runs admixture instead, change the K= to however many ancestral populations you want to assume
```

**Table:**

| PCA | Summarizes genome-wide genotype variation into a few axes and plots each individual on them | Col3 |
|----|----|----|
| Admixture | Estimates the proportion of each individual's genome from ancestral populations |  |
|  |  |  |
|  |  |  |
|  |  |  |

**Image:**

**Notes/Observations:** - Type of plink: plink/1.9b7.7

**Next Steps:**

# 

# Population Genomics Notebook

**Course:** Ecological Genomics 2026

**Name:** Cormac Bassett

------------------------------------------------------------------------

## 10.22.2026 - Nucleotide diversity

- 

**Working Directory:**

`/gpfs1/home/c/k/ckbasset/Projects/eco_genomics_2026/population_genomics`

**Input Files:**

`none`

**Output Files:**

`/gpfs1/home/c/k/ckbasset/Projects/eco_genomics_2026/population_genomics/Population_Genomics_Notebook.md`

**Programs and dependencies:**

- `R version 4.5.1/tidyverse`

- `R-Studio`

- 

  ```         
  1) vcftools/0.1.16
  ```

  **Code:**

```         
# check which columns hold the sample ID and the site
head sample_metadata.csv

# skip the header line (tail -n +2), keep columns 1 and 2 (cut),
# and swap the comma between them for a tab (tr)
tail -n +2 sample_metadata.csv | cut -d ',' -f 1,2 | tr ',' '\t' > popmap.txt
head popmap.txt ##check it looks correct
mkdir -p pops ##makes subfolder in mydata (where you should be, if unsure use pwd)

# take each site name once (cut column 2, then sort -u), and for each one
# write the IDs of its individuals (column 1) to pops/SITE.txt
cut -f 2 popmap.txt | sort -u | while read -r POP; do
    awk -v pop="$POP" -F '\t' '$2 == pop {print $1}' popmap.txt > pops/${POP}.txt
done
# how many individuals are there per site?
wc -l pops/*.txt

# above code creates a population map out f the metadata and writes a file per site with the IDs of each individual

top_scaffold <- pi %>%
  count(CHROM, sort = TRUE) %>%
  slice(1) %>%
  pull(CHROM)

scan_plot <- pi %>%
  filter(CHROM == top_scaffold) %>%
  ggplot(aes(BIN_START / 1e6, PI, colour = Site)) +
  geom_line(alpha=0.3) +
  scale_colour_viridis_d(end = 0.9) +
  labs(x = paste(top_scaffold, "position (Mb)"), y = "Nucleotide diversity",
       colour = "Site") +
  theme_bw()

ggsave(paste0(OUTDIR, "/pi/pi_along_scaffold.png"), plot = scan_plot, width = 12, height = 6)
# Checks to see how pi varies along a scaffold


dir.create(paste0(OUTDIR, "/het"))

het_files <- list.files("het", pattern = "het$", full.names = TRUE)

het_all <- read_tsv(het_files, id = "file", show_col_types = FALSE) %>%
  rename(ID = INDV, O_HOM = `O(HOM)`, E_HOM = `E(HOM)`) %>%
  mutate(
    Pop = tools::file_path_sans_ext(basename(file)),  # e.g. het/SiteA.het -> SiteA
    Ho  = (N_SITES - O_HOM) / N_SITES
  ) %>%
  select(-file) %>%
  left_join(meta, by = "ID") %>%
  mutate(Site = fct_reorder(Site, -Latitude))


##lets make one of my favuorite types of plots (raincloud)

library(ggdist)
#install.packages("ggdist")


ho_plot <- ggplot(het_all, aes(Site, Ho, fill = Site)) +
  geom_jitter(width = 0.05, alpha = 0.6, shape = 21, stroke =1.5) +
  geom_violin(alpha = 0.6) +
  geom_boxplot(width = 0.15, fill = "white", outlier.shape = NA, alpha =0.5) +
  scale_fill_viridis_d(end = 0.9) +
  labs(x = "", y = "Observed heterozygosity") +
  theme_classic() +
  theme(axis.text.x = element_text(angle=45, hjust =1))+
  theme(legend.position = "none")


ggsave(paste0(OUTDIR, "/het/Ho_by_site.png"), plot = ho_plot, width = 4, height = 12)


ho_plot <- ggplot(het_all, aes(x = Site, y = Ho, fill = Site)) +
  geom_jitter(width = 0.05, height = 0, shape = 21, stroke = 0.8, alpha = 0.6, size = 1.4) +
  geom_boxplot(width = 0.12, fill = "white", outlier.shape = NA, alpha = 0.5,
               position = position_nudge(x = 0.25)) +
  ggdist::stat_halfeye(
    adjust = 0.5, width = 0.6, justification = -0.5,
    .width = 0, point_colour = NA, alpha = 0.7
  ) +
  scale_fill_viridis_d(end = 0.9) +
  coord_flip() +
  labs(x = "", y = "Observed heterozygosity") +
  theme_classic() +
  theme(legend.position = "none")

ggsave(paste0(OUTDIR, "/het/Ho_by_site.png"), plot = ho_plot, width = 5, height = 8)


F_plot <- ggplot(het_all, aes(x = Site, y = F, fill = Site)) +
  geom_jitter(width = 0.05, height = 0, shape = 21, stroke = 0.8, alpha = 0.6, size = 1.4) +
  geom_boxplot(width = 0.12, fill = "white", outlier.shape = NA, alpha = 0.5,
               position = position_nudge(x = 0.25)) +
  ggdist::stat_halfeye(
    adjust = 0.5, width = 0.6, justification = -0.5,
    .width = 0, point_colour = NA, alpha = 0.7
  ) +
  scale_fill_viridis_d(end = 0.9) +
  coord_flip() +
  labs(x = "", y = "F Coefficient") +
  theme_classic() +
  theme(legend.position = "none")

ggsave(paste0(OUTDIR, "/het/F_by_site.png"), plot = F_plot, width = 5, height = 8)

# Sees how observed heterozygosity and F vary across different populations
```

**Table:**

| Measure | What it tells us | Col3 |
|----------------------|-------------------------|-------------------------|
| Nucleotide diverstiy | The average number of differences per base between two copies of the genome |  |
| Tajima's D | Whether a population has a excess of rare variants or an excess of common variants |  |
| Heterozygosity | How heterozygous each individual is and if that was expected |  |
| **Tajima's D** | **The population has...** | **Possible causes** |
| around 0 | The allele frequencies we expect | Neutral evolution at a constant population size |
| Negative | Excess of rare events | Population epansion, a recent selective sweep, or purifying selection |
| Positive | Excess of intermediate frequency events | Population decline or balancing |
| **F** | **Possible causes** |  |
| Positive | Inbreeding or genotype errors |  |
| Negative | Mating between diverging pops or mapping errors |  |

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

- `R version 4.5.1/tidyverse`

- `R-Studio`

- 

  ```         
  1) vcftools/0.1.16
  ```

  **Code:**

```         
###lets use the example two populations again.
##remember you assigned VCF and POP1/2 earlier, check above if needed
vcftools --gzvcf ${VCF} \
  --weir-fst-pop pops/${POP1}.txt \
  --weir-fst-pop pops/${POP2}.txt \
  --fst-window-size 10000 \
  --fst-window-step 10000 \
  --out fst/${POP1}_vs_${POP2}_FST_10kb \
  2> fst/${POP1}_vs_${POP2}_FST_10kb.log
  
#This code above scans the genome in windows and the table below breaks down what each FST chunk means

head fst/${POP1}_vs_${POP2}_FST_10kb.windowed.weir.fst
facet_wrap(~Site) 
# This code is really useful for splitting a bunch of combined variables in one graph into their own different little windows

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

- Baypass is really cool because it can tackle three or more populations at the same time! It uses Bayesian analyses to run the genome and create a matrix (called omega) to understand balanced and positive selection outliers.
- Baypass takes a LONG time so make sure to watch it!

**Working Directory:**

`/gpfs1/home/c/k/ckbasset/Projects/eco_genomics_2026/population_genomics`

**Input Files:**

`none`

**Output Files:**

`/gpfs1/home/c/k/ckbasset/Projects/eco_genomics_2026/population_genomics/Population_Genomics_Notebook.md`

**Programs and dependencies:**

- `R version 4.5.1/tidyverse`

- `R-Studio`

**Scripts**

```         

#!/bin/bash
#SBATCH -J BayPassrun
#SBATCH --cpus-per-task=1
#SBATCH -N 1 # on one node
#SBATCH -t 30:00:00 
#SBATCH --mem 60G 
#SBATCH -p general
#SBATCH --mail-type=END
#SBATCH --mail-user=daniel.sadler@uvm.edu
#SBATCH -e errors_%A_%a.txt
#SBATCH -o output_%A_%a.txt

BAYPASS=/users/d/s/dsadler1/programmes/baypass_public-master/sources/./g_baypass 

$BAYPASS \
  -gfile baypass/Lottia.baypass.geno \
  -efile baypass/Lottia.baypass.env \
  -outprefix baypass/Lottia_bp \
  -nthreads ${SLURM_CPUS_PER_TASK} \
  -seed 1234

#to run: sbatch run_baypass.sh
#to check: squeue -u $USER

#Above chunk actually runs BayPass for a given set of files generated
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

- If interested in pulling out multiple SNPs and check them, change the slicemax from n = 1 to n = 10 in the data!

**Notes/Observations:**

**Next Steps:**

# 

# Population Genomics Notebook

**Course:** Ecological Genomics 2026

**Name:** Cormac Bassett

------------------------------------------------------------------------

## 10.29.2026 - GO and maybe WGCNA analysis

- Understanding how GO functional enrichment analysis works and understand WGCNA analysis

**Working Directory:**

`/gpfs1/home/c/k/ckbasset/Projects/eco_genomics_2026/population_genomics`

**Input Files:**

`none`

**Output Files:**

`/gpfs1/home/c/k/ckbasset/Projects/eco_genomics_2026/population_genomics/Population_Genomics_Notebook.md`

**Programs and dependencies:**

- `R version 4.5.1/tidyverse`

- `R-Studio`

**Scripts**

```         
res_OWAvsAM.df <- as.data.frame(res_OWAvsAM)
res_OWAvsAM.df$fullID <- rownames(res_OWAvsAM.df)

parts <- strsplit(res_OWAvsAM.df$fullID, "::")

res_OWAvsAM.df$shortID <- sapply(
  parts,
  function(x) paste(x[1:2], collapse="::")
)

write.csv(
  res_OWAvsAM.df,
  "myresults/F0_OWAvsAM_results.csv",
  row.names = FALSE
)

# First step is to create the saved results files with the abbreiviated trinity ID's


library(topGO)

mappingFile <- "mydata/trinotate_annotation_GOblastx_forTopGO.txt"

geneID2GO <- readMappings(
  file = mappingFile
)

cat("Genes in GO mapping:",
    length(geneID2GO),
    "\n")
    
# Now we prep them to run the GO analyses

allGO <- table(unlist(geneID2GO))

keepTerms <- names(allGO)[
  allGO >= 5 &
  allGO <= 500
]

geneID2GO.filtered <- lapply(
  geneID2GO,
  function(x) intersect(x, keepTerms)
)

geneID2GO.filtered <- geneID2GO.filtered[
  lengths(geneID2GO.filtered) > 0
]
# We just filtered GO terms by size to actually sort out what is useful to figure out their biological functions

run_topGO_contrast <- function(
    infile,
    outfile,
    ontology = "BP",
    padj.cutoff = 0.05){

  deseq <- read.csv(
    infile,
    stringsAsFactors = FALSE
  )

  deseq <- subset(
    deseq,
    !is.na(padj)
  )

  geneList <- factor(
    as.integer(deseq$padj < padj.cutoff)
  )

  names(geneList) <- deseq$shortID

  cat("\nGenes tested:",
      length(geneList))

  cat("\nSignificant genes:",
      sum(geneList == 1),
      "\n")

  GOdata <- new(
    "topGOdata",
    ontology = ontology,
    allGenes = geneList,
    geneSelectionFun = function(x) x == 1,
    annot = annFUN.gene2GO,
    gene2GO = geneID2GO.filtered
  )

  resultWeight <- runTest(
    GOdata,
    algorithm = "weight01",
    statistic = "fisher"
  )

  GOresults <- GenTable(
    GOdata,
    weightFisher = resultWeight,
    orderBy = "weightFisher",
    topNodes = 100
  )

  write.csv(
    GOresults,
    outfile,
    row.names = FALSE
  )

  return(GOresults)
}

# Defining the topGO functions to then run it later - this is ueful so we dont have to write the whole thingy over and over

GO_OA <- run_topGO_contrast(
  "myresults/F0_OAvsAM_results.csv",
  "myresults/GO_F0_OAvsAM_BP.csv"
)

GO_OW <- run_topGO_contrast(
  "myresults/F0_OWvsAM_results.csv",
  "myresults/GO_F0_OWvsAM_BP.csv"
)

GO_OWA <- run_topGO_contrast(
  "myresults/F0_OWAvsAM_results.csv",
  "myresults/GO_F0_OWAvsAM_BP.csv"
)

# Actually running the topGO for the three different contrasts

# Read TopGO results
go <- read.csv(
  "myresults/GO_F0_OWAvsAM_BP.csv",
  stringsAsFactors = FALSE
)

# Convert p-values to numeric
go$weightFisher <- gsub("^<\\s*", "", go$weightFisher)

go$weightFisher <- as.numeric(go$weightFisher)

# Convert counts to numeric
go$Significant <- as.numeric(go$Significant)

# Create -log10(p)
go$minusLogP <- -log10(go$weightFisher)

# Keep top 10 GO terms
go_top10 <- go %>%
  arrange(weightFisher) %>%
  slice(1:10)

# Order terms for plotting
go_top10$Term <- factor(
  go_top10$Term,
  levels = rev(go_top10$Term)
)

# Bubble plot
ggplot(
  go_top10,
  aes(
    x = minusLogP,
    y = Term
  )
) +
  geom_point(
    aes(
      size = Significant,
      color = minusLogP
    )
  ) +
  scale_color_viridis_c() +
  theme_bw(base_size = 14) +
  labs(
    title = "Top GO Terms: OWA vs AM",
    x = expression(-logp),
    y = "GO Term",
    color = expression(-logp),
    size = "Significant\nGenes"
  )

# Creating bubble plots for the top ten topGO functions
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
