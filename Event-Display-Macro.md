###[Link to run_eve.C](https://github.com/SpiRIT-Collaboration/SpiRITROOT/blob/develop/macros/run_eve.C)

---

###List of event display objects
  + kMC
  + kDigi
  + kHit
  + kCluster
  + kClusterBox
  + kRiemann

---

###Methods for STEventManager

  + **_STEventManager::SetVolumeTransparency(Int_t val)_** : changes the transparency of the geometry by the val.
    - **_val_** : Value of transparency between 0 ~ 100.


  + **_STEventManager::SetClearColor(Color_t color)_** : Set background color of viewer.
    - **_color_** : [Color!](https://root.cern.ch/root/html528/TColorWheel.html)

  + **_STEventManager::SetViwerPoint(Double_t hRotate, Double_t vRotate)_** : Set viewer point.
    - **_hRotate_** : Horizontal rotation angle.
    - **_vRotate_** : Vertical rotation angle.

---

###Methods for STEventDrawTask


  + **_STEventDrawTask::SetObject(STEveObject obj, Bool_t set)_** (see [Set object](#set-object))
    - **_obj_** : Event display object.
    - **_set_** : kTRUE to store this object when event display is updated. kFALSE not to store.


  + **_STEventDrawTask::SetRendering(STEveObject obj, Bool_t rnr, Double_t low-cut, Double_t high-cut)_** (see [Rendering](#rendering))
    - **_obj_** : Event display object.
    - **_rnr_** : kTRUE to render this object when event display is updated. kFALSE not to render.
    - **_low-cut_** : low cut threshold in ADC. low-cut = 0 by default.
    - **_high-cut_** : high cut threshold in ADC. high-cut = 10^(10) by default.


  + **_STEventDrawTask::SetAttributes(STEveObject obj, Style_t style, Size_t size, Color_t Color)_** (see [Attributes](#attribute))
    - **_obj_** : Event display object.
    - **_style_** : Style of point.
    - **_size_** : Size of point.
    - **_color_** : Color of point.

---

###Info


+ #####Geometry
If geometry file does not exist, event display will not work. Geometry can be created by running macro, [SpiRITROOT/geometry/geomSpiRIT.C](https://github.com/SpiRIT-Collaboration/SpiRITROOT/blob/develop/geometry/geomSpiRIT.C). There are two files created from this macro, one containing 'top' volume of TGeoManager(geomSpiRIT.root), and the other containing TGeoManager itself(geomSpiRIT.man.root). You should use the latter one. 

+ #####Simulation display
For displaying simulation results such as MC or Digi, you may use FairRunAna::AddFreind(TString file_name) to add file. Object names are kMC and kDigi.

+ #####Set object<a id="set-object"></a>
By default, only the **hit** (for drawing event on pad-plane) and **Riemann track cluster** objects are stored when event is updated. This method is used because if you store all objects, event update speed slows down. To set store object, one should use STEventDrawTask::SetObject(). Note that this method is automatically called if STEventDrawTask::SetRendering() is used.

+ #####Rendering<a id="rendering"></a>
When you update event in GUI, the event display manager will only shows objects those have kTRUE value for rendering by Default. But this doesn't mean you cannot see objects those have kFALSE value for rendering. These ojects can be rendered inside the GUI by toggling the 'check-box'. It's also possible to hide objects by un-toggling the 'check-box'. Default rendering option (which can be set by STEventDrawTask::SetRendering() method) has effect when you update event.

+ #####Attribute<a id="attribute"></a>
You do not need any STEventDrawTask::SetAttributes() lines for running macros. But use this if you want different visual of object. These attributes can also changed with GUI after running macro but it will return to default value one you update event.