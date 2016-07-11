# Running reconstruction macro

###Reconstruction macro
- Path: SpiRITROOT/macros/run_reco_experiment.C

- Parameters in the macro
  ```c++
  void run_reco_experiment
  (
    Int_t fRunNo = 3000,
    Int_t fNumEventsInRun = 20,
    Int_t fSplitNo = 0,
    Int_t fNumEventsInSplit = 100,
    Bool_t fUseMeta = kFALSE,
    TString fSupplePath = "/data/Q16264/rawdataSupplement",
    TString fParameterFile = "ST.parameters.Commissioning_201604.par"
  )
  ```
  |name|explanation|
  |:----:|----|
  |fRunNo|Run number|
  |fNumEventsInRun|Number of total events in the physical run.|
  |fSplitNo|Split number distinguishing reconstruction files from same physical run. Starts from 0.|
  |fNumEventsInSplit|Number of events to reconstruct in one split file.|
  |fUseMeta|If fUseMeta is set to true, meta data from fSupplePath is used to increase speed of reading raw data.|
  |fSupplePath|Path to meta data|


