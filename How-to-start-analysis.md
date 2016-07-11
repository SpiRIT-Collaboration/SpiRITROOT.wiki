# Setting environment
Read '[Use GitHub](How-to-use-GitHub)' and '[Install packages](How-to-install-packages)' briefly before using SpiRITROOT. After pulling, go into SpiRITROOT/macros/ and run spirit_configuration.py
```sh
> ./spirit_configuration.py
```
Press [Enter] until the macro ends.
This will build TPC geometry and data/ directory.

# Running Reconstruction Macro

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
By default, only the STTrack and STVertex are saved in the reconstruction file.

# Reading Reconstructed Data

#### STRecoHeader
STRecoHeader is stored in each reco output file. It contains version of SpiRITROOT and other parameters.
One can check reco header by
```sh
> root [reco-file-name]
  ... 
root [] RecoHeader -> Print()
    [Name]                    [Value]
 0  eventStart                0
 1  numEvents                 20
 2  parameter                 ST.parameters.Commissioning_201604.par
 3  spiritroot_version        v1
 4  pre_identifyEvent         false
 5  psa_threshold             30
 6  psa_layerLowCut           -1
 7  psa_layerHgihCut          112
 8  psa_pulserData            pulser_117ns.dat
 9  psa_shapingTime           117
10  psa_numHitsLowLimit       1
11  helix_numTracksLowLimit   1
12  genfit_minimumIteration   5
13  genfit_maximumIteration   20
14  vertex_method             avf-smoothing:1-Tini:256-ratio:0.25-sigmacut:5
```

#### Example) Reading file and initializing tree
```c++
TChain *tree = new TChain("cbmsim")
tree -> AddFile("...")
tree -> AddFile("...")
tree -> AddFile("...")

TClonesArray *trackArray = nullptr;
TClonesArray *vertexArray = nullptr;
tree -> SetBranchAddress("STTrack", &trackArray);
tree -> SetBranchAddress("STVertex", &vertexArray);
```

#### Example) Iterating over events, tracks and vertices
```c++
for (Int_t iEvent = 0; iEvent < tree -> GetEntries(); iEvent++) {
  tree -> GetEntry(iEvent);

  for (Int_t iVertex = 0; iTrack < vertexArray -> GetEntries(); iVertex++) {
    STVertex *vertex = (STVertex *) vertexArray -> At(iVertex);
    ...
  }

  for (Int_t iTrack = 0; iTrack < trackArray -> GetEntries(); iTrack++) {
    STTrack *track = (STTrack *) trackArray -> At(iTrack);
    ...
  }
}
```
Note that more than one vertex can exist in one Event.

#### STTrack
STTrack contains momentum, dE/dx array, position on (target, KYOTO-(left,right), KATANA) plane, etc.
For example, momentum and mean of dE/dx can be called by
```c++
Double_t momentum = track -> GetP();
Double_t dedx = track -> GetdEdxWithCut(0, 1);
```
See [STTrackCandidate.hh](https://github.com/SpiRIT-Collaboration/SpiRITROOT/blob/develop/format/STTrackCandidate.hh) for more.

#### STVertex
See [STVertex.hh](https://github.com/SpiRIT-Collaboration/SpiRITROOT/blob/develop/format/STVertex.hh).

#### Contact
JungWoo Lee (ejungwoo@nuclear.korea.ac.kr) for any question about this document.