
#R notes Part 2

library(tidyverse)
setwd("/Users/alyssa/Desktop/Biostats 1/R Notes 3")
phila621 = read_csv("phila621.csv")

head(phila621)

phila1974 = filter(phila621, year == 1974)
summary(phila1974$deaths)
sd(phila1974$deaths)
quantile(phila1974$deaths, c(0.01, 0.05, 0.1, 0.25, 0.5, 0.75, 0.9, 0.95, 0.99))

qplot(deaths, data = phila1974, geom = "histogram") #graphing the number of daily deaths in Philly 1974 as a histogram

qplot(deaths, data = phila1974, geom = "histogram", bins = 12, xlab = "Total daily deaths", ylab = "Relative frequency") 
#changing the deaths in one of 12 bins and adding labels

qplot(deaths, data = phila1974, geom = "histogram", bins = 6, xlab = "Total daily deaths", ylab = "Relative frequency")
#changing the bin number to 6

qplot(deaths, data = phila1974, geom = "histogram", breaks = c(25, 35, 45, 55, 65, 75, 85), xlab = "Total daily deaths", ylab = "Relative frequency")
#changing the bins manually into one of 7 breaks due to the range of observed data

#creating six x 10 unit groups for number of deaths
grp = cut(phila1974$deaths, c(25, 35, 45, 55, 65, 75, 85), right = FALSE)
table(grp)

#creating a frequency table
freq = table(grp)
perc = prop.table(table(grp))
cumPerc = cumsum(prop.table(table(grp)))
cbind(freq, perc, cumPerc)

sum(table(grp)) #totals all observations in the table

#ecdf() commamd creates the empirical cumulative distribution function of deaths
deaths.ecdf = ecdf(phila1974$deaths)

#dot plot
qplot(deaths, deaths.ecdf(deaths), data = phila1974, geom = "point") 
#line plot
qplot(deaths, deaths.ecdf(deaths), data = phila1974, geom = "line", xlab = "Total daily deaths", ylab = "EXDF of deaths") #line plot 

#connecting dot plot with line
qplot(deaths, deaths.ecdf(deaths), data = phila1974, geom = "point") + geom_line(aes(deaths, deaths.ecdf(deaths)), data = phila1974)

#connected dot plot with labels
qplot(deaths, deaths.ecdf(deaths), data = phila1974, geom = "point", xlab = "Total daily deaths", ylab = "Relative frequency") + geom_line(aes(deaths, deaths.ecdf(deaths)), data = phila1974)
