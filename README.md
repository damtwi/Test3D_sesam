# Large-Scale Ensemble Tests for the 2026 CINES Hackathon

This repository contains scripts used to perform large-scale ensemble experiments for the 2026 CINES Hackathon.

## Objective

The objective is to perform an ensemble-based observational update using a Markov Chain Monte Carlo (MCMC) data assimilation framework.

All preprocessing steps required to generate the input files already done and described in:

```text
Run/prep_files/README.dh
```

The present experiment focuses on an MCMC-based data assimilation algorithm applied to an ensemble of 30 Mediterranean Sea simulations, each covering a 10-year period.

The assimilation is performed *a posteriori* (i.e. after the model integrations) using:
- an ensemble of observations,
- prescribed observation error covariance matrices,
- ensemble model outputs.

The full dataset needed for this example is available on $SHAREDWORKDIR/Test3D_sesam/ExpCPU
---

## Running the Experiment

Move to the execution directory:

```bash
cd Run
```

Update in needed the $wdir and $sdir paths defined in `param.sh`.


### GPU Version

To run the GPU implementation:

```bash
sbatch update_mcmc_gpu.bash
```

This script uses the `sesam_gpu` executable.

### CPU Version

To run the CPU implementation:

```bash
./update_mcmc.bash
```

---

## Current Status
In param.bash file you can play with the niter:

Test for 1 CPU vs 1 GPU

niter=002 ; GENOA=69.811s ; MI250=32.2s ; R=2.16

niter=010 ; GENOA=212.6s ; MI250=35.7s ; R=5.9

niter=020 ; GENOA=437.8s ; MI250=50.9s ; R=8.6

niter=100 ; GENOA=1717.1s ; MI250=180.7s ; R=9.5



Solve inverse problem with KALMAN
------------------------------------------
	a. Prepare covariance localization for MCMC sampler
	___________________________________________________
prepare_loc_domain.bash

update_letkf.bash

pour Kalmann aussi on doit faire attention a la localisation
avant l'execution:
l1: taille du sous-domaine (x y z t)
l2: dx dy dz dt taille influensable (dt en mois)
l3: "poid" de la gaussienne
regler la taille en fonction du nombre de coeur.


