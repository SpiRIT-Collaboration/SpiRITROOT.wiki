#### Example) Reading file and initializing tree
```c++
TChain *tree = new TChain("cbmsim")
tree -> AddFile("...")
tree -> AddFile("...")
tree -> AddFile("...")

TClonesArray *trackArray = nullptr;
TClonesArray *vertexArray = nullptr;
tree -> SetBranchAddress("STRecoTrack", &trackArray);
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
    STRecoTrack *track = (STRecoTrack *) trackArray -> At(iTrack);
    ...
  }
}
```
Note that more than one vertex can exist in one event.

#### STRecoTrack
STTrack contains momentum, dE/dx array, position on (target, KYOTO-(left,right), KATANA) plane, etc.
For example, momentum and mean of dE/dx can be called by
```c++
TVector3 momentum = track -> GetMomentum();
Double_t dedx = track -> GetdEdxWithCut(0, 1);
```
See [STRecoTrack](About-STRecoTrack) for more.

#### STVertex
See [STVertex.hh](https://github.com/SpiRIT-Collaboration/SpiRITROOT/blob/develop/format/STVertex.hh).