#!/bin/bash
#

. ./param.bash
wdir="$SCRATCH/SNOOPI/Exp3Dso"

cd $wdir

smpensdir="UP3gridobsENS${upd_size}"

# Compute sample mean and standard deviation
rm -f list.cfg
echo $upd_size > list.cfg
let member=1
while [ $member -le ${upd_size} ] ; do
  membertag4=`echo $member | awk '{printf("%04d", $1)}'`
  ifile="${smpensdir}.nc.bas/vct#${membertag4}.nc"
  echo $ifile >> list.cfg
  let member=$member+1
done
rm -rf ${smpensdir}.nc.bas
mkdir ${smpensdir}.nc.bas
$sesam -mode intf -inxbas  ${smpensdir}.cpak.bas  -outxbas ${smpensdir}.nc.bas
rm -f ${smpensdir}std*.nc
rm -f ${smpensdir}mean*.nc
$sesam -mode oper -incfg list.cfg -outvar ${smpensdir}std#.nc -typeoper std
$sesam -mode oper -incfg list.cfg -outvar ${smpensdir}mean#.nc -typeoper mean
rm -f list.cfg

