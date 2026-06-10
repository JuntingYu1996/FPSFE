file=$1
section=$2
outfile=$4
order=$3
rm -f $outfile
begin=$(grep -n "&${section}" ${file} | head -${order} | tail -1 | cut -d ":" -f 1)
begin=`expr ${begin} + 1`
end=$(grep -n "&END ${section}" ${file} | head -${order} | tail -1 | cut -d ":" -f 1)
end=`expr ${end} - 1`
sed -n "$begin,$end p" $file > $outfile
