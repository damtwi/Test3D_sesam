#!/bin/bash

. ./param.bash

cd $wdir
if [ ! -d PseudoObs_${scenario} ] ; then
  mkdir PseudoObs_${scenario}
fi
rm -f tmpred*.cobs
rm -f redobs*.cobs
rm -f redobs_oestd*.cobs

for obsi in "${obs_list[@]}"; do
    obsname="PseudoObs_${obsi}/obs"
    cp "${obsname}"* PseudoObs_${scenario}/.
done

obsname="PseudoObs_${scenario}/obs"

#Center-reduce observation
echo "$use_zero_mean,${obsname},${ensdir}mean,${wdir}"
$sesam -mode oper -inobs ${obsname}#.cobs -configobs ${obsname}#.cobs -inobsref ${ensdir}mean#.nc -outobs tmpred#.cobs -typeoper -

$sesam -mode oper -inobs tmpred#.cobs -configobs ${obsname}#.cobs -inobsref ${ensdir}std#.nc -outobs redobs#.cobs -typeoper /
# rm -f tmpred*.cobs

# Reduce observation error
$sesam -mode oper -inobs ${obsname}_oestd#.cobs -configobs ${obsname}#.cobs -inobsref ${ensdir}std#.nc -outobs redobs_oestd#.cobs -typeoper /

