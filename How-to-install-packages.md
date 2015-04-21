## VPN Alternative

If your connectivity to RIKEN over VPN is very very slow so that you're unable to work over it, please try to use VirtualBox with Scientific Linux 6.1. (the version installed in RIKEN server)
   * Virtual Box
      * https://www.virtualbox.org/wiki/Downloads
   * Scientific Linux 6.1 (64bit)
      * http://ftp1.scientificlinux.org/linux/scientific/6.1/x86_64/iso/
      * I recommend everything version of ISO. It's quite big in size but it will reduce your frustrations.

## Extra Packages
These were a few extra packages that were required to be installed (on top of the everything iso) in order to install the full FairSoft.
   * expat-devel
   * libXpm-devel
   * libXmu-devel

There may have been one other. If you attempt to install FairSoft without installing these packages it will give you an error saying that you need to do so.

The everything iso seems to want to install (and update) an older version of cmake than is used in the FairSoft install. In order to install FairSoft you need to update it by doing the following.
   1. Download the latest version of cmake (2.8.12.2 worked for Mike's install).
   2. Unpack the tar file that you downloaded.
   3. Install the ncurses-devel package
   4. Enter the cmake directory that you unpacked.
   5. Configure cmake
      * ./configure --prefix=/usr/local
   6. Make and Make install
      * make; make install

If you're using Scientific Linux 6.x, you have to install **devtoolset-3** to use gcc 4.9.1 which supports C++11. To do that, you must have root access permission.
   1. Login to root
   2. Download repository information for devtoolset-2 into /etc/yum.repos.d/
      * wget -O /etc/yum.repos.d/slc6-devtoolset.repo http://linuxsoft.cern.ch/cern/devtoolset/slc6-devtoolset.repo /etc/yum.repos.d/
   3. Install devtoolset-2
      * yum install devtoolset-2
   4. Load environmental variables by typing below everytime you login to the computer or add the line in .bashrc
      * source /opt/rh/devtoolset-2/enable

If you're using OS X with Yosemite, the prerequisite is following
   * Xcode
   * CMake
   * gfortran
   * pkg-config
   * clang-omp (for later use)

After installing Xcode for the first time, you have to install command line tools by typing below in terminal.
   * sudo xcode-select --install

## FairSoft
   (A quick note about the installation of ROOT. At different times Mike has been unable to download the ROOT source code tarball from the CERN website. This installation attempts to do this as part of its automatic installation process. If it gets stuck in a loop you will need to manually download the root_v5.34.13.source.tar.gz file and move it to the fairsoft.source/tools/ directory. Once the tarball is there, the installation can proceed like normal.)
   1. Clone FairSoft package repository from GitHub.
      * git clone https://**YOURGITHUBID**@github.com/SpiRIT-Collaboration/FairSoft.dec14.git fairsoft.source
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

        export SIMPATH=/TYPE/YOUR/INSTALLATION/DIRECTORY
        export PATH=$PATH:$SIMPATH/bin
        export MANPATH=$MANPATH:$SIMPATH/share
        export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:$SIMPATH/lib
        source $SIMPATH/bin/thisroot.sh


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