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
