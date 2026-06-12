#!/bin/bash
#SBATCH --job-name=postpro
#SBATCH -e logs/postpro.e%j
#SBATCH -o logs/postpro.o%j
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=1
#SBATCH --time=02:00:00            # Temps d’exécution maximum demande (HH:MM:SS)
#SBATCH --exclusive
#SBATCH -A egi@cpu
#SBATCH --hint=nomultithread
#SBATCH --qos=qos_cpu-dev

. ./param.bash

cd $wdir

smpensdir="${expt}SMPENS${upd_size}"
rm -rf ${smpensdir}.nc.bas
mkdir ${smpensdir}.nc.bas
let member=1
cp RED_1_${smpensdir}.cpak.bas/param.bash ${smpensdir}.nc.bas

while [ $member -le ${upd_size} ] ; do
  membertag4=`echo $member | awk '{printf("%04d", $1)}'`

  ifile="RED_1_${smpensdir}.cpak.bas/vct${membertag4}.cpak"
  ofile="${smpensdir}.nc.bas/vct#${membertag4}.nc"
  echo $ifile $ofile
  
  rm -f tmpred1.cpak
  $sesam -mode oper -invar $ifile -invarref ${ensdir}std.cpak -outvar tmpred1.cpak -typeoper x
  $sesam -mode oper -invar tmpred1.cpak -invarref ${ensdir}mean.cpak -outvar $ofile -typeoper +
  rm -f tmpred1.cpak
  let member=$member+1
done

mkdir ${smpensdir}.cpak.bas
$sesam -mode intf -inxbas ${smpensdir}.nc.bas -outxbas ${smpensdir}.cpak.bas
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

rm -f ${smpensdir}std*.nc
rm -f ${smpensdir}mean*.nc
$sesam -mode oper -incfg list.cfg -outvar ${smpensdir}std#.nc -typeoper std
$sesam -mode oper -incfg list.cfg -outvar ${smpensdir}mean#.nc -typeoper mean
rm -f list.cfg

