1. [STDecoderTask](https://github.com/SpiRIT-Collaboration/SpiRITROOT/wiki/Reconstruction-Task-List#1-stdecodertask)
2. [STEventPreviewTask](https://github.com/SpiRIT-Collaboration/SpiRITROOT/wiki/Reconstruction-Task-List#2-steventpreviewtask)
3. [STPSAETask](https://github.com/SpiRIT-Collaboration/SpiRITROOT/wiki/Reconstruction-Task-List#3-stpsaetask)
4. [STHelixTrackingTask](https://github.com/SpiRIT-Collaboration/SpiRITROOT/wiki/Reconstruction-Task-List#4-sthelixtrackingtask)
5. [STGenfitPIDTask](https://github.com/SpiRIT-Collaboration/SpiRITROOT/wiki/Reconstruction-Task-List#5-stgenfitpidtask)


***


# 1. STDecoderTask

Decode raw data from CoBo into frame by frame and arrange those to the data to SπRIT format according to mapping and pedestal data.
This will be kept updated by Genie as the data structure is modified not only by GET team but also by Baba-san.

### < Input
  - Raw data.
### > Output
  - **Class:** TClonesArray of [STRawEvent](https://github.com/SpiRIT-Collaboration/SpiRITROOT/blob/develop/format/STRawEvent.hh) (only 0th position of TClonesArray is used)
  - **Branch name:** "STRawEvent"
  - **Set persistence:** SetPersistence(true/false)

***

# 2. STEventPreviewTask
This task will go through rawData to see if this is collision event or active target event.   

TPC will be divided into 4 section through z. section-1(0<=layer<28), section-2(28<=layer<56), section-3(56<=layer<74), section-4(74<=layer<112). If charge-1 > charge-2 > charge-3 > charge-4, then the event is identified as collision event. But by default this function is not active now(2017.4.27). To set this, 

### < Input
  - **Class:** TClonesArray of [STRawEvent](https://github.com/SpiRIT-Collaboration/SpiRITROOT/blob/develop/format/STRawEvent.hh) (only 0th position of TClonesArray is used)
  - **Branch name:** "STRawEvent"
### > Output
  - **Class:** [STEventHeader](https://github.com/SpiRIT-Collaboration/SpiRITROOT/blob/develop/format/STEventHeader.hh)
  - **Branch name:** "STEventHeader"
  - **Set persistence:** SetPersistence(true/false)

***

# 3. STPSAETask

Pulse Shape Analysis. Find hits from each pads by class STPSAFastFit. Hit threshold can be set by **SetThreshold()** function. Multi thread is used to handle large number of pads. The number of thread can be changed from [SpiRITROOT/reco/STGlobal.hh](https://github.com/SpiRIT-Collaboration/SpiRITROOT/blob/develop/reco/STGlobal.hh); `#define NUMTHREAD 12`. Recompilation is needed if this number is changed.

### < Input
  - **Class:** TClonesArray of [STRawEvent](https://github.com/SpiRIT-Collaboration/SpiRITROOT/blob/develop/format/STRawEvent.hh) (only 0th position of TClonesArray is used)
  - **Branch name:** "STRawEvent"
### > Output
  - **Class:** TClonesArray of [STHit](https://github.com/SpiRIT-Collaboration/SpiRITROOT/blob/develop/format/STHit.hh)
  - **Branch name:** "STHit"
  - **Set persistence:** SetPersistence(true/false)

***

# 4. STHelixTrackingTask

Find helix track with STHits. After finding helix track, find hit-cluster(STHitCluster) within the track. 

Clustering option can be set by **SetClusteringOption(Int_t option)**: 
- **option 0**: cluster by every 12 mm along the track 
- **option 1**: cluster by every 24 mm along the track
- **option 2**: cluster by layer/row (default)

### < Input
  - **Class:** TClonesArray of [STHit](https://github.com/SpiRIT-Collaboration/SpiRITROOT/blob/develop/format/STHit.hh)
  - **Branch name:** "STHit"
### > Output 1
  - **Class:** TClonesArray of [STHelixTrack](https://github.com/SpiRIT-Collaboration/SpiRITROOT/blob/develop/format/STHelixTrack.hh)
  - **Branch name:** "STHelixTrack"
  - **Set persistence:** SetPersistence(true/false)
### > Output 2
  - **Class:** TClonesArray of [STHitCluster](https://github.com/SpiRIT-Collaboration/SpiRITROOT/blob/develop/format/STHitCluster.hh)
  - **Branch name:** "STHitCluster"
  - **Set persistence:** SetClusterPersistence(true/false)

***

# 5. STGenfitPIDTask

- Fit track by GENFIT with all posible PID hypothesis(pion, proton, deuteron, triton, 3He, 4He),
- identify PID for each track from PID mapping,
- find vertex by RAVE.

Hit-clustering option has to be set (the same option from STHelixTrackingTask) by **STClusteringOption()**.

### Field map
It is optional to use field map. Currently(2017.4.27), using field map is not stable(does not fix momentum shift, vertex is not found for half of the events). To use field map inside the code, download field map file from below link, and put it inside the SpiRITROOT/input/ with the name "samurai_field_map.dat". If one does not which to use field map, **STGenfitPIDTask::SetConstantField()** function will set constant field(0.5T).
  - [Link to list of SAMURAI field map](http://ribf.riken.jp/SAMURAI/index.php?Magnet)
  - [Direct download link to 0.5T SAMURAI field map](http://ribf.riken.jp/~hsato/fieldmaps/141113-0,5T-3000.zip)
### BDC vertex
If BDC root file is available, this can be used to constrain vertex position. Set by **STGenfitPIDTask::SetBDCFile("BDC-FILE-PATH")**


### < Input
  - **Class:** TClonesArray of [STHelixTrack](https://github.com/SpiRIT-Collaboration/SpiRITROOT/blob/develop/format/STHelixTrack.hh)
  - **Branch name:** "STHelixTrack"

### > Output 1
  - **Class:** TClonesArray of [STRecoTrackCandList](https://github.com/SpiRIT-Collaboration/SpiRITROOT/blob/develop/format/STRecoTrackCandList.hh)
  - **Branch name:** "STCandList"
  - **Set persistence:** SetListPersistence(true/false)
### > Output 2
  - **Class:** TClonesArray of [STRecoTrack](https://github.com/SpiRIT-Collaboration/SpiRITROOT/blob/develop/format/STRecoTrack.hh)
  - **Branch name:** "STRecoTrack"
  - **Set persistence:** SetPersistence(true/false)
### > Output 3
  - **Class:** TClonesArray of [STVertex](https://github.com/SpiRIT-Collaboration/SpiRITROOT/blob/develop/format/STVertex.hh)
  - **Branch name:** "STVertex"
  - **Set persistence:** SetClusterPersistence(true/false) (same with STRecoTrack branch)