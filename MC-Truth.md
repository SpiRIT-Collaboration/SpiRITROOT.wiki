# General

## STMCTruthTask
_STMCTruthTask_ compare and match MC and reconstructed tracks. It simply compare the momentum direction(unit) vector of MC and reco by inner product. In each iteration it checks among the all combination of MC and reco, if the inner product value is smaller than {.001, .002, .003, .004, .006, .008, .01, .015, .02, .03, .04, 06, .08, .1} and set as matched if it is. The data is saved in format of _STMCRecoMatching_.

## STMCRecoMatching
_STMCRecoMatching_ is format of out put from _STMCTruthTask_. Each one of _STMCRecoMatching_ will have MC and reco IDs if they are matched. Only one of ID will be set if they are not matched.

### Matching Status
+ **Parameter**: fStatus (enum STMatchingStatus { kNotSet, kMatch, kNotFound, kFake })
+ **Getter**:
  - bool IsMatched()
  - bool IsNotFound()
  - bool IsFake()
If the status is Matched, the MC track and reco track is matched. Both MC and reco information is set.
If status is NotFound, MC track is not matched with any reco tracks. Only the MC information is set.
If status is Fake, Reco track is fake track (or might be secondary track). Only the reco information is set.