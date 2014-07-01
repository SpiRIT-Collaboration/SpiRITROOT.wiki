- Data structure slides (password: eosexp)

   - https://www.icloud.com/iw/#keynote/BALJcuVzc9pnLdkfl3SBcid6C_eTB972RIiF/Data_structure

- Struggling for two days with the data recording, Genie found out that nested tree structure cannot be saved in FairRoot framework. Current data format from STConverter is nested tree structure like
   - STRawEvent = TNamed -> TClonesArray -> STPad
   - STEvent = TNamed -> TClonesArray -> STHit, STTrack
   
   So, I need to restructure all the data formats....

- For the data structures to be made later, please consider this aspect.