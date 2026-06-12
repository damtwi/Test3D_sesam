#!/bin/bash

. ./param.bash

cd $wdir

let member=memxt
membertag3=$(printf "%03d" $member)
membertag4=$(printf "%04d" $member)

for var in ${varlist} ; do
    ofile="xt_${var}_.nc"
    rm -rf $ofile
    cp "ENS0029_prior.nc.bas/vct_${var}_${membertag4}_splf.nc" $ofile
    ln -sf "ENS0029_prior.nc.bas/vct_${var}_${membertag4}_subsampled.nc" "vct_${var}_obs.nc"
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


