Below is example of event display macro.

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
      eve -> SetAttributes(STEventDrawTask::kHit,     kFullCircle, 0.5,  kRed-7);
      eve -> SetAttributes(STEventDrawTask::kCluster, kFullCircle, 1,    kBlack);
      eve -> SetAttributes(STEventDrawTask::kRiemann, kFullCircle, 1);
    
      eveMan -> AddTask(eve);
      eveMan->Init();
    }

###Variables you might need to change

  + **_inputName_** : The name of input file. Usually it is output of reconstruction.
  + **_outputName_** : Just any name, since output file of event displya is not used anywhere.

###Methods     

  + **_STEventManager::SetVolumeTransparency(Int_t val)_** : changes the transparency of the geometry by the val.
    - **_val_** : Value of transparency between 0 ~ 100.
  + **_STEventDrawTask::SetRendering(STEveObject obj, Bool_t rnr, Double_t low-cut, Double_t high-cut)_**
    - **_obj_** : One of kHit, kCluster, kClusterBox(box type cluster where size of box is sigma of cluster), kRiemann
    - **_rnr_** : kTRUE to render when event display is updated. kFALSE not to render.
    - **_low-cut_** : low cut threshold in ADC.
    - **_high-cut_** : high cut threshold in ADC.