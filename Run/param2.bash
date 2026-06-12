#!/bin/bash

# range of ensemble members
ens_size="0029"
ensdir="ENS${ens_size}"
mem0="1"
mem1="29"
memxt="13"
sdir="$WORK/Test3D_sesam/Run"
wdir_cpu="$WORK/Test3D_sesam/ExpCPU"
wdir_gpu="$WORK/Test3D_sesam/ExpGPU"

# define list of variables
varlist="votemper sossheig vosaline"

sigma="4"
vardim="3"
lanczos_window="7" 
nblocks="10" #same as ntask
filter="lanczos"

# define region and time span
imin="148"
imax="252"
jmin="144"
jmax="231"
size_yr="10" # number of year in one member
tmin="0"
tmax="73"

# # standard SESAM executable
sesam="sesam_mpi"
# GPU SESAM executable
sesam_gpu="sesam_gpu"

model_expt="ENS04"
obsdir="/lustre/fsn1/projects/rech/egi/utw56cf/temp_DATA/DATA/Obs_dbs"
model_grid="/lustre/fswork/projects/rech/egi/utw56cf/mesh_mask_MED12_v75.nc"

# Define observation database
dbslonmin="2.5"
dbslonmax="9"
dbslatmin="40"
dbslatmax="44"

# Define observation scenario
scenario="FullObs24j"

obs_list=(
    "argo"
    "ctd24j"
    "sat"
    "gli"
)
oesat="0.03"   # observation error standard deviation
oectd="0.002"   # observation error standard deviation
oegli="0.002"   # observation error standard deviation

# # Covariance localization parameters
loc_lmax="200"              # Maximum degree of spherical harmonics in localizing ensemble
loc_radius="1.5"            # Localization radius (in degree)   ! multiplied by sqrt(mult=6)
loc_time_scale="90"      # Localization time scale (in days) ! multiplied by sqrt(mult=6)
loc_dir_tag="200-90-1500"  # Tag in directory name

# Use zero background mean rather than ensemble mean
# Use constant background error variance rather than ensemble variance
use_zero_mean="False"
use_cst_bestd="False"

# MCMC sampler parameters
expt=$loc_dir_tag$scenario         # Name of the experiment
scal_mult_1="1"           # Multiplicity of 1st scale
scal_mult_2="6"           # Multiplicity of 2nd scale
upd_size="0029"           # Updated ensemble size
niter="1000"             # Number of iterations

