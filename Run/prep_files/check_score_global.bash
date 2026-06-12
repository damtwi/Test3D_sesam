#!/bin/bash
#SBATCH --job-name=checkscore
#SBATCH -e checkscore.e%j
#SBATCH -o checkscore.o%j
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=1
#SBATCH --time=01:45:00            # Temps d’exécution maximum demande (HH:MM:SS)
#SBATCH --exclusive
#SBATCH -A egi@cpu
#SBATCH --hint=nomultithread
##SBATCH --qos=qos_cpu-dev
#SBATCH --qos=qos_cpu-t3

. ./param.bash

cd $wdir

# expt="test_subA3g"
# expt="test_subB3g"
expt_ref="200-90-1500SatGli"


# Ensemble to verify
diagensdir="${expt_ref}SMPENS${upd_size}"
inpuensdir="ENS${upd_size}"

# Observations used as verification data
xtname="xt_${varlist}_"
# Compute rank histogram
# # rm -f ${xtname}.cpak
# $sesam -mode intf -invar xt#.nc -outvar xt_test.cpak
# $sesam -mode intf -invar rmspart#.nc -outvar rms_test.cpak
# rm -rf ${diagensdir}.cpak.bas
# mkdir ${diagensdir}.cpak.bas

# rm -rf ${inpuensdir}.cpak.bas
# mkdir ${inpuensdir}.cpak.bas
# $sesam -mode intf -inxbas  ${diagensdir}.nc.bas -outxbas ${diagensdir}.cpak.bas
# $sesam -mode intf -inxbas  ${inpuensdir}.nc.bas -outxbas ${inpuensdir}.cpak.bas

# $sesam  -mode rank -invar xt_test.cpak -inxbasref ${diagensdir}.cpak.bas  -outvar ${diagensdir}_rank_histogram.cpak

expt_ref="200-90-1500FullObs"
diagensdir="${expt_ref}SMPENS${upd_size}"
rm -f rmspart*.cpak
$sesam -mode intf -invar rmspart#.nc -outvar rms_test.cpak
$sesam -mode scor -inxbas ${diagensdir}.cpak.bas -invar xt_test.cpak -typeoper crps  -inpartvar rms_test.cpak  >> ${diagensdir}_ens_crps.txt
$sesam -mode scor -inxbas ${diagensdir}.cpak.bas -invar xt_test.cpak -typeoper rcrv  -inpartvar rms_test.cpak  >> ${diagensdir}_ens_rcrv.txt

expt_ref="200-90-1500Glictd"
diagensdir="${expt_ref}SMPENS${upd_size}"
$sesam -mode scor -inxbas ${diagensdir}.cpak.bas -invar xt_test.cpak -typeoper crps  -inpartvar rms_test.cpak  >> ${diagensdir}_ens_crps.txt
$sesam -mode scor -inxbas ${diagensdir}.cpak.bas -invar xt_test.cpak -typeoper rcrv  -inpartvar rms_test.cpak  >> ${diagensdir}_ens_rcrv.txt

expt_ref="200-90-1500SatGli"
# diagensdir="${expt_ref}SMPENS${upd_size}"
diagensdir="${expt_ref}ENS${upd_size}"
$sesam -mode scor -inxbas ${diagensdir}.cpak.bas -invar xt_test.cpak -typeoper crps  -inpartvar rms_test.cpak  >> ${diagensdir}_ens_crps.txt
$sesam -mode scor -inxbas ${diagensdir}.cpak.bas -invar xt_test.cpak -typeoper rcrv  -inpartvar rms_test.cpak  >> ${diagensdir}_ens_rcrv.txt
