
#R Notes Class 2.2
library(tidyverse)
setwd("/Users/alyssa/Desktop/Biostats 1/R Notes 2")

choltype = read_csv("choltype.csv")
cols(
  type = col_integer(), 
  chol = col_integer()
)

view(choltype)

head(choltype) #shows the first few rows/columns of the dataset in the console 

choltype.grouped = group_by(choltype, type) #first grouping the table by the variable type
summarize(choltype.grouped, mean = mean(chol), sd=sd(chol), min = min(chol), med = median(chol), max = max(chol)) #compute the summary statistics


summarize(choltype.grouped, min = min(chol), q1 = quantile(chol, 0.25), med = median(chol), q3 = quantile(chol, 0.75), max = max(chol))


choltype.sorted = arrange(choltype, chol) #sorting data by cholesterol level (smallest > largest)
view(choltype.sorted)


choltype.sorted = arrange(choltype, type, chol) #sorting by type first then by cholesterol level
view(choltype.sorted)

choltype.2 = filter(choltype, type == 2) #stem & leaf for the chol variable by type
#using == to designate the type group that we want 
stem(choltype.2$chol) 
#the value choltyp.1 before the $ tells us which data set to use
#the value after the $ tells us which variable in that dataset to plot


freq = table(choltype.1$chol)
perc = prop.table(table(choltype.1$chol))
cumPerc = cumsum(prop.table(table(choltype.1$chol)))
cbind(freq, perc, cumPerc)

freq = table(choltype.2$chol)
perc = prop.table(table(choltype.2$chol))
cumPerc = cumsum(prop.table(table(choltype.2$chol)))
cbind(freq, perc, cumPerc)

boxplot(chol ~ type, data = choltype) #creates side-by-side boxplots of cholesterol values for the two types
boxplot(chol ~ type, data = choltype, main = "Boxplot of MHP Ages", ylab = "Age (in years)", names = c("Type 1", "Type 2"))
