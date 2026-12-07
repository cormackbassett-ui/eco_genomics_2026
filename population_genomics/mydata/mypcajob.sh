#!/bin/bash
#SBATCH --job-name=PCA
#SBATCH --partition=general
#SBATCH --nodes=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=32G
#SBATCH --time=8:00:00
#SBATCH --output=./logs/%x.%j.out
#SBATCH --error=./logs/%x.%j.err
#SBATCH --mail-type=END
#SBATCH --mail-user=ckbasset@uvm.edu


#Where data is
cd /gpfs1/home/c/k/ckbasset/projects/eco_genomics_2026/population_genomics/mydata

#Output data 
OUTDIR=/gpfs1/home/c/k/ckbasset/projects/eco_genomics_2026/population_genomics/myresults

echo $OUTDIR

# CallVCF
VCF=Lottia_gigantea_pl_flt3.renamed.vcf.gz

echp $VCF

# Load plink
module load plink

# LD thin first
plink --vcf $VCF --double-id --allow-extra-chr \
    --set-missing-var-ids @:# \
    --indep-pairwise 50 10 0.2 \
    --out $OUTDIR/Lg_LD_o.2_alldata

# Now let's run the PCA!
plink --vcf $VCF --double-id --allow-extra-chr --set-missing-var-ids @:# \
    --extract Lg_LD_0.2.prune.in \
    --make-bed --pca --out $OUTDIR/Lg_LD_0.2_alldata

#SBATCH --partition=general
#SBATCH --nodes=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=32G
#SBATCH --time=8:00:00
#SBATCH --output=./logs/%x.%j.out
#SBATCH --error=./logs/%x.%j.err
#SBATCH --mail-type=END
#SBATCH --mail-user=ckbasset@uvm.edu


#Where data is
cd /gpfs1/home/c/k/ckbasset/projects/eco_genomics_2026/population_genomics/mydata

#Output data 
OUTDIR=/gpfs1/home/c/k/ckbasset/projects/eco_genomics_2026/population_genomics/myresults

echo $OUTDIR

# CallVCF
VCF=Lottia_gigantea_pl_flt3.renamed.vcf.gz
    
echp $VCF
    
# Load plink
module load plink

# LD thin first
plink --vcf $VCF --double-id --allow-extra-chr \
    --set-missing-var-ids @:# \
    --indep-pairwise 50 10 0.2 \
    --out $OUTDIR/Lg_LD_o.2_alldata

# Now let's run the PCA!
plink --vcf $VCF --double-id --allow-extra-chr --set-missing-var-ids @:# \
    --extract Lg_LD_0.2.prune.in \
    --make-bed --pca --out $OUTDIR/Lg_LD_0.2_alldata


#!/bin/bash
#SBATCH --job-name=PCA
#SBATCH --nodes=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=32G
#SBATCH --time=8:00:00
#SBATCH --output=./logs/%x.%j.out
#SBATCH --error=./logs/%x.%j.err
#SBATCH --mail-type=END
#SBATCH --mail-user=ckbasset@uvm.edu


#Where data is
cd /gpfs1/home/c/k/ckbasset/projects/eco_genomics_2026/population_genomics/mydata

#Output data 
OUTDIR=/gpfs1/home/c/k/ckbasset/projects/eco_genomics_2026/population_genomics/myresults

echo $OUTDIR

# CallVCF
VCF=Lottia_gigantea_pl_flt3.renamed.vcf.gz
    
echp $VCF
    
# Load plink
module load plink

# LD thin first
plink --vcf $VCF --double-id --allow-extra-chr \
    --set-missing-var-ids @:# \
    --indep-pairwise 50 10 0.2 \
    --out $OUTDIR/Lg_LD_o.2_alldata

# Now let's run the PCA!
plink --vcf $VCF --double-id --allow-extra-chr --set-missing-var-ids @:# \
    --extract Lg_LD_0.2.prune.in \
    --make-bed --pca --out $OUTDIR/Lg_LD_0.2_alldata

echo "My script is done!"echo "My script is done!"
