###Example of event display macro:

    void run_eve(TString name = "test")
    {
      // Name
      TString workDir     = gSystem -> Getenv("VMCWORKDIR");
      TString inputName   = workDir + "/macros/data/spirit_" + name + ".reco.root";
      TString outputName  = workDir + "/macros/data/spirit_" + name + ".eve.root";
      TString digiParName = workDir + "/parameters/ST.parameters.par";
      TString geomName    = workDir + "/geometry/geomSpiRIT.man.root";
    
      // Logger
      FairLogger *logger = FairLogger::GetLogger();
      logger -> SetLogToScreen(kTRUE);
      logger -> SetLogVerbosityLevel("HIGH");
      logger -> SetLogScreenLevel("DEBUG");
    
      // Run
      FairRunAna *run= new FairRunAna();
      FairRuntimeDb* db = run -> GetRuntimeDb();
      FairParAsciiFileIo* par = new FairParAsciiFileIo();
      par -> open(digiParName);
      db -> setSecondInput(par);
    
      run -> SetInputFile(inputName);
      run -> SetOutputFile(outputName);
      run -> SetGeomFile(geomName);
    
      // Event display
      STEventManager *eveMan = new STEventManager();
      eveMan -> SetVolumeTransparency(80);
    
      // Draw
      STEventDrawTask* eve = new STEventDrawTask();
      eve -> SetRendering(STEventDrawTask::kHit,        kFALSE, 0, 4095);
      eve -> SetRendering(STEventDrawTask::kCluster,    kTRUE,  0, 4095*10);
      eve -> SetRendering(STEventDrawTask::kClusterBox, kTRUE,  0, 4095*10);
      eve -> SetRendering(STEventDrawTask::kRiemann,    kTRUE,  0, 4095*10);      
      //eve -> SetAttributes(STEventDrawTask::kHit,     kFullCircle, 0.5,  kRed-7);
      //eve -> SetAttributes(STEventDrawTask::kCluster, kFullCircle, 1,    kBlack);
      //eve -> SetAttributes(STEventDrawTask::kRiemann, kFullCircle, 1);
    
      eveMan -> AddTask(eve);
      eveMan -> Init();
    }

###Variables

  + **_inputName_** : The name of input file. Usually it is output of reconstruction.
  + **_outputName_** : Just any name, since output file of event displya is not used anywhere.

###Methods

  + **_STEventManager::SetVolumeTransparency(Int_t val)_** : changes the transparency of the geometry by the val.
    - **_val_** : Value of transparency between 0 ~ 100.


  + **_STEventDrawTask::SetRendering(STEveObject obj, Bool_t rnr, Double_t low-cut, Double_t high-cut)_** (see [Rendering](#rendering-) part below)
    - **_obj_** : One of kHit, kCluster, kClusterBox(box type cluster where size of box is sigma of cluster), kRiemann
    - **_rnr_** : kTRUE to render this object when event display is updated. kFALSE not to render.
    - **_low-cut_** : low cut threshold in ADC. low-cut = 0 by default.
    - **_high-cut_** : high cut threshold in ADC. high-cut = 10^(10) by default.


  + **_STEventDrawTask::SetAttributes(STEveObject obj, Style_t style, Size_t size, Color_t Color)_** (see [Attributes](#attribute-) part below)
    - **_obj_** : One of kHit, kCluster, kRiemann
    - **_style_** : Style of point.
    - **_size_** : Size of point.
    - **_color_** : Color of point.

###Other Informations

+ #####Geometry
If geometry file does not exist, event display will not work. Geometry can be created by running macro, [SpiRITROOT/geometry/geomSpiRIT.C](SpiRITROOT/geometry/geomSpiRIT.C). There are two files created from this macro, one containing 'top' volume of TGeoManager(geomSpiRIT.root), and the other containing TGeoManager itself(geomSpiRIT.man.root). You should use the latter one. 

+ #####Simulation display
For displaying simulation results such as MC or Digi, you may use FairRunAna::AddFreind(TString file_name) to add file. Object names are kMC and kDigi.

+ #####Rendering <a id="rendering"></a>
When you update event in GUI, the event display manager will only shows objects those have kTRUE value for rendering by Default. But this doesn't mean you cannot see objects those have kFALSE value for rendering. These ojects can be rendered inside the GUI by toggling the 'check-box'. It's also possible to hide objects by un-toggling the 'check-box'. Default option of rendering has effect when you update event.


+ #####Attribute <a id="attribute"></a>
You do not need any SetAttributes() lines for running macros. But use this if you want different visual of object. These attributes can also changed with GUI after running macro but it will return to default value one you update event.