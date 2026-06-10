#!/bin/bash

#SBATCH --nodes=3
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

current=$(basename $(pwd))
num=${current:4}
prenum=`expr $num - 1`
pre=../prod${prenum}

date
cp $pre/E* $pre/TRANS.restart $pre/*.py .
mpirun -ordered-output cp2k.psmp -i TRANS.restart > TRANS.out
date
