#!/bin/bash
#SBATCH --job-name=mcmcsampler
#SBATCH -e logs/mcmcsamplerGENOA.e%j
#SBATCH -o logs/mcmcsamplerGENOA.o%j
#SBATCH --account=c1601279
#SBATCH --constraint=GENOA
#SBATCH --nodes=1
#SBATCH --exclusive
#SBATCH --time=01:30:00

module purge
module load cpe/24.07
module load craype-x86-genoa
module load PrgEnv-cray
module load cray-mpich
module load cray-hdf5-parallel
module load cray-netcdf-hdf5parallel

. ./param.bash

cd $wdir

date

# Update sesamlist with MCMC parameters
cp sesamlist sesamlist_mcmc
echo "MCMC_ADAP_TYPE=0"                         >> sesamlist_mcmc
echo "MCMC_SCALE_MULTIPLICITY-1=${scal_mult_1}" >> sesamlist_mcmc
echo "MCMC_SCALE_MULTIPLICITY-2=${scal_mult_2}" >> sesamlist_mcmc
echo "MCMC_CONTROL_PRINT=1000"                  >> sesamlist_mcmc
echo "MCMC_CONVERGENCE_CHECK=1000"              >> sesamlist_mcmc

odir="RED_@_${expt}SMPENS${upd_size}.cpak.bas"
odirobs="RED_@_${expt}SMPENS${upd_size}.cobs.bas"
odir1="RED_1_${expt}SMPENS${upd_size}.cpak.bas"
odirobs1="RED_1_${expt}SMPENS${upd_size}.cobs.bas"
odir2="RED_2_ENS${upd_size}.cpak.bas"
odir2_real="RED_2_ENS${upd_size}-${loc_dir_tag}.cpak.bas"

rm -fr ${odir1} ; mkdir ${odir1}
rm -fr ${odirobs1} ; mkdir ${odirobs1}
rm -fr ${odir2}
ln -sf ${odir2_real} ${odir2}
cp $sdir/param.bash $odir1
echo "${odirobs},${odirobs1},$sdir,RED_@_ENS${ens_size}.cpak.bas,$niter,${ens_size},${odirobs}"
srun  \
    $sesam -mode mcmc -inxbas RED_@_ENS${ens_size}.cpak.bas -outxbas ${odir} -iterate $niter \
          -inobs redobs#.cobs -configobs redobs#.cobs -oestd redobs_oestd#.cobs \
          -inobas RED_@_ENS${ens_size}.cobs.bas -outobas ${odirobs} \
          -config sesamlist_mcmc
date
