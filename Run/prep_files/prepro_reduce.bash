#!/bin/bash
#SBATCH --job-name=prepro
#SBATCH -e logs/mainred.e%j
#SBATCH -o logs/mainred.o%j
#SBATCH --time=04:00:00
#SBATCH -A egi@cpu
##SBATCH --partition=prepost
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=1
#SBATCH --exclusive
#SBATCH --hint=nomultithread
##SBATCH --qos=qos_cpu-dev


# Center-reduce observation
./prepro_reduce_obs.bash

# Compute observation equivalent of all ensembles
./prepro_mcmc.bash
