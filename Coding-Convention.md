1. **Please use ROOT data type like**
   * **Int_t, Double_t**, etc.

   not the native C type like int, double, etc.

   Currently we're working on the same system. But for the future we might use each other's machine. At that time, this is a very rare case, the result might change because types are handled in different way in each system. In order to prevent this from happening, therefore, please use all the data types defined in ROOT.

1. All the newly added classes in SpiRITROOT framework must start with **ST**.
   * ex) <strong>ST</strong>DecoderTask.cc, <strong>ST</strong>PSATask.cc

1. All the newly added source files must have **cc** for their extension.
   * ex) STDecoderTask.**cc**, STPSATask.**cc**

1. All the newly added header files must have **hh** for their extension.
   * ex) STDecoderTask.**hh**, STPSATask.**hh**

1. Please leave comments in the code following Doxygen rules so that it can be shown in the class reference.
   * Just reading the page below will be enough for start.
   * http://www.stack.nl/~dimitri/doxygen/manual/docblocks.html

1. Let's use Taligent's conventions for naming member variables and member functions.
   * http://root.cern.ch/TaligentDocs/TaligentOnline/DocumentRoot/1.0/Docs/books/WM/WM_63.html#HEADING77

1. If you need some more, please add here.