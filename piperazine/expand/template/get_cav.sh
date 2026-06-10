for i in 1 2 3 4; do
cd prod$i
python get_cav.py mix.ener
cd ..
done
cat prod*/cav > cav
python ~/apps/ErrorEstimate.py cav error
python ~/apps/get_err.py error

