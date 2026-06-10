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
module load /home/jyu/modulefiles/cp2k/7.1/intel-2018-avx512

which mpirun
ulimit -a 

# openmp setting
export OMP_NUM_THREADS=1

posfile=pos.pdb
Natom=193
rm -f corr
for step in `seq 0 100 40000`; do
    rm -r -f $step
    mkdir $step
    cp corr.inp corr.py E* $step
    line=$(grep -n "Step $step," $posfile | head -1 | cut -d ":" -f 1)
    line2=`expr $line + $Natom + 1`
    head -$line2 $posfile | tail -$Natom | awk '{print $3 "  " $4 "  " $5 "  " $6}' > $step/coord
    cd $step
    mpirun cp2k.psmp -i corr.inp > CORR.out
    wait
    corr=$(python corr.py)
    cp -r E* ../
    cd ..
    echo "$step  $corr" >> corr
done
