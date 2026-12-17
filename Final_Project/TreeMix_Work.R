# Guide that I'm working from: https://speciationgenomics.github.io/Treemix/

# Setting the modules
module load treemix 
module load bcftools

#Setting my directory
MY_DIR=$(/gpfs1/home/c/k/ckbasset/projects/eco_genomics_2026/Final_Project)


# Making the input treemix for urchins
python3 vcf2treemix.py /gpfs1/cl/biol3990/PopulationGenomics/Seascape/Urchin_all_filtered.vcf.gz /gpfs1/cl/biol3990/PopulationGenomics/Seascape/samplelistSP.txt | gzip > treemix_input.gz
zcat treemix_input.gz | head -3    # sanity check


# Doing it for the abalones
# python3 vcf2treemix.py /gpfs1/cl/biol3990/PopulationGenomics/Seascape/Haliotis_rufescens_filt3.contigremoved3.vcf.gz /gpfs1/cl/biol3990/PopulationGenomics/Seascape/samplesHal.txt | gzip > treemix_input_abalone.gz
zcat treemix_input_abalone.gz | head -3  



# Took a lot of time so now I'm running something called the abalonebatchjob.sh
# This is the main command in it plus the general sbatch stuff and setting the directory
python3 vcf2treemix.py /gpfs1/cl/biol3990/PopulationGenomics/Seascape/Haliotis_rufescens_filt3.contigremoved3.vcf.gz /gpfs1/cl/biol3990/PopulationGenomics/Seascape/samplesHal.txt | gzip > treemix_input_abalone.gz




# Trying to cut off the HOP individuals to make this all work
grep -c "HOP" /gpfs1/cl/biol3990/PopulationGenomics/Seascape/samplesHal.txt
setwd("/gpfs1/home/c/k/ckbasset/projects/eco_genomics_2026/Final_Project/abalone_stuff/")
source("/users/c/k/ckbasset/.conda/pkgs/treemix-1.13-h63c0f18_10/bin/plotting_funcs.R")
graphics.off()

pops <- scan("pop_order.txt", what = "", quiet = TRUE)
writeLines(pops[pops != "HOP"], "pop_order_noHOP.txt")


# Running treemix across migration edges without a root (source pop) - run this 
# for each of the species
for m in {0..5}; do
treemix -i treemix_input_urchin.gz \
-m $m \
-o out_m${m} \
-k 500 \
-bootstrap
done

for m in {0..5}; do
treemix -i treemix_input_noHOP.gz \
-m $m \
-o out_m${m} \
-k 500 \
-bootstrap
done

for m in {0..5}; do
treemix -i treemix_input_limpet.gz \
-m $m \
-o out_m${m} \
-k 500 \
-bootstrap
done





# Path to the plotting_funcs
/users/c/k/ckbasset/.conda/pkgs/treemix-1.13-h63c0f18_10/bin/plotting_funcs.R

# Making the graphs now

setwd("/gpfs1/home/c/k/ckbasset/projects/eco_genomics_2026/Final_Project/urchin")
source("/users/c/k/ckbasset/.conda/pkgs/treemix-1.13-h63c0f18_10/bin/plotting_funcs.R")
graphics.off()

pdf("treemix_results_urchin.pdf", width = 10, height = 10)
for (m in 0:5) {
  prefix <- paste0("urchin_m", m)
  plot_tree(prefix, cex = 0.9, mbar = m > 0)
  title(main = paste("Purple sea urchin Maximum Likeliness Tree, migration edges (m) =", m))
  plot_resid(prefix, "pop_order_urchin.txt")
  title(main = paste("Residuals (m) =", m))
}
dev.off()


setwd("/gpfs1/home/c/k/ckbasset/projects/eco_genomics_2026/Final_Project/urchin_stuff")

pdf("treemix_results_noHOP.pdf", width = 10, height = 10)
for (m in 0:5) {
  prefix <- paste0("noHOP_m", m)
  plot_tree(prefix, cex = 0.9, mbar = m > 0)
  title(main = paste("Red Abalone Maximum Likeliness Tree (without HOP), migration edges (m) =", m))
  plot_resid(prefix, "pop_order_noHOP.txt")
  title(main = paste("Residuals (m) =", m))
}
dev.off()


setwd("/gpfs1/home/c/k/ckbasset/projects/eco_genomics_2026/Final_Project/limpet_stuff")

pdf("treemix_results_limpet.pdf", width = 10, height = 10)
for (m in 0:5) {
  prefix <- paste0("limpet_m", m)
  plot_tree(prefix, cex = 0.9, mbar = m > 0)
  title(main = paste("Owl Limpet Maximum Likelihood Tree, migration edges (m) =", m))
  plot_resid(prefix, "pop_order_limpet.txt")
  title(main = paste("Residuals (m) =", m))
}
dev.off()

# Used Sonnet 5.5 here to help zoom in the figures

pdf("treemix_zoomed_urchin.pdf", width = 12, height = 9)
for (m in 0:5) {
  prefix <- paste0("out_m", m)
  
  plot_tree(prefix, cex = 1.2, lwd = 2,
            xmin = 0,           # keep at 0 so branches aren't cut off
            plus = 0.00003,     # space to the right of the tree
            disp = 0.000003,    # gap between tip and label
            mbar = m > 0)       # no migration legend when m = 0
  title(main = paste("Purple Sea Urchin Maximum Likelihood Tree, (m) =", m))
  
  plot_resid(prefix, "pop_order.txt")
  title(main = paste("Residuals (m) =", m))
}
dev.off()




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

XMIN <- 0.000
RMAX <- 0.005

pdf("treemix_zoomed_limpet.pdf", width = 12, height = 9)
for (m in 0:5) {
  prefix <- paste0("out_m", m)
  
  plot_tree(prefix, xmin = XMIN, cex = 1.2, lwd = 2)
  title(main = paste("Migration edges (m) =", m))
  
  plot_resid(prefix, "pop_order_limpet.txt", min = -RMAX, max = RMAX, usemax = FALSE)
  title(main = paste("Residuals (m) =", m))
}
dev.off()


setwd("/gpfs1/home/c/k/ckbasset/projects/eco_genomics_2026/Final_Project/abalone_noHOP")
source("/users/c/k/ckbasset/.conda/pkgs/treemix-1.13-h63c0f18_10/bin/plotting_funcs.R")
graphics.off()

PLUS <- 0.002    # axis padding past the longest branch (smaller = more zoom)
DISP <- 0.0003   # gap between branch tips and labels
XMIN <- 0        # raise slightly (e.g. 0.001) to also trim the left side

# migration weight color bar, drawn in the right margin
add_mig_bar <- function(prefix) {
  e  <- read.table(gzfile(paste0(prefix, ".edges.gz")), as.is = TRUE,
                   comment.char = "", quote = "")
  mw <- max(e[e[, 5] == "MIG", 4])
  u  <- par("usr"); w <- u[2] - u[1]; h <- u[4] - u[3]
  x0 <- u[2] + 0.03 * w;  x1 <- u[2] + 0.06 * w
  y0 <- u[3] + 0.60 * h;  y1 <- u[3] + 0.90 * h
  n  <- 100
  ys <- seq(y0, y1, length.out = n + 1)
  par(xpd = TRUE)
  rect(x0, ys[-(n + 1)], x1, ys[-1], col = rev(heat.colors(n)), border = NA)
  text(x1, y0, "0", pos = 4, cex = 0.8)
  text(x1, y1, round(mw, 2), pos = 4, cex = 0.8)
  text(x0, y1 + 0.04 * h, "Migration weight", adj = 0, cex = 0.8)
  par(xpd = FALSE)
}

pdf("treemix_results_noHOP_zoomed.pdf", width = 11, height = 11)
for (m in 0:5) {
  prefix <- paste0("noHOP_m", m)
  
  par(mar = c(5, 4, 4, 8))
  plot_tree(prefix, cex = 0.9, plus = PLUS, disp = DISP, xmin = XMIN, mbar = FALSE)
  if (m > 0) add_mig_bar(prefix)
  title(main = paste("Red Abalone Maximum Likelihood Tree (Without HOP), migration edges (m) =", m))
  
  par(mar = c(5.1, 4.1, 4.1, 2.1))
  plot_resid(prefix, "pop_order_noHOP.txt")
  title(main = paste("Residuals (m) =", m))
}
dev.off()