# Online Viewer: Procedure for Commissioning Run
Preliminary wiki page how to load, reconstruct, and view TPC data from the Commissioning Run.

NB: Basic working directory is: /ADD_PATH_TO/SpiRITROOT

## Create a list from COBOs data file
In ./macros/ run the macro:

./createList.sh #

where # is the run number of interest. 
This will create a list of data file from each of the 12 COBOs.

## Partial reconstruction (Only PSATask)
Open ./macros/run_reco.C and change the only two parameters:

- name (= output file)
- datafile (= input list of files)

No path or formats for the files are needed as they are automatically setup. The two extra parameters "parameterFile" and "gainCalibData" are more important in the offline analysis, therefore, there is no need to modify them in the file. Here a screen of what the run_reco.C file looks like and what needs to be modified:

![](commissioning/reconstructionMacro.jpg)

## Online viewer

Open ./macros/run_eve.C and change the input parameter "name" matching the same of the run_reco.C macro. This is everything needed to be able to monitor (almost) in real time the SAMURAI TPC. The interactive GUI will look like:
 
![](commissioning/viewer.jpg)

In the left column, there are three interactive areas:

- "Event": allows to skip to the next or previous event or simply update.
- "Pad": gives information on the geometrical position of the pad hit.
- "Time bucket Window": it controls the limits of the window for the time bucket distribution.

To monitor the SAMURAI TPC and selected scalers eight windows are provided. In details:

1) 3D view of the TPC with raw hit trajectories
2) 