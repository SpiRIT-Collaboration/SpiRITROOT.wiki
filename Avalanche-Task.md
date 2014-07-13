# Avalanche Task

* Calculate gain in wire plane for each electron
* Output is STAvalanche

## Steps
1. Get all drifted electrons.
1. for each electron, get gain from gas parameter - **But this process should be rewritten once garfield simulation is done**
1. Store avalanche as STAvalanche.

## Parameters called from STDigiPar
1. gain factor

## To add list
- Many changes will be made once garfield simulation is done

## STDriftedElectron Info
| Parameter                             | Unit       |
|:-------------------------------------:|:----------:|
| x-position                            | cm         |
| z-position                            | cm         |
| Time (MC generated time + drift time) | ns         |
| gain                                  | -          |