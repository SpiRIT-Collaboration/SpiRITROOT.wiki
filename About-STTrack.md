# STTrack and STTrackCandidate

When track is found, GENFIT will assume the particle to be one of
+ electron (11)
+ pi+ (211)
+ pi- (-211)
+ proton (2212)
+ deutron (1000010020)
+ triton (1000010030)
+ alpha (1000020040)
+ He3 (1000020030)

where number in the braket is the Particle Data Group(PDG) code.
The p-value (by Chi2/NDF) will be compared among the fit to choose the most probable PID. STTrack will be set by most probable PID fit information. Track fitting result for all PID will be contained in Track Candidate Array of STTrack in form of STTrackCandidate.

### PID and mass
+ **Parameters**: fPID, fMass
+ **Getter**: Int_t GetPID(), Double_t GetMass()

PID of the most probable particle determined by GENFIT. Mass come from PID.

### Track Candidate Array (only in STTrack)
+ **Parameter**: fTrackCandidateArray
+ **Getter**: std::vector<STTrackCandidate *> GetTrackCandidateArray

Contain information of track fitting with all PID assumption. If the fitting fails with such PID, they will not be in the array.

### Parent-ID (only in STTrack)
+ **Parameter**: fParentID
+ **Getter**: Int_t GetParentID()

If ParentID is 0, the track is from the reaction vertex. The reaction vertex can be found in STVertex.
If track is from the reaction vertex, the track momentum and track vertex is set.

### Charge
+ **Parameter**: fCharge
+ **Getter**: Double_t GetCharge()

Value of the charge is either -1, 1 or 0(if not determined). Charge of the particle is defined in the track finding stage. The track will be determined if it is going out as clock wise or anti-clock wise from the pre-found vertex in track finding stage. If the track is going out clock wise from the vertex, charge is set to 1. If it is anti-clockwise, charge is set to -1.

### Track Vertex (mm)
+ **Parameters**: fVx, fVy, fVz
+ **Getter**: TVector3 GetVertex()

Track vertex gives the point of closest approach(POCA) to the reaction vertex. This is calculated from extrapolation of GENFIT track representation to the reaction vertex.

### Track Momentum (MeV/c)
+ **Parameters**: fPx, fPy, fPz
+ **Getter**:
  - TVector3 GetMomentum(): momentum victor
  - Double_t GetP(): momentum value
  - Double_t GetPt(): transversal (xy plane) momentum value

If track is from the reaction vertex, the track momentum becomes momentum at track vertex.
If it is not from the reaction vertex, track momentum becomes momentum at the (either one of) end of track.

### Target Plane Vertex (sorry about the naming)
+ **Parameters**: fBeamVx, fBeamVy, fBeamVz
+ **Getter**: TVector3 GetTargetPlaneVertex()

Target plane vertex gives the extrapolation point on the target plane defined by 
+ reference point(0, -21.33, -0.89)
+ normal vector(0, 0, 1)

If extrapolation is not possible, the values are set to (-99999, -99999, -99999).

### Target Plane Momentum (sorry about the naming)
+ **Parameters**: fBeamMomx, fBeamMomy, fBeamMomz
+ **Getter**: TVector3 GetTargetPlaneMomentum()

If target plane vertex is set, momentum is set to momentum at target plane vertex position. If not, the values are set to (-99999, -99999, -99999)

### Kyoto Left Hit
+ **Parameters**: fKyotoLx, fKyotoLy, fKyotoLz
+ **Getter**: TVector3 GetKyotoLHit()

Kyoto left hit gives the extrapolation point on the koto left plane defined by
+ reference point(75.8, -21.33, 84.5);
+ normal vector(-1, 0, 0)

If extrapolation is not possible, the values are set to (-99999, -99999, -99999).

### Kyoto Right Hit
+ **Parameters**: fKyotoRx, fKyotoRy, fKyotoRz
+ **Getter**: TVector3 GetKyotoRHit()

Kyoto right hit gives the extrapolation point on the koto right plane defined by
+ reference point(-75.8, -21.33, 84.5)
+ normal vector(1, 0, 0)

If extrapolation is not possible, the values are set to (-99999, -99999, -99999).

### Katana Hit
+ **Parameters**: fKatanax, fKatanay, fKatanaz
+ **Getter**: TVector3 GetKatanaHit()

Katana hit gives the extrapolation point on the Katana plane defined by
+ reference point(-20, -21.33, 186.7)
+ normal vector(0, 0, -1)

If extrapolation is not possible, the values are set to (-99999, -99999, -99999).

### dE/dx and Track Length
+ **Parameter**: fdEdxArray, fTrackLength
+ **Getter**:
  - std::vector<Double_t> GetdEdxArray()
  - GetdEdxWithCut(Double_t low, Double_t high)
  - Double_t GetTrackLength()

There are two types of clusters: stable and unstable clusters. Unstable clusters marks each end of piece of track, and stable clusters are in between two unstable clusters. Each stable clusters will make dE/dx point. dE is chosen to be charge(sum of hit ADC values forming cluster) of the cluster and dx is the distance between 1)half point between current cluster and previous cluster, and 2)half point between current cluster and next cluster. These dE/dx points are stored in STTrack as vector array.

GetdEdxWithCut(low, high) will automatically cut out low and high portion among the dE/dx points and return the average of survived points. 

For example let's assume we have 10 dE/dx points: {2, 3, 9, 4, 10, 5, 8, 7, 1, 6}.
GetdEdxWithCut(0.1, 0.7) will cut out low 10 x 0.1 (= 1) value points which is {1} and high 1 - (10 x 0.7) (= 3) value points which are {8, 9, 10} and return average of {2, 3, 4, 5, 6, 7} which is 4.5.

Track Length is sum of dx from stable clusters.