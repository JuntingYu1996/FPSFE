outfile=$1

aveL=$(grep "AVE. CELL" $outfile | tail -1 | awk '{print $NF}')
echo "Average cell length: " $aveL
grep "^ CELL L" $outfile | awk '{print $NF}' > cell

step=$(echo "
with open('cell') as f:
    cells = [float(line.strip()) for line in f.readlines() if line != '']
diff = list(map(lambda x: abs(x-$aveL),cells))
step = diff.index(min(diff))
print(step)
" | python)

echo "Step " $step
sh ~/apps/extract_pdb.sh pos.pdb $step ../prod1/coord
sh ~/apps/extract_xyz.sh vel.xyz $step ../prod1/vel

