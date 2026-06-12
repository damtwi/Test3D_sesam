#!/bin/bash
#SBATCH --job-name=lroa
#SBATCH -e lroa.e%j
#SBATCH -o lroa.o%j
#SBATCH --ntasks=100
#SBATCH --ntasks-per-node=20
#SBATCH --time=10:00:00            # Temps d’exécution maximum demande (HH:MM:SS)
#SBATCH -A egi@cpu
#SBATCH --hint=nomultithread

module purge
module load intel-all/19.0.4
module load hdf5/1.8.21-mpi
module load netcdf/4.7.2-mpi
module load netcdf-fortran/4.5.2-mpi
module load netcdf-cxx4/4.3.1-mpi

. ./param.bash

cd $wdir

ensdir="ENS${ens_size}.cpak.bas"
updir="UPFullObsENS${ens_size}.cpak.bas"

rm -fr ${updir} ; mkdir ${updir}
cp loc_domain.cfg ${updir}/.
srun $sesam -mode lroa -inxbas ${ensdir} -outxbas ${updir} \
                 -invarref zero.cpak -outvar xa.cpak \
                 -inobs PseudoObs_${scenario}/obs#.cobs \
                 -configobs PseudoObs_${scenario}/obs#.cobs \
                 -oestd PseudoObs_${scenario}/obs_oestd#.cobs \
                 -inpartvar loc_domain.cpak -inzon loc_domain.czon \
                 -disable 'TTTFT' -fixjpx 216
