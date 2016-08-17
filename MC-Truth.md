## STMCTruthTask
_STMCTruthTask_ compare and match MC("PrimaryTrack") and reconstructed("STTrack") tracks. It simply compare the momentum direction(unit) vector of MC and reco by inner product. In each iteration it checks among the all combination of MC and reco, if the inner product value is smaller than {.001, .002, .003, .004, .006, .008, .01, .015, .02, .03, .04, 06, .08, .1} and set as matched if it is. The data is saved in format of _STMCRecoMatching_.

Note that reco tracks correspond to reco tracks **FROM THE REACTION VERTEX**.
This means we will have no reco tracks to compare with MC, if the vertex is not found in the event.

Macro for running this task is run_reco_mc.C

## STMCRecoMatching
_STMCRecoMatching_ is container class of output from _STMCTruthTask_ and contain MC and reco information. Only one of the information will be set if they are not matched.

All momentum units are [MeV/c].

### Matching Status
+ **Parameter**: 
  - Name: fStatus
  - Type: enum STMatchingStatus { kNotSet, kMatch, kNotFound, kFake }
+ **Getter**:
  - bool IsMatched()
  - bool IsNotFound()
  - bool IsFake()

| Status |  -  |
|--------| --- |
| Matched | MC track and reco track is matched. Both MC and reco information is set.  |
| NotFound | MC track is not matched with any reco tracks. Only the MC information is set.  |
| Fake | Reco track is fake track (or might be secondary track). Only the reco information is set.  |

### MC PDG, ID and momentum
+ **Parameters**:
  - Int_t fMCID;
  - Int_t fMCPDGCode;
  - TVector3 fMCMomentum;
+ **Getter**:
  - Int_t GetMCID()
  - Int_t GetMCPDGCode()
  - TVector3 GetMCMomentum()

ID coresponds to the position index in TClonesArray(PrimaryTrack).

### Reco ID and momentum
+ **Parameters**:
  - Int_t fRecoID;
  - TVector3 fRecoMomentum;
+ **Getter**:
  - Int_t GetRecoID()
  - TVector3 GetRecoMomentum()

ID coresponds to the position index in TClonesArray(STTrack).
 
## Example macro for reading data
```c++
TChain *tree = new TChain("cbmsim");
tree -> AddFile("...");

TClonesArray *array = nullptr;
tree -> SetBranchAddress("STMCRecoMatching", &array);

for (auto iEvent = 0; iEvent < tree -> GetEntries(); iEvent++) {
  tree -> GetEntry(iEvent);
  for (Int_t i = 0; i < array -> GetEntries(); i++) {
    auto matching = (STMCRecoMatching *) array -> At(i);
    ...
  }
}
```

If MC track information is needed, they can be found as TClonesArray called "PrimaryTrack" in MC root file.  
See [STMCTrack Header](https://github.com/SpiRIT-Collaboration/SpiRITROOT/blob/develop/stack/STMCTrack.h).