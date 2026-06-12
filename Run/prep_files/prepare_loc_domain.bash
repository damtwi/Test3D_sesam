#!/bin/bash

. ./param.bash

cd $wdir

cat > loc_domain.cfg <<EOF
1 1 0 1
30 30 0 27
12.0 12.0 1.0 9.0
end
EOF

rm -f loc_domain.czon loc_domain#.nc
$sesam -mode zone -incfg loc_domain.cfg -outpartvar loc_domain#.nc -outzon loc_domain.czon
$sesam -mode intf -invar loc_domain#.nc -outvar loc_domain.cpak
