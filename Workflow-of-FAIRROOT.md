FAIRROOT is a task-based system.

Each task derived from **FairTask** class, which also is subclass of **TTask** in ROOT package.
When we create a new task, there're three basic methods that should be implemented by user: Init(), Exec(), SetParContainers().

As far as Genie looked for

1. **Init()** method in **FairRun** or **FairRunAna** is called by user macro.

1. All the **SerParContainers()** and **Init()** methods added into the **FairRun** or **FairRunAna**  instance are called.

1. **Exec()** methods are called by added order of each task.