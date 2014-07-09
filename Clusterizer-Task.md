# Clusterizer Task

* Using energy deposit at MC generation stage, generate cluster of electrons.
* Output is STPrimaryCluster

## Steps
1. Get all generated hits from MC
1. In each hit, calculate the number of electrons to be produced  
   * [Number of electron produced] = [Energy loss in hit] / [Effective ionization energy of gas] 
1. Get Random cluster sizes and split electrons in to clusters.
   * cluster size distribution is gas property(?).
1. Store clusters with STPrimaryCluster.

## Parameters called from STDigiPar
1. Effective ionization energy
1. Random cluster size

## To add list
1. Checking if two hit are in the same avalanche and same track

## STPrimaryCluster Info
| Parameter                | Unit       |
|:------------------------:|:----------:|
| Charge                   | eV         |
| Position                 | cm         |
| Time (MC generated time) | ns         |
| Track ID (MC TrackID)    | -          |
| Hit ID (mother MC hit)   | -          |
