#!/bin/bash

rm -f corr
for step in `seq 0 100 40000`;do
    cp corr.py $step
    cd $step
    corr=$(python corr.py)
    cd ..
    echo "$step  $corr" >> corr
done
