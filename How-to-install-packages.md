## VPN Alternative

If your connectivity to RIKEN over VPN is very very slow so that you're unable to work over it, please try to use VirtualBox with Scientific Linux 6.1. (the version installed in RIKEN server)
   * Virtual Box
      * https://www.virtualbox.org/wiki/Downloads
   * Scientific Linux 6.1 (64bit)
      * http://ftp1.scientificlinux.org/linux/scientific/6.1/x86_64/iso/
      * I recommend everything version of ISO. It's quite big in size but it will reduce your frustrations.

## Extra Packages
### Redhat (Scientific Linux, fedora, CentOS)
These were a few extra packages that were required to be installed (on top of the everything iso) in order to install the full FairSoft.
   * CMake
   * expat-devel
   * libXpm-devel
   * libXmu-devel
   * autoconf
   * automake
   * libtool
   * pkg-config
   * libxml2-dev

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

If you're using Scientific Linux 6.x, you have to install **devtoolset-2** to use gcc 4.8.2 which supports C++11 and **scl6** to install python 2.7 for python binding. To do that, you must have root access permission.
   1. Login to root
   2. Download repository information for devtoolset-2 and scl6 into /etc/yum.repos.d/
      * wget -O http://linuxsoft.cern.ch/cern/devtoolset/slc6-devtoolset.repo /etc/yum.repos.d/
      * wget -O http://linuxsoft.cern.ch/cern/scl/slc6-scl.repo /etc/yum.repos.d/
   3. Install devtoolset-2 and python2.7
      * yum install devtoolset-2
      * yum install python27
   4. Load environmental variables by typing below everytime you login to the computer or add the line in .bashrc
      * source /opt/rh/devtoolset-2/tenable
      * source /opt/rh/python27/enable

In case of CentOS only repository information is different.
   1. For gcc 4.8.2,
      * wget http://people.centos.org/tru/devtools-2/devtools-2.repo -O /etc/yum.repos.d/devtools-2.repo
   2. For python 2.7,
      * yum install centos-release-SCL


### Ubuntu (14.04.03 or later)
   * cmake
   * libexpat1-dev
   * libxpm-dev
   * libxmu-dev
   * git
   * libgl1-mesa-dev
   * libcurl4-openssl-dev
   * gfortran
   * libxft-dev
   * libglu1-mesa-dev
   * subversion
   * python-dev
   * libbz2-dev
   * libxml2-dev

The installation process takes up a lot of memory space. If your machine has less than 16 GB of memory, it is recommended that you replace "ld" with "gold" using the following commands,

       update-alternatives --install "/usr/bin/ld" "ld" "/usr/bin/ld.gold" 20
       update-alternatives --install "/usr/bin/ld" "ld" "/usr/bin/ld.bfd" 10
       update-alternatives --config ld

### OSX (Yosemite or later)
The prerequisite is following:
   * Xcode
   * CMake
   * gfortran
   * pkg-config
   * clang-omp (not required yet, just for later use)
   * automake, autoconf, libtool

It is recommended to install those packages using [Homebrew](http://brew.sh). **If you're using both MacPort and Homebrew on your Mac, it might cause compilation error.** 

After installing Xcode for the first time, you have to install the command line tools by typing the below in terminal.
   * sudo xcode-select --install

## FairSoft
   (A quick note about the installation of ROOT. At different times Mike has been unable to download the ROOT source code tarball from the CERN website. This installation attempts to do this as part of its automatic installation process. If it gets stuck in a loop you will need to manually download the root_v5.34.25.source.tar.gz file and move it to the fairsoft.source/tools/ directory. Once the tarball is there, the installation can proceed like normal.)
   1. Clone FairSoft package repository from GitHub.
      * git clone https://**YOURGITHUBID**@github.com/SpiRIT-Collaboration/FairSoft.git fairsoft.source
   1. Go into **fairsoft.source** directory.
      * cd FairSoft.source
   1. We're going to use **spirit** version of FairSoft. Don't do anything. **spirit** branch is default. You can check the current branch with status command.
      * git status
   1. Inside the **fairsoft.source** folder, there’s **configure.sh** file in it. Run it.
      * ./configure.sh
   1. Then, it shows a menu to choose the environment of machine you’re using. Below are the options I selected.
      * Compiler selection
         * for Linux or Mac before Yosemite: 1 -> Enter [ 1) GCC (Linux, older versions of Mac OSX) ]
         * for Mac after Yosemite: 5 -> Enter [ 5) Clang (Mac OSX) ]
      * 3 -> Enter \[ 3) Optimize ] (Debug information)
      * 2 -> Enter \[ 1) Yes ] (Question on ROOT version)
      * 1 -> Enter \[ 1) Yes ] (Simulation engine and event generator)
      * 2 -> Enter \[ 2) Internet ] (GEANT4 data file)
      * 1 -> Enter \[ 1) Yes ] (Python binding)
      * **/ENTER/YOUR/INSTALLATION/DIRECTORY** -> Enter [ Installation directory ]
      * 2 -> Enter \[ 2) Yes ] (Path confirmation)
   1. Adding the following lines in ~/.bashrc ( ~/.bash_profile for Mac ) will automatically load all that needed.
```
        export SIMPATH=/TYPE/YOUR/INSTALLATION/DIRECTORY
        export PATH=$PATH:$SIMPATH/bin
        export MANPATH=$MANPATH:$SIMPATH/share
        export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:$SIMPATH/lib
        source $SIMPATH/share/Geant4-10.1.0/geant4make/geant4make.sh
        source $SIMPATH/bin/thisroot.sh
```

## FairRoot
   1. Clone FairRoot package repository from GitHub.
      * git clone https://**YOURGITHUBID**@github.com/SpiRIT-Collaboration/FairRoot.git FairRoot.source
   1. Fetch v-15.07b tag from the repository.
      * git fetch origin tags/v-17.10b
   1. Checkout the latest version of v-17.10b
      * git checkout -b v-17.10b tags/v-17.10b
   1. Make a build directory inside **FairRoot.source** directory
      * cd FairRoot.source
      * mkdir build
   1. Go into the build directory and run cmake. Sometimes an error occurs saying that you're using different compiler from the compiler (cc or cxx or both) that you used for compiling FairSoft. In this case read the end of the log on screen carefully and set the same compiler when running cmake with the commands in the square brackets.
      * cmake .. -DCMAKE_INSTALL_PREFIX=$PWD/../../FairRoot [-DCMAKE_CXX_COMPILER=TYPEHERE] [-DCMAKE_C_COMPILER=TYPEHERE]
      * (Intel compiler related problem occurs in RICC. Comment out the lines 125-150 in cmake/modules/CheckCompiler.cmake)
   1. After done configuration with cmake, type make.
      * make -j
   1. If the make process ended without errors, install the libraries and headers.
      * make install
   1. Now you have the FairRoot folder in two directories up where you're current location. Add the following variable in ~/.bashrc ( ~/.bash_profile for Mac )
      
         export FAIRROOTPATH=/TYPE/YOUR/INSTALLATION/DIRECTORY/ENDIND/WITH/FairRoot


## SπRITROOT
   1. Clone SπRITROOT package repository from GitHub.
      ```console
      git clone https://**YOURGITHUBID**@github.com/SpiRIT-Collaboration/SpiRITROOT.git SpiRITROOT
      ```
   1. Make a build directory inside **SpiRITROOT** directory.
      ```console
      cd SpiRITROOT
      mkdir build
      ```
   1. Go into the build directory and run cmake. You may encounter the same compiler error as in FairRoot case. Apply the same method in that case. Please set the command in square parentheses if you have any error message related to the compiler. For example, in most cases for Linux, you should type ``g++`` in "``TYPEHERE``" placeholder.
      ```console
      cd build
      cmake ../ [-DCMAKE_CXX_COMPILER=TYPEHERE] [-DCMAKE_C_COMPILER=TYPEHERE]
      ``
   1. After done configuration with cmake, type make.
      ```console
      make -j4
      ```
      The `-j4` is optional; `4` means we want to make with four parallel processes.
   1. Source config.sh file in build folder.
      ```console
      source config.sh
      ```
   1. The last command will load all the environmental variables of SπRITROOT. If the compilation of the package will be done without an error, all the libraries are available in ROOT.