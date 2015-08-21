Aim of Riemann tracking is to group clusters in to individual tracks. Main fitting will be done in GENFIT task. 

The name "Riemann" is from Riemann sphere where plane fitting is done for circle fit. Advantage of Riemann sphere plane fitting is that it's calculation is done analytically, performing much faster fitting than iteration based fitting.

Riemann tracking is performed in 2 big steps. **Building tracklets** and **merging tracklets** in to track. In each steps, we have to merge clusters into tracklet or merge two tracklets into one. Every time we try to do this, the **correlators** are called and decides whether it is appropriate to merge them. For correlating job the track parameter are compared. One of the most important parameter is tracklet fitted parameter. For instance tracklet momentum should not change dramatically when two tracklets are merged. Therefore every time tracklets are defined (whether by it is newly created or merged) **fitting** has to be done, fast.

###Building Tracklets

- Step
  1. Sort clusters in **y** **r** and **Φ** each time building is started.
  2. Loop over sorted clusters and compare with tracklets.
  3. Correlators are used each time clusters and tracklets are compared.
  4. If correlator is satisfied, cluster is merged into tracklet. If not satisfied, new tracklet is created.

#####List of correlators



###Merging Tracklets
###Tracklet Fitting