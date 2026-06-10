#!/bin/bash

maxnum=4
submitfile=0.sh

runname=$(basename $(pwd))
cp ../template/equil/extract_ave.sh equil/
cd equil
lamb=$(grep "VALUES" trans_buck.inp | awk '{print $NF}')
sh extract_ave.sh TRANS.out
aveLBohr=$(grep "AVE. CELL" TRANS.out | tail -1 | awk '{print $NF}')
aveL=$(echo "print(0.529177249 * $aveLBohr)" | python)
echo "${aveL} angstrom"

cd ../prod1
cp ../../template/prod1/* .
sed -i "s/sed_box/${aveL}/g" trans_buck_prod.inp
sed -i "s/sed_lambda/${lamb}/g" trans_buck_prod.inp
mv ${submitfile} ${runname}.sh
id=$(qsub ${runname}.sh)
echo $id
cd ..

for num in `seq 2 ${maxnum}`; do
    [[ ! -d prod${num} ]] && mkdir prod${num} 
    cp ../template/prod2/${submitfile} prod${num}/
    cd prod${num}
    mv ${submitfile} ${runname}.sh
    id=$(qsub -W depend=afterok:$id ${runname}.sh)
    echo $id
    cd ..
done
