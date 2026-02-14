
#R notes 10

setwd("/Users/alyssa/Desktop/Biostats 1/R Notes 10")
library(tidyverse)
library(ggplot2)
library(dplyr) 
library(BSDA)

#part 1

#tsum.test requires sample size (n.x), calculated sample mean (mean.x), calculated sample strd dev (s.x), 
#and the hypothesized value of the pop mean mu

tsum.test(mean.x = 2500, s.x = 900, n.x = 10, mu = 3000)
#the default is to calculate a two sides test and provide a 95% CI


#99% confidence interval 
tsum.test(mean.x = 2500, s.x = 900, n.x = 10, mu = 3000, conf.level = 0.99)
#the interval is larger than the 95% ci 



#90% confidence interval
tsum.test(mean.x = 2500, s.x = 900, n.x = 10, mu = 3000, conf.level = 0.90)
#interval is smaller than the 95% ci


#look at a one-sided t test in either direction by using the alternative option

#testing Ha: mean > 3000
tsum.test(mean.x = 2500, s.x = 900, n.x = 10, mu = 3000, alternative = "greater")



#testing Ha: mean < 3000
tsum.test(mean.x = 2500, s.x = 900, n.x = 10, mu = 3000, alternative = "less")





#part 2

phil1980 = read_csv("phil1980.csv")

#Parsed with column specification:
cols (
  month = col_integer(),
  day = col_integer(),
  year = col_integer(), 
  date = col_character(),
  days = col_integer(), 
  deaths = col_double(), 
  tsp = col_double(), 
  temp = col_double()
)


#calculate the sample mean of deaths per day
summary(phil1980$deaths)
#47.89


#test the hypothesis that the true pop mean number of deaths per day = 45
t.test(x = phil1980$deaths, mu = 45)
#One Sample t-test
#t = 6.0692, df = 365, p-value = 3.222e-09
#alternative hypothesis: true mean is not equal to 45
#95 percent confidence interval:
#  46.95594 48.83095
#sample estimates:
#  mean of x 
# 47.89344 


#test the hypothesis that the true pop mean number of deaths per day = 47
t.test(x = phil1980$deaths, mu = 47)
#t = 1.8741, df = 365, p-value = 0.06172
#alternative hypothesis: true mean is not equal to 47
#95 percent confidence interval:
# 46.95594 48.83095
#sample estimates:
#  mean of x 
# 47.89344 



#calculate the confidence interval at something other than 95% using the conf.level option
t.test(x = phil1980$deaths, mu = 47, conf.level = 0.99)
#One Sample t-test
#data:  phil1980$deaths
#t = 1.8741, df = 365, p-value = 0.06172
#alternative hypothesis: true mean is not equal to 47
#99 percent confidence interval:
 # 46.65898 49.12790
#sample estimates:
#  mean of x 
#47.89344 




#look at a one sided t-test in either direction using the alternative option 
t.test(x = phil1980$deaths, mu = 47, alternative = "greater")
#One Sample t-test

#data:  phil1980$deaths
#t = 1.8741, df = 365, p-value = 0.03086
#alternative hypothesis: true mean is greater than 47
#95 percent confidence interval:
#  47.10727      Inf
#sample estimates:
#  mean of x 
#47.89344 




#part 3
#you can calculate the prob of t-dist using pt(x, df)
#this gives the loewr prob of a t-dist with df degrees of freedom or P(t < x)

#for a two-sided test, you need P(t < -t0) + P(t > t0). 
#So you should plug in a negative value then double it to get the two-sided p-value


#also see lecture notes for this example
#birth weights in infants in sample n = 10 where the calculated t-stat = -1.76 w/ 9 degrees of freedom
2*pt(-1.67, 9)
#0.1292584


#no of deaths in Philadelphia in a sample size n = 366 with the calc'ed t-stat = 100.46 with 365 df
2*pt(-100.46, 365) #should be approx zero
#5.049111e-268


























