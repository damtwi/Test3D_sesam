#!/bin/bash

. ./param.bash

cd $wdir

diagimin=0
diagimax=1000
diagjmin=0
diagjmax=1000

# Empty the configuration file
> mkpart.cfg

let ipart=1

for var in TEM SAL ; do

    for idepth in $(seq 1 1); do

        idepth_old=$((idepth-1))
        file=mkpart${var}_${idepth}.cnt

        # Write the partition file
        cat > $file <<EOF
1 5 1
# Inside
5
$diagimin $diagjmin
$diagimax $diagjmin
$diagimax $diagjmax
$diagimin $diagjmax
$diagimin $diagjmin
1
$ipart $idepth_old $idepth
EOF

        # Add the file to mkpart.cfg
        echo "$var   '$file' 11" >> mkpart.cfg

        let ipart=$ipart+1

    done

done


cat > algodiff.cfg <<EOF
# Configuration file for the computation of RMS differences
1 1
RMS_domain
1
1
EOF

# Generate partition for the computation of RMS differences
rm -f rmspart${ftype}.nc
$sesam -mode zone -incfg mkpart.cfg -outpartvar rmspart_test#.nc
