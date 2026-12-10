#!/bin/bash
#SBATCH --job-name=abalonebatchjob.sh
#SBATCH --partition=general
#SBATCH --nodes=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=40G
#SBATCH --time=30:00:00
#SBATCH --output=./logs/%x.%j.out
#SBATCH --error=./logs/%x.%j.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=ckbasset@uvm.edu

module load bcftools
module load treemix

cd /gpfs1/home/c/k/ckbasset/projects/eco_genomics_2026/Final_Project

python3 vcf2treemix.py /gpfs1/cl/biol3990/PopulationGenomics/Seascape/Haliotis_rufescens_filt3.contigremoved3.vcf.gz /gpfs1/cl/biol3990/PopulationGenomics/Seascape/samplesHal.txt | gzip > treemix_input_abalone.gz
