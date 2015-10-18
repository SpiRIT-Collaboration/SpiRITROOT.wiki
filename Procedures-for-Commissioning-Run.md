# Online Viewer: Procedure for Commissioning Run
Preliminary wiki page how to load, reconstruct, and view TPC data from the Commissioning Run.

NB: Basic working directory is: /ADD_PATH_TO/SpiRITROOT

## Create a list from COBOs data file
In ./macros/ run the macro:

./createList.sh #

where # is the run number of interest. 
This will create a list of data file from each of the 12 COBOs.

## Partial reconstruction (Only PSATask)
Open ./macros/run_reco.C

![](commissioning/reconstructionMacro.jpg)
![](commissioning/viewer.jpg)
