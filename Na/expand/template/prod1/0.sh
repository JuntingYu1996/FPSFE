#!/bin/bash

#SBATCH --nodes=2
#SBATCH --ntasks-per-node=28
#SBATCH -t 24:00:00
#SBATCH -p CLUSTER

# Set --exclusive to guarantee this is the only job running on a machine
#SBATCH --exclusive

#scontrol show config
echo "SLURM_JOB_NODELIST:" $SLURM_JOB_NODELIST

# load the parallel environment
module purge
module load /home/jyu/modulefiles/cp2k/8.0/modified

which mpirun
ulimit -s unlimited

# openmp setting
export OMP_NUM_THREADS=1

date
mpirun -ordered-output cp2k.psmp -i grow_buck_prod.inp > GROW.out
date
