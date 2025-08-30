#Load the package
install.packages("recommenderlab")
library(recommenderlab)

#Load the data
data("MovieLense")

#Look at the data structure
str(MovieLense)
slotNames(MovieLense)
str(as(MovieLense, "data.frame"))

#Examine a few records
head(as(MovieLense, "data.frame"))

#Check out the available Recommender algorithms
recommenderRegistry$get_entries(dataTye = "realRatingMatrix")

#Collaborative Filtering
#Create an evaluation scheme by splitting the data and specifying other parameters
evls <- evaluationScheme(MovieLense, method = "split", train = 0.9, given = 12)
evls

trg <- getData(evls, "train")
trg

test_known <- getData(evls, "known")
test_known

test_unknown <- getData(evls, "unknown")
test_unknown

#Create UBCF recommender model with the training data
rcmnd_ub <- Recommender(trg, "UBCF")

#Create prediction for test users
pred_ub <- predict(rcmnd_ub, test_known, type = 'ratings')
pred_ub

#Evaluate model accuracy for unknown set of test users
acc_ub <- calcPredictionAccuracy(pred_ub, test_unknown)
as(acc_ub, "matrix")

#Compare the results
as(test_unknown, "matrix")[1:8, 1:5]
as(pred_ub, "matrix")[1:8, 1:5]

#Repeat the process with IBCF model
rcmnd_ib <- Recommender(trg, "IBCF")
pred_ib <- predict(rcmnd_ib, test_known, type = 'ratings')
pred_ib
acc_ib <- calcPredictionAccuracy(pred_ib, test_unknown)
acc <- rbind(UBCF = acc_ub, IBCF = acc_ib)
acc

#Get the top recommendations
pred_ub_top <- predict(rcmnd_ub, test_known)
pred_ub_top

movies <- as(pred_ub_top, "list")
movies[1]




