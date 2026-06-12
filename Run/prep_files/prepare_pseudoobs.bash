#!/bin/bash
#SBATCH --job-name=PseudoObs
#SBATCH -e logs/prepareobs.e%j
#SBATCH -o logs/prepareobs.o%j
#SBATCH --nodes=2
#SBATCH --ntasks-per-node=1
#SBATCH --time=03:15:15            # Temps d’exécution maximum demande (HH:MM:SS)
#SBATCH --exclusive
#SBATCH -A egi@cpu
#SBATCH --hint=nomultithread

. ./param.bash

cd $wdir

if [ ! -d PseudoObs_${scenario} ] ; then
  mkdir PseudoObs_${scenario}
fi
if [ ! -d PseudoObsxt_${scenario} ] ; then
  mkdir PseudoObsxt_${scenario}
fi

obsname="Obs_${scenario}/obs"
obssat="Obs_sat/obs"

pseudoobsname="PseudoObs_${scenario}/obs"
pseudoobsxtname="PseudoObsxt_${scenario}/obs"

for obsi in "${obs_list[@]}"; do
    pseudoobsname="PseudoObs_${obsi}/obs"
    obsname="Obs_${obsi}/obs"
    if [ ! -d PseudoObs_${obsi} ] ; then
	mkdir PseudoObs_${obsi}
    fi
    rm -rf "$pseudoobsname"*
    rm -rf "$pseudoobsxtname"*

    
    echo $pseudoobsname $obsname

    
    #"noise" calculation to add at the xt observation
    rm -rf noise_basin3d_*nc
    cp $sdir/noise.py .
    python3 noise.py
    ## ncap2 -O -s "where(${var}!=${var}) ${var}=0" basin2d_std_${var}_0001.nc basin2d_std_${var}_clean.nc


    rm -rf "$pseudoobsxtname"*
    $sesam  -mode intf -inobs xt#.nc -outobs ${pseudoobsxtname}#.cobs \
		    -configobs ${obsname}#.cobs
    
    # extract the gaussian noise field
    rm -rf tmpnoise*.cobs
    $sesam  -mode intf -inobs noise_basin3d#clean.nc -outobs tmpnoise#.cobs \
	    -configobs ${pseudoobsxtname}#.cobs
    
    #Add noise to perfect pseudo observation
    $sesam -mode oper -inobs tmpnoise#.cobs -configobs ${pseudoobsxtname}#.cobs -typeoper + \
	                      -inobsref ${pseudoobsxtname}#.cobs \
	                      -outobs ${pseudoobsname}#.cobs
    
    
    # std calculation step 1 : filtered HF 
    rm -rf ${pseudoobsname}_oestd*.cobs
    rm -rf ${pseudoobsname}_oetp2*.cobs
    rm -rf ${pseudoobsname}_oetp*.cobs
    $sesam  -mode intf -inobs basin2d_std#clean.nc -outobs ${pseudoobsname}_oetp#.cobs \
	    -configobs ${obsname}#.cobs

    oe_obs="1"
    $sesam -mode oper -inobs ${pseudoobsname}_oetp#.cobs -outobs ${pseudoobsname}_oetp1#.cobs \
	   -configobs ${pseudoobsname}#.cobs -typeoper cst_$oe_obs

    $sesam  -mode oper -inobs ${pseudoobsname}_oetp1#.cobs -inobsref ${pseudoobsname}_oetp#.cobs -outobs ${pseudoobsname}_oetp3#.cobs \
	    -configobs ${pseudoobsname}#.cobs -typeoper x

    # std calculation step 2 : measurement error
    # estimation of the observational error
    case "$obsi" in
        "${scenario}")
            oe_obs="$oectd"
            ;;
        "sat")
            oe_obs="$oesat"
            ;;
        "gli")
            oe_obs="$oegli"
            ;;
        *)
            echo "Unknown observation type: $obsi"
            oe_obs="$oectd"
	    
            ;;
    esac

    echo $oe_obs
    rm -rf ${pseudoobsname}_oetp2#.cobs
    $sesam -mode oper -inobs ${pseudoobsname}_oetp3#.cobs -outobs ${pseudoobsname}_oetp2#.cobs \
	   -configobs ${pseudoobsname}#.cobs -typeoper cst_$oe_obs
    
    # add the cst to the obs error     
    $sesam -mode oper -inobs ${pseudoobsname}_oetp2#.cobs -configobs ${pseudoobsname}#.cobs -typeoper + \
                  -inobsref ${pseudoobsname}_oetp3#.cobs \
                  -outobs ${pseudoobsname}_oestd#.cobs
    
    # rm -rf ${pseudoobsname}_oetp*.cobs
    $sesam -mode obsv -inobs ${pseudoobsname}_oestd#.cobs -configobs ${pseudoobsname}_oestd#.cobs -outdta ${pseudoobsname}_oe.cdta
    $sesam -mode obsv -inobs ${pseudoobsname}#.cobs -configobs ${pseudoobsname}#.cobs -outdta ${pseudoobsname}.cdta
done 
