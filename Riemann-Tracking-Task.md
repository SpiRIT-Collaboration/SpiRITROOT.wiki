Aim of Riemann tracking is to group clusters in to individual tracks. Main fitting will be done in GENFIT task. 

The name "Riemann" is from Riemann sphere where plane fitting is done for circle fit. Advantage of Riemann sphere plane fitting is that it's calculation is done analytically, performing much faster fitting than iteration based fitting.

Riemann tracking is performed in 2 big steps. **Building tracklets** and **merging tracklets** in to track. In each steps, we have to merge clusters into tracklet or merge two tracklets into one. Every time we try to do this, the **correlators** are called and decides whether it is appropriate to merge them. For correlating job the track parameter are compared. One of the most important parameter is tracklet fitted parameter. For instance tracklet momentum should not change dramatically when two tracklets are merged. Therefore every time tracklets are defined (whether by it is newly created or merged) **fitting** has to be done, fast.

For convenience, cluster will be denoted as hit.

---

### Riemann track.

---

### Building Tracklets

#### Steps
  1. Sort hits in **y** **r** and **Φ** each time building is started.
  2. Loop over sorted hits and compare with tracklets.
  3. Correlators are used each time clusters and tracklets are compared.
  4. If correlator is satisfied, hit is merged into tracklet. If not satisfied, new tracklet is created.

#### Correlators
  1. **ProximityHT**  

    This correlator correlates proximity between hit and tracklet. There are three cut parameters we can choose.

    - helixCut  
    - proxCut  
    - zStretch    

    Step of correlating is followed by  

    - Difference between 1)perpendicular distantce (of xz plane) from hit position to center of tracklet and 2)track radius is calculated. If this difference is smaller than helixCut, hit survives.
    - Inside the ProxmityHT correlator, proxCut is redefined as _proxCut x (1 + (3 x TrackQuality))_. This definition has no physics meaning but just found to be good in this job. Difference between 1)position hits in track and 2)position of hit is calculated. The z-difference is redifined as _[z-difference]/zStretch_. If magnitude of difference is smaller than proxCut, the hit survives.

  1. **HexlixHT**

    There is only one cut parameter in this correlator.

    - helixCut

    This correlator calculates the distance from helix to the hit using newtons method. If distance is smaller than _hexlixCut x (2 - trackQuality)_ the hit survives and is added to the tracklet. This means better the trackQuality, harder for hit to be added to the tracklet.

---

###Merging Tracklets

#### Correlators

  1. DipTT

  1. RiemannTT


###Tracklet Fitting