
#R Notes Class 2.1

library(tidyverse)
setwd("/Users/alyssa/Desktop/Biostats 1/R Notes 2")


age = c(28,27,31,40,35,35,42,43,52,50)
sort(age)
age2 = sort(age)

table(age) #tells you how many counts (frequency) of each element are in a table
prop.table(table(age)) #similar to table function, but converts it all into proportions/percentages

cumsum(prop.table(table(age))) #calculates the cumulative percentages of the counts/frequency of each element

freq = table(age)
perc = prop.table(table(age))
cumPerc = cumsum(prop.table(table(age)))

cbind(freq, perc, cumPerc) #column bind > combines vectors/matrices by columns

summary(age)
mean(age); sd(age); var(age)

quantile(age) #NOT SPELLED AS QUARTILE

quantile(age, c(0.01, 0.05, 0.1, 0.25, 0.5, 0.75, 0.9, 0.95, 0.99)) #specifies which percentages should be returned

stem(age) #stem & leaf

boxplot(age)
boxplot(age, main = "Boxplot of MHP Ages", ylab = "Age (in years)") #main is chart title, ylab is y-axis title

agegp = cut(age, c(20, 30, 40, 50, 60)) #cuts the right-most value in the interval group (e.g., 21-30, 31-40, etc.)
agegp
table(agegp)

agegp = cut(age, c(20, 30, 40, 50, 60), right = FALSE) #specifying to choose the left-most value of the group range
agegp

agegp = cut(age, c(20, 30, 40, 50, 60), right = FALSE, labels = c(1, 2, 3, 4)) #re-labeling the groups to be numerical rather than the interval value
agegp
table(agegp)
