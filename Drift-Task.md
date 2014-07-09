# Drift Task

* Calculate diffusion of each electron when they drift through the gas volume.
* Output is STDriftedElectron

## Steps
1. Get all primary clusters
1. In each cluster, calculate the drift time and length.  
   * [Drift length] = [y-position of wire plane] - [y-position of cluster]  
   * [Drift time] = [Drift length] / [Drift velocity of electron]
1. Calculate time for electron to get to wire plane from primary collision time.
   * [Time] = [MC generated time] + [Drift time]
1. For each electron in cluster, calculate the diffusion. Diffusion is gas properties.
1. Store electrons as STDriftedElectron.

* Attachment not applied yet. See [here](https://www.star.bnl.gov/public/tpc/hard/tpcrings/p10_magboltz1b.html) for attachment information.

## Parameters called from STDigiPar
1. Drift velocity
1. Attachment coefficient (not used yet)
1. Diffusion coefficient
1. Position of wire plane

## To add list
1. Applying attachment

## STDriftedElectron Info
| Parameter                | Unit       |
|:------------------------:|:----------:|
| x-position               | cm         |
| z-position               | cm         |
| Time (MC generated time + drift time) | ns         |