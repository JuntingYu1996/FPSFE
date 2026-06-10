root_dir=$(pwd)
rm -f gap
for i in `seq 1 4`
do
    cd prod$i
    python get_gap.py mix.ener
    cat gap >> ${root_dir}/gap
    cd ${root_dir}
done
python ~/apps/ErrorEstimate.py gap error; python ~/apps/get_err.py error

