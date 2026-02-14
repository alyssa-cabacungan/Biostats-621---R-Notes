
#R Notes 11

setwd("/Users/alyssa/Desktop/Biostats 1/R Notes 11")
library(tidyverse)
library(ggplot2)
library(dplyr) 
library(BSDA)

#1 compare the placebo and treated groups

#define the necessary summary statistics
#change these numbers to match your problem
s.x = 848; s.y = 670
n.x = 73; n.y = 156
mean.x = 2526; mean.y = 2751


#do calculations needed for the variance ratio test
#you will NOT need to change this 
df.x = n.x - 1; df.y = n.y - 1
f = s.x^2/s.y^2
pval = 2*(1 - pf(abs(f), df.x, df.y))

cbind(f, df.x, df.y, pval)
#the p-value is 0.0158 so we would reject H0 that the standard devs/variances are the same 
#we then conclude that the population variances appear to be different


tsum.test(mean.x = 2526, mean.y = 2751, s.x = 848, s.y = 670, n.x = 73, n.y = 156, mu = 0)
#default is unequal population variances, which is what we calculated in the var ratio test
#default is also to calculate a two-sided test and provide a 95% CI

#can also ask for equal pop variences using th evar.equal option
tsum.test(mean.x=2526, mean.y=2751, s.x=848, s.y=670, n.x=73, n.y=156, mu=0, var.equal=TRUE)


#calculate a CI with a difference confidence level by using the conf.level option
tsum.test(mean.x = 2526, mean.y = 2751, s.x = 848, s.y = 670, n.x = 73, n.y = 156, mu = 0, conf.level = 0.99) #99% CI


#can also look at a one sided test in either direction using the alternative option 
#testing Ha: mean1 - mean2 > 0
tsum.test(mean.x = 2526, mean.y = 2751, s.x = 848, s.y = 670, n.x = 73, n.y = 156, mu = 0, alternative = "greater")
#concludes that the true diff in means is greater than 0 

#testing Ha: mean1 - mean2 < 0
tsum.test(mean.x = 2526, mean.y = 2751, s.x = 848, s.y = 670, n.x = 73, n.y = 156, mu = 0, alternative = "less")
#concludes that the true diff in means is less than 0 



#we can also test mean2 - mean1 by switching what we call x and y
tsum.test(mean.y = 2526, mean.x = 2751, s.y = 848, s.x = 670, n.y = 73, n.x = 156, mu = 0)
#still get that the true diff in means is not equal to 0






#2 using a full data set

#A paired t-test sbp for infants
day3 = c(65,71,78,81,63,69,69,78,74,66,77,64,77,73,77,74,94,78,82,65,81,72,88)
day4 = c(69,72,73,81,79,67,74,74,79,70,75,64,84,77,78,77,100,94,93,86,79,72,91)

cbind(day3, day4)
#the first infant has a sbp of 65 on day 3 and a sbp of 69 on day 4



#to test whether there is no difference in the paired measurements from a single pop
#use t.test command with paired = TRUE option 
t.test(x = day3, y = day4, mu = 0, paired = TRUE)
#test concludes that the sbp measurements are not independent and are inherently correlated for one infant from day 3 to day 4
#the t-stat (22 df) = -2.901 and p-value = 0.008286 so we reject the null hypothesis 
#conclude that the mean difference does not appear to be equal to 0 (Ha)

#just keep in mind the default is an unpaired test so you need to specify that they are paired 

#you can also create a new variable of the difference between day 3 and day 4 and perform a one-sample t-test 
diff = day3 - day4
t.test(diff, mu = 0)
#would get the same results as the above script



#B example from class notes: unpaired test
#there are two independent groups: n = 5 who were given drug & n = 5 who were given placebo 
drug = c(19,11,14,17,23)
placebo = c(22,18,17,19,25)

cbind(drug, placebo) #puts them into a table with each var as a column


#to test the hypotheseis of equal variances using a full dataset, you can use the vaar.test command
var.test(x = drug, y = placebo)
#p-value = 0.52441; variances are equal so we keep Ho that var are same

t.test(x = drug, y = placebo, var.equal = TRUE) #default is unpaired data
#find that the true diff in mean are not equal to 0; so reject Ho in favor of Ha that means are different


#ccomparison to a paired t-test 
#you are then asked to assume that these measurements are pre- and post-treatment scores on the same 5 individuals 
#(e.g., paired measurements)

t.test(x = drug, y = placebo, paired = TRUE)
#now p-value = 0.02146 so we reject the Ho that var are the same (accept Ha that var are different)

t.test(x = drug, y = placebo, paired = FALSE, var.equal = FALSE)
#now we get that the means of the two groups are the same 
#new p-value is 0.219 so we keep Ho and say that the two means are the same




















