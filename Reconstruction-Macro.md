#### Reconstruction macro
- SpiRITROOT/macros/run_reco_experiment.C

#### Parameters to set in run_reco_experiment.C
```c++
void run_reco_experiment
(
  Int_t fRunNo = 3000,
  Int_t fNumEventsInRun = 20,
  Int_t fSplitNo = 0, 
  Int_t fNumEventsInSplit = 100,
  Double_t fPSAThreshold = 30,
  TString fParameterFile = "ST.parameters.Commissioning_201604.par",
  TString fPathToData = "",
  Bool_t fUseMeta = kFALSE,
  TString fSupplePath = "/data/Q16264/rawdataSupplement"
)
```
|Parameter|Explanation|
|----|----|
|fRunNo|Run number|
|fNumEventsInRun|Number of total events in the physical run.|
|fSplitNo|Split number distinguishing reconstruction files from same physical run. Starts from 0.|
|fNumEventsInSplit|Number of events to reconstruct in one split file.|
|fPSAThrehold|Threshold in Pulse Shape Analysis|
|fParameterFile|Parameter file|
|fPathToData|Path to output data. If fPathToData is "", path is automatically set to "SpiRITROOT/macros/data/". Make sure to put "/" at the end of the path.|
|fUseMeta|If fUseMeta is set to true, meta data from fSupplePath is used to increase speed of reading raw data.|
|fSupplePath|Path to meta data.|
#### Comment about split number
Split number is used when user wants to run reconstruction of "one physical RUN" in pieces. 

Consider the case where physical RUN has 10000 events, and user want to reconstruct 500 events for each reconstruction. Then user will have to run run_reco_experiment.C 20 times with fNumEventsInRun = 10000 all the time, and fSplitNo = 0 ~ 19 for each run.
#### Input
Input data is automatically created in by running createList.sh(creates list_[fRunNo].txt) when run_reco_experiment.C is executed. If the data is not found, check DATAPATH in createList.sh.
#### How to run
```sh
> root run_reco_experiment.C
```
or with all the parameters
```sh
> root 'run_reco_experiment.C(3000,10000,0,50,30,"ST.parameters.Commissioning_201604.par","",true,"/data/Q16264/rawdataSupplement")
```
By default, only the STRecoTrack and STVertex are saved in the reconstruction file.
