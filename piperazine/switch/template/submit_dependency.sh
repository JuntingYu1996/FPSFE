id=$1
batch_file=$2
for i in 1 2 3 4 5; do
cd prod$i
mv trans.sh $batch_file
id=$(qsub -W depend=afterok:$id $batch_file)
cd ..
done

