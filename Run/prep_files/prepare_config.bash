#!/bin/bash

module unload gcc
module load gcc/11.3.1

. ./param.bash

cd $wdir

# Get sesamlist
cp -p ${sdir}/sesamlist .
rm -rf tmpmask.nc
# Get mask
rm -f grid_*.nc 
for var in ${varlist}; do
    echo "$var"

    infile="${ensdir}_prior.nc.bas/vct_${var}_0030_splf.nc"

    # Step 1: copy original
    cp "$infile" grid_${var}_raw.nc

    # Step 2: fix time
    ncap2 -O -s "time_counter=time_counter/86400-31" \
        grid_${var}_raw.nc grid_${var}_time.nc

    # Step 3: fix NaNs
    ncap2 -O -s "where(${var}!=${var}) ${var}=1.e20f" \
        grid_${var}_time.nc grid_${var}_fixed.nc

    # Step 4: final file (NO symlink loop)
    mv grid_${var}_fixed.nc grid_${var}.nc

    # Optional cleanup
    rm -f grid_${var}_raw.nc grid_${var}_time.nc grid_${var}_fixed.nc

done


let member=memxt
membertag3=$(printf "%03d" $member)
membertag4=$(printf "%04d" $member)

for var in ${varlist} ; do
    ofile="xt_${var}_.nc"
    rm -rf $ofile
    cp "ENS0029_prior.nc.bas/vct_${var}_${membertag4}_splf.nc" $ofile

done
src_prior="ENS0029_prior.nc.bas"
work_dir="ENS0029.nc.bas"


rm -rf "${work_dir}/"*
for i in $(seq -w 1 29); do
    for var in ${varlist} ; do
	membertagi=$(printf "%04d" $((10#$i)))
	src="${wdir}/${src_prior}/vct_${var}_${membertagi}_splf.nc"
	dst="${work_dir}/vct_${var}_${membertagi}.nc"
	# création du lien symbolique
	
	ln -s "$src" "$dst"
    done
    
done

if [[ $membertag4 != "0030" ]] ; then 
    for var in ${varlist}; do
	src="${wdir}/${src_prior}/vct_${var}_0030_splf.nc"
	dst="${work_dir}/vct_${var}_${membertag4}.nc"
	rm $dst
	ln -s "$src" "$dst"
   done
fi
