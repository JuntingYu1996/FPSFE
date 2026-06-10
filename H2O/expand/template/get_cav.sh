root_dir=$(pwd)
rm -f cav
for i in `seq 1 4`
do
    cd prod$i
    python get_cav.py mix.ener
    cat cav >> ${root_dir}/cav
    cd ${root_dir}
done
python ~/apps/ErrorEstimate.py cav error; python ~/apps/get_err.py error

