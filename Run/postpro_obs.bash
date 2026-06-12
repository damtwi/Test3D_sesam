#!/bin/bash

. ./param.bash

cd $wdir
scenario="gridobs"

ensdir="ENS${ens_size}"

obsname="PseudoObs_${scenario}/obs"
# Compute observation equivalent of multiscale input ensemble
smpensdir="${expt}SMPENS${upd_size}.nc.bas"
smpensdir2="${expt}SMPENS${upd_size}.cpak.bas"
smpensobs="${expt}SMPENS${upd_size}.cobs.bas"
# mkdir $smpensobs
echo ${smpensdir}
echo ${smpensobs}
echo ${obsname}#.cobs 
$sesam -mode intf -inxbas ${smpensdir} -outxbas ${smpensdir2}
$sesam -mode intf -inobas ${smpensdir2} -outobas ${smpensobs} -configobs ${obsname}#.cobs
