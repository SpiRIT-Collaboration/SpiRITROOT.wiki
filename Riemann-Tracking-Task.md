Aim of Riemann tracking is to group clusters in to individual tracks. Main fitting will be done in GENFIT task. 

The name "Riemann" is from Riemann sphere where plane fitting is done for circle fit. Advantage of Riemann sphere plane fitting is that it's calculation is done analytically, performing much faster fitting than iteration based fitting.

Riemann tracking is performed in 2 big steps. **Building tracklets** and **merging tracklets** in to track. In each steps, we have to merge clusters into tracklet or merge two tracklets into one. Every time we try to do this, the **correlators** are called and decides whether it is appropriate to merge them. For correlating job the track parameter are compared. One of the most important parameter is tracklet fitted parameter. For instance tracklet momentum should not change dramatically when two tracklets are merged. Therefore every time tracklets are defined (whether by it is newly created or merged) **fitting** has to be done, fast.

For convenience, cluster will be denoted as hit.



## Riemann track.

- trackQuality
- RMS
- dipAngle
- sinDip



## Building Tracklets

#### Steps
  1. Sort hits in **y** **r** and **φ** each time building is started.
  1. Loop over sorted hits and compare with tracklets.
  1. Correlators are used each time clusters and tracklets are compared.
  1. If hit survives in correlator, it is merged into tracklet. If not, new tracklet is created.
  1. Repeat above steps with unmerged cluster in different sorting.

#### Correlators
  1. **Proximity Hit-Track Correlator**  

    This correlator correlates proximity between hit and tracklet. There are three cut parameters we can choose.

    - helixCut  
    - proxCut  
    - zStretch    

    Step:

    - Difference between 1)perpendicular distantce (of xz plane) from hit position to center of tracklet and 2)track radius is calculated. If this difference is smaller than helixCut, hit survives.
    - Inside the correlator, proxCut is scaled as _proxCut x (1 + (3 x trackQuality))_. This definition has no physics meanings. Difference between 1)position of hits track and 2)position of hit is calculated. The z-difference is scaled as _[z-difference]/zStretch_. If magnitude of difference is smaller than proxCut, the hit survives.

  2. **Hexlix Hit-Track Correlator**

    There is only one cut parameter in this correlator.

    - helixCut

    This correlator calculates the distance from helix to the hit using newtons method. If distance is smaller than _hexlixCut x (2 - trackQuality)_ the hit survives and is added to the tracklet. This means better the trackQuality, harder for hit to be added to the tracklet.



###Merging Tracklets

#### Correlators

  1. **Dip Track-Track Correlator**

    This correlator compares parameters of two tracks. There are 3 cut parameters used in this correlator.

    - dipCut
    - helixCut
    - proxCut

    Step of correlating two tracklets (tracklet-1 and tracklet-2):

    - Calculate the difference of dip angle between tracklet-1 and tracklet-2 is calculated. Defined scaling value to be _20./[number of hits in tracklet-2]_ where the value is limited between 3 and 0.7. If difference of dip angle is smaller than _dipCut x scaling_, the tracklet survives. This means larger the number of hits in tracklet-2, harder for tracklet to survive.
    - Calculate the difference between the last hit of tracklet-1 and first hit of tracklet-2 (tracklet-2 is tailed by tracklet-1 geometrically). If the difference value is smaller than proxCut, the tracklet survives. At the end of this step scaling value is rescaled with difference value of hits: _scaling * [difference] / 30_.
    - Lastly, pick last hit of tracklet-2 and perform the same correlation as HexlixHT correlator. If the perpendicular distance from hit to helix of tracklet-1 is smaller than _helixCut x scaling_ the tracklet survives.

  2. **Riemann Track-Track Correlator**

    This correlator give cut to the fitted parameters from riemann sphere plane fitting when two tracklets are merged. There is only one parameter we can set.

    - planeCut

    Merge two tracklets temporary. Define scaling value to be _0.5 + (0.5 x sinDip)_ where sinDip is from merged tracklet. Calculated the RMS of merged tracklet. If RMS is smaller than _planeCut x scaling_.

---

###Fitting

####Plane fit
####Linear fit