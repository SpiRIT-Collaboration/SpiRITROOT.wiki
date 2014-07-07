# Clusterizer Task

* Using energy deposit at MC generation stage, generate cluster of electrons.
* Output is STPrimaryCluster

## Steps
1. Get all generated hits from MC
1. In each hit, calculate the number of electrons to be produced
   * [number of electron produced] = [Energy loss in hit] / [Effective ionization energy of gas] 
1. Get Random cluster sizes and split electrons in to clusters.
   * cluster size distribution is gas property(?).
1. Store clusters with STPrimaryCluster.

## Parameters called from STDigiPar
1. Effective ionization energy
1. Random cluster size

## STPrimaryCluster Info
1. Charge [eV]
1. Position [cm]
1. Time (MC generated time) [ns]
1. Track ID (MC TrackID)
1. Hit ID (mother MC hit of cluster)
