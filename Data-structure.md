### Data structure slides (password: eosexp)

   - https://www.icloud.com/iw/#keynote/BALJcuVzc9pnLdkfl3SBcid6C_eTB972RIiF/Data_structure

## 2014 / 07 / 02

- Redesigned both STRawEvent and STEvent classes. Both classes use STL vector for containing STPad, STHit and STTrack data.
- Confirmed that this method works.
- Solved problem: recursive saving of prior events when set to write data to file
   - TClonesArray in Task class should contain only one event because it saves the data after processed all the time.

## 2014 / 07 / 01

- Struggling for two days with the data recording, Genie found out that nested tree structure cannot be saved in FairRoot framework. Current data format from STConverter is nested tree structure like
   - STRawEvent = TNamed -> TClonesArray -> STPad
   - STEvent = TNamed -> TClonesArray -> STHit, STTrack
   
   So, I need to restructure all the data formats....

- For the data structures to be made later, please consider this aspect.