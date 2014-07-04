## VPN Alternative

If your connectivity to RIKEN over VPN is very very slow so that you're unable to work over it, please try to use VirtualBox with Scientific Linux 6.1. (the version installed in RIKEN server)
   * Virtual Box
      * https://www.virtualbox.org/wiki/Downloads
   * Scientific Linux 6.1 (64bit)
      * http://ftp1.scientificlinux.org/linux/scientific/6.1/x86_64/iso/
      * I recommend everything version of ISO. It's quite big in size but it will reduce your frustrations.

## FairSoft
   1. Clone FairSoft package repository from GitHub.
      * git clone https://**YOURGITHUBID**@github.com/SpiRIT-Collaboration/FairSoft.git fairsoft.source
   1. Go into **fairsoft.source** directory.
      * cd fairsoft.source
   1. Inside the **fairsoft.source** folder, there’s **configure.sh** file in it. Run it.
      * ./configure.sh
   1. Then, it shows a menu to choose the environment of machine you’re using. Below are the options I selected.
      * 1 -> Enter [ 1) GCC (Linux, Solaris and Mac OSX) ]
      * 3 -> Enter [ 3) Optimize ]
      * 2 -> Enter [ 2) Internet ]
      * **/ENTER/YOUR/INSTALLATION/DIRECTORY** -> Enter [ Installation directory ]
      * 2 -> Enter [ 2) Yes ]
   1. Set the environment variable SIMPATH to the installation folder.
      * export SIMPATH=**/TYPE/YOUR/INSTALLATION/DIRECTORY**
   1. ROOT5.34.13 version compiled and installed in FairSoft. Load the environment file of the ROOT. It is located in **/TYPE/YOUR/INSTALLATION/DIRECTORY**/bin/.
      * source **/TYPE/YOUR/INSTALLATION/DIRECTORY**/bin/thisroot.sh
   1. Adding the following lines will automatically load all that needed.
   ```bash
export SIMPATH=/TYPE/YOUR/INSTALLATION/DIRECTORY
export PATH=$PATH:$SIMPATH/bin
export MANPATH=$MANPATH:$SIMPATH/share
export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:$SIMPATH/lib
source $SIMPATH/bin/thisroot.sh
   ```

## SπRITROOT
   1. Clone SπRITROOT package repository from GitHub.
      * git clone https://**YOURGITHUBID**@github.com/SpiRIT-Collaboration/SPiRITROOT.git SpiRITROOT
   1. Make a build directory inside **SpiRITROOT** directory.
      * cd SpiRITROOT
      * mkdir build
   1. Go into the build directory and run cmake.
      * cd build
      * cmake ../
   1. After done configuration with cmake, type make.
      * make
   1. Source config.sh file in build folder.
      * source config.sh
   1. The last command will load all the environmental variables of SπRITROOT. If the compilation of the package will be done without an error, all the libraries are available in ROOT.