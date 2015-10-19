# Online Viewer: Procedure for Commissioning Run
Wiki page how to load, reconstruct, and view TPC data from the Commissioning Run.

## Login information
Log into (password is the usual)

spirit@ribfana02.riken.jp

then into

spirit@10.32.9.31 (alias 'spana')

Access the working directory 

cd /ADD_PATH_TO/SpiRITROOT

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

Open ./macros/run_eve.C and change the input parameter "name" matching the same of the run_reco.C macro. This is everything needed to be able to monitor (almost) in real time the SAMURAI TPC. 

To monitor the beam scalers, the input RIDF file (with the full path) needs to be provided in the run_reco.C macro under the parameter name "ridfFile".

The interactive GUI will look like:
 
![](commissioning/viewer.jpg)

In the left column, there are three interactive areas:

- "Event": allows to skip to the next or previous event or simply update.
- "Pad": gives information on the geometrical position of the pad hit.
- "Time bucket Window": it controls the limits of the window for the time bucket distribution.

To monitor the SAMURAI TPC and selected scalers eight windows are provided. In details:

1) 3D view of the TPC with raw hit trajectories.

2) Time bucket distribution for the a pad selected in panel 5. The range can be varies through the interactive section in the left column.

3) Total number of hits for each event. The histogram is updated every time one skips to the next event.

4) Drift time distribution. The histogram is updated every time one skips to the next event.

5) 2D pad hit map. Each pad is clickable and the corresponding time bucket distribution is displayed in panel 2.

6) 2D reacted beam profile. The tracks in the TPC are linearly fitted and the originating point in the target is extrapolated to profile the beam size.

7) BeamVME scalers. Summary plot of the beam scalers. Each channel correspond to a section of the BigRIPS.

8) Scaler values. For a selected channel, the scaler values are plotted.