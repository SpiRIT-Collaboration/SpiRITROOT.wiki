***

* Checklist
   1. Creating a new folder? -> 1st section
   1. **CMakeLists.txt** exists in the folder? -> 2nd section
   1. **STXXXXLinkDef.h** exists in the folder? -> 3rd section
   1. Adding new class in the existing folder? -> 4th section

***

### Creating a new folder

1. Create a folder using **mkdir** in **SPiRIT** folder. All the newly added folders should be located in **SPiRIT**.
1. Open **CMakeLists.txt** in **SPiRIT** folder.
1. Add a new line with the new folder name. <br> `add_subdirectory(NEW_FOLDER_NAME)`
1. Continue to the following two sections.

### Adding CMakeLists.txt in the new folder

1. Copy **CMakeLists.txt** from **SPiRIT/dummies** folder to yours.
1. Open **CMakeLists.txt** and read the comments and follow those.

### Adding STXXXXLinkDef.h in the new folder

1. Copy **STDummyLinkDef.h** from **SPiRIT/dummies** folder to yours.
1. Open **STDummyLinkDef.h** and follow the comments.
1. Change **STDummyLinkDef.h** to **ST**_YOURLIBRARYNAME_**LinkDef.h**.

### Adding new classes in the existing folder

1. New source files must have **cc** for their extension.
1. New header files must have **hh** for their extension.
1. Add the source files to **CMakeLists.txt** in the folder of interest following to the comments.
1. Add the class names to **ST**_LIBRARYNAME_**LinkDef.hh** in the folder of interest following to the comments.