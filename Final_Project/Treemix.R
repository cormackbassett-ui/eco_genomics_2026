# Guide that I'm working from: https://speciationgenomics.github.io/Treemix/

# Setting the modules
module load treemix 
module load bcftools

#Setting my directory
MY_DIR=$(/gpfs1/home/c/k/ckbasset/projects/eco_genomics_2026/Final_Project)

# First sbatch attempt: The sbatch file is titled "Urchin_Treemix_Conversion"

# CHANGE SNPS AND POPMAP NAMES TO BE COMPLETE PATH TO FILE (for urchins)
python3 vcf2treemix.py /gpfs1/cl/biol3990/PopulationGenomics/Seascape/Urchin_all_filtered.vcf.gz /gpfs1/cl/biol3990/PopulationGenomics/Seascape/samplelistSP.txt | gzip > treemix_input.gz
zcat treemix_input.gz | head -3    # sanity check

# Doing it for the abalones
# python3 vcf2treemix.py /gpfs1/cl/biol3990/PopulationGenomics/Seascape/Haliotis_rufescens_filt3.contigremoved3.vcf.gz /gpfs1/cl/biol3990/PopulationGenomics/Seascape/samplesHal.txt | gzip > treemix_input_abalone.gz
zcat treemix_input_abalone.gz | head -3  

# Making treemix input.gz for the abalones but i'm using a new python script
python3 vcf2treemix2.py /gpfs1/cl/biol3990/PopulationGenomics/Seascape/Haliotis_rufescens_filt3.contigremoved3.vcf.gz /gpfs1/cl/biol3990/PopulationGenomics/Seascape/samplesHal.txt | gzip > treemix_input_abalone.gz
zcat treemix_input_abalone.gz | head -3  

# treemix input.gz
python3 vcf2treemix.py /gpfs1/cl/biol3990/PopulationGenomics/Seascape/Urchin_all_filtered.vcf.gz /gpfs1/cl/biol3990/PopulationGenomics/Seascape/samplelistSP.txt | gzip > treemix_input.gz
zcat treemix_input.gz | head -3 

# trying it again
python3 vcf2treemix.py snps.vcf.gz popmap.txt | gzip > treemix_input.gz
zcat treemix_input.gz | head -3    # sanity check


# Took a lot of time so now I'm running something called the abalonebatchjob.sh
#
python3 vcf2treemix.py /gpfs1/cl/biol3990/PopulationGenomics/Seascape/Haliotis_rufescens_filt3.contigremoved3.vcf.gz /gpfs1/cl/biol3990/PopulationGenomics/Seascape/samplesHal.txt | gzip > treemix_input_abalone.gz

# Running treemix across migration edges
for m in {0..5}; do
treemix -i treemix_input_abalone.gz \
-m $m \
-o out_m${m} \
-root YourOutgroup \
-k 500 \
-bootstrap
done

# Trying without a root
for m in {0..5}; do
treemix -i treemix_input_abalone.gz \
-m $m \
-o out_m${m} \
-k 500 \
-bootstrap
done

# Path to the plotting_funcs
/users/c/k/ckbasset/.conda/pkgs/treemix-1.13-h63c0f18_10/bin/plotting_funcs.R

# Now making scripts
# Replace the path below with the exact path your terminal printed
source("/users/c/k/ckbasset/.conda/pkgs/treemix-1.13-h63c0f18_10/bin/plotting_funcs.R")

pdf("treemix_results_abalone.pdf", width = 10, height = 6)
for (m in 0:5) {
  prefix <- paste0("out_m", m)
  par(mfrow = c(1, 2))
  plot_tree(prefix)
  title(main = paste("Migration Edges (m) =", m))
  plot_resid(prefix, "pop_order.txt")
  title(main = paste("Residuals (m) =", m))
}
dev.off()

# Running the make results thing but in the bash
printf "FOG\nCAP\nKIB\nBOD\nTER\nLOM\nSAN\n" > pop_order.txt

cat << 'EOF' > make_plots.R
source("/users/c/k/ckbasset/.conda/pkgs/treemix-1.13-h63c0f18_10/bin/plotting_funcs.R")

pdf("treemix_results.pdf", width = 10, height = 6)
for (m in 0:5) {
  prefix <- paste0("out_m", m)
  par(mfrow = c(1, 2))
  plot_tree(prefix)
  title(main = paste("Migration Edges (m) =", m))
  plot_resid(prefix, "pop_order.txt")
  title(main = paste("Residuals (m) =", m))
}
dev.off()
EOF

Rscript make_plots.R

setwd("/gpfs1/home/c/k/ckbasset/projects/eco_genomics_2026/Final_Project")
source("/users/c/k/ckbasset/.conda/pkgs/treemix-1.13-h63c0f18_10/bin/plotting_funcs.R")

exists("plot_tree")   # should print TRUE
# Zooming in the created figures
XMIN <- 0.00      # raise this to zoom into the branch tips
RMAX <- 0.001  # lower this for stronger residual colors
module load treemix
pdf("treemix_results.pdf", width = 12, height = 9)
for (m in 0:5) {
  prefix <- paste0("out_m", m)
  
  plot_tree(prefix, xmin = XMIN, cex = 1.2, lwd = 2)
  title(main = paste("Migration edges (m) =", m))
  
  plot_resid(prefix, "pop_order.txt", min = -RMAX, max = RMAX, usemax = FALSE)
  title(main = paste("Residuals (m) =", m))
}
dev.off()

graphics.off()   # closes any half-finished PDFs

XMIN <- 0.0001
RMAX <- 0.001

pdf("treemix_zoomed_abalone.pdf", width = 12, height = 9)
for (m in 0:5) {
  prefix <- paste0("out_m", m)
  
  plot_tree(prefix, xmin = XMIN, cex = 1.2, lwd = 2)
  title(main = paste("Migration edges (m) =", m))
  
  plot_resid(prefix, "pop_order.txt", min = -RMAX, max = RMAX, usemax = FALSE)
  title(main = paste("Residuals (m) =", m))
}
dev.off()

dev.off()   # if it says it can't shut down the null device, the PDF is already closed
file.size("treemix_zoomed_abalone.pdf")

# Trying to cut off the HOP individuals to make this all work
grep -c "HOP" /gpfs1/cl/biol3990/PopulationGenomics/Seascape/samplesHal.txt
setwd("/gpfs1/home/c/k/ckbasset/projects/eco_genomics_2026/Final_Project/abalone_stuff/")
source("/users/c/k/ckbasset/.conda/pkgs/treemix-1.13-h63c0f18_10/bin/plotting_funcs.R")
graphics.off()

pops <- scan("pop_order.txt", what = "", quiet = TRUE)
writeLines(pops[pops != "HOP"], "pop_order_noHOP.txt")

pdf("treemix_results_noHOP.pdf", width = 10, height = 10)
for (m in 0:5) {
  prefix <- paste0("noHOP_m", m)
  plot_tree(prefix, cex = 0.9, mbar = m > 0)
  title(main = paste("Without HOP, migration edges (m) =", m))
  plot_resid(prefix, "pop_order_noHOP.txt")
  title(main = paste("Residuals (m) =", m))
}
dev.off()

setwd("~/projects/eco_genomics_2026/Final_Project/limpet_stuff")
source("/users/c/k/ckbasset/.conda/pkgs/treemix-1.13-h63c0f18_10/bin/plotting_funcs.R")
graphics.off()

# population names from the TreeMix input
pops <- strsplit(trimws(readLines("treemix_input_limpet.gz", n = 1)), "\\s+")[[1]]
writeLines(pops, "pop_order_limpet.txt")

# run TreeMix
for (m in 0:5) {
  message("Running m = ", m)
  cmd <- paste0("module load treemix && treemix -i treemix_input_limpet.gz -m ", m,
                " -k 500 -o limpet_m", m)
  if (system2("bash", c("-lc", shQuote(cmd))) != 0) stop("TreeMix failed at m = ", m)
}

# make the figures
pdf("treemix_results_limpet.pdf", width = 10, height = 10)
for (m in 0:5) {
  prefix <- paste0("limpet_m", m)
  plot_tree(prefix, cex = 0.9, mbar = m > 0)
  title(main = paste("Limpet, migration edges (m) =", m))
  plot_resid(prefix, "pop_order_limpet.txt")
  title(main = paste("Residuals (m) =", m))
}
dev.off()
