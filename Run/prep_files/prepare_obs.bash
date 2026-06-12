#!/bin/bash


. ./param.bash

cd $wdir


obsname="Obs_${scenario}/obs"
obssat="Obs_sat/obs"
obsname="Obs_argo"
if [ ! -d ${obsname} ] ; then
  mkdir ${obsname}
fi

# # Prepare customized sesamlist (with observation extraction bounds)
cp sesamlist sesamlist_obs
# rm -rf "${obsname}"/*.cobs      	
# rm -rf "${obssat}/"*.cobs      	

# for sat in $obs_satlist ; do

#     case "$sat" in
# 	h2ag) sat_tag="_h2ag" ;;
# 	tgli) sat_tag="_tgli" ;;
# 	sgli) sat_tag="_sgli" ;;
# 	tctd) sat_tag="_tctd" ;;
# 	sctd) sat_tag="_sctd" ;;
# 	*)    sat_tag="_${sat}_" ;;
#     esac
	
#     dbsfile="Obs_dbs/obs${sat_tag}.ncdbs"
#     # Generate observation file
#     rm -f ${obssat}${sat_tag}.cobs
#     $sesam -mode obsv -indbs ${dbsfile} -outobs ${obssat}#.cobs -affectobs $sat_tag -config sesamlist_obs    
# done

# $sesam -mode obsv -indbs argo_2018_golfe_lion.adbs -outobs ${obsname}/obs#.cobs -affectobs _sarg -config sesamlist_obs
# $sesam -mode obsv -indbs argo_2018_golfe_lion.adbs -outobs ${obsname}/obs#.cobs -affectobs _arg_ -config sesamlist_obs
# # $sesam -mode obsv -indbs MGE_z80-300_24j.adbs -outobs ${obsname}/obs#.cobs -affectobs _ctd_ -config sesamlist_obs
# $sesam  -mode obsv -inobs ${obsname}/obs#.cobs -configobs ${obsname}/obs#.cobs -outdta ${obsname}/obs.cdta
# rm Obs_ctd24j/*
rm Obs_ctd15j/*
rm Obs_ctd8j/*
# $sesam -mode obsv -indbs MGE_24j.adbs -outobs "Obs_ctd24j/"obs#.cobs -affectobs _sctd -config sesamlist_obs
# $sesam -mode obsv -indbs MGE_24j.adbs -outobs "Obs_ctd24j/"obs#.cobs -affectobs _ctd_ -config sesamlist_obs

$sesam -mode obsv -indbs MGE_8j.adbs -outobs "Obs_ctd8j/"obs#.cobs -affectobs _sctd -config sesamlist_obs
$sesam -mode obsv -indbs MGE_8j.adbs -outobs "Obs_ctd8j/"obs#.cobs -affectobs _ctd_ -config sesamlist_obs

$sesam -mode obsv -indbs MGE_15j.adbs -outobs "Obs_ctd15j/"obs#.cobs -affectobs _sctd -config sesamlist_obs
$sesam -mode obsv -indbs MGE_15j.adbs -outobs "Obs_ctd15j/"obs#.cobs -affectobs _ctd_ -config sesamlist_obs
# $sesam  -mode obsv -inobs Obs_gridobs/obs#.cobs -configobs Obs_gridobs/obs#.cobs -outdta Obs_gridobs/obs.cdta

#SBATCH --job-name=prepareobs
#SBATCH -e prepareobs.e%j
#SBATCH -o prepareobs.o%j
#SBATCH --nodes=2
#SBATCH --ntasks-per-node=1
#SBATCH --time=00:45:15            # Temps d’exécution maximum demande (HH:MM:SS)
#SBATCH --exclusive
#SBATCH -A egi@cpu
#SBATCH --hint=nomultithread
#SBATCH --qos=qos_cpu-dev
