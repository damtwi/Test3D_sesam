#!/bin/bash
#SBATCH --job-name=checkscore
#SBATCH -e logs/checkscore.e%j
#SBATCH -o logs/checkscore.o%j
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=1
#SBATCH --time=3:45:00            # Temps d’exécution maximum demande (HH:MM:SS)
#SBATCH --exclusive
#SBATCH -A egi@cpu
#SBATCH --hint=nomultithread
##SBATCH --qos=qos_cpu-dev
#SBATCH --qos=qos_cpu-t3

. ./param.bash

cd $wdir
expt_ref="200-90-1500FullObs15j"
diagensdir="${expt_ref}SMPENS${upd_size}"
# $sesam -mode intf -invar xt#.nc -outvar xt_test.cpak
# for expt_ref in "200-90-1500SatGli" "200-90-1500FullObs" "200-90-1500SatOnly" "200-90-1500Glictd"  "200-90-1500ctd24j"; do
#     echo $expt_ref
#     diagensdir="${expt_ref}SMPENS${upd_size}"
#     rm ${diagensdir}_ens_rcrv_all.txt
#     rm ${diagensdir}_ens_crps_all.txt
# done
# diagensdir="ENS${upd_size}"
# rm ${diagensdir}_ens_rcrv_all.txt
# rm ${diagensdir}_ens_crps_all.txt 

$sesam -mode intf -inxbas ${diagensdir}.nc.bas -outxbas ${diagensdir}.cpak.bas
for idepth in $(seq 1 63); do
    rm -f rms_test.cpak
    # $sesam -mode intf -invar rmspart${idepth}#.nc -outvar rms_test${idepth}.cpak
    
    echo $idepth
    # # for expt_ref in "200-90-1500SatOnly" "200-90-1500SatGli"; do
    # for expt_ref in "200-90-1500SatGli" "200-90-1500FullObs" "200-90-1500SatOnly" "200-90-1500Glictd"  "200-90-1500ctd24j"; do
    for expt_ref in "200-90-1500NoArgo15j"; do # "200-90-1500NoArgo8j"; do
	echo $expt_ref
	diagensdir="${expt_ref}SMPENS${upd_size}"
	echo "idepth=$idepth" >> ${diagensdir}_ens_rcrv_all.txt
	echo "idepth=$idepth" >> ${diagensdir}_ens_crps_all.txt
	$sesam -mode scor -inxbas ${diagensdir}.cpak.bas -invar xt_test.cpak -typeoper crps  -inpartvar rms_test${idepth}.cpak  >> ${diagensdir}_ens_crps_all.txt
	$sesam -mode scor -inxbas ${diagensdir}.cpak.bas -invar xt_test.cpak -typeoper rcrv  -inpartvar rms_test${idepth}.cpak  >> ${diagensdir}_ens_rcrv_all.txt
    done

    # diagensdir="ENS${upd_size}"
    # echo "idepth=$idepth" >> ${diagensdir}_ens_rcrv_all.txt
    # echo "idepth=$idepth" >> ${diagensdir}_ens_crps_all.txt
    # $sesam -mode scor -inxbas ${diagensdir}.cpak.bas -invar xt_test.cpak -typeoper crps  -inpartvar rms_test.cpak  >> ${diagensdir}_ens_crps_all.txt
    # $sesam -mode scor -inxbas ${diagensdir}.cpak.bas -invar xt_test.cpak -typeoper rcrv  -inpartvar rms_test.cpak  >> ${diagensdir}_ens_rcrv_all.txt


done
