
#R Notes 5

setwd("/Users/alyssa/Desktop/Biostats 1/R Notes 5")
library(tidyverse)
library(dplyr)


#pnorm(z) gives the lower prob of a strdized normal dist. i.e. P(Z<z) or P(Z<= z)
# 1 - pnorm(z) gives the prob of observing p(Z > z) which is = to P(Z >= z)
#pnorm(x, m, s) gives the lower prob of a normal dist with mean m and strd dev s -> P(X < x) where X is Normal(mean = m, sd = s)
# 1 - pnorm(x, m, s) will give the prob of observing p(X > x) where X is Normal(mean = m, sd = s)

#example from the lecture: birthweights of infants in a population in which the mean = 3000 g and sd = 1000 g

#to calculate the prob of an infant weighting more than 5000 g -> P(X > 5000) = 1 - P(X < 5000)
1 - pnorm(5000, 3000, 1000) # = 0.02275013

#another way to do this would be to first write this in terms of the strd normal dist ->
#P(X > 5000) = P(Z > (5000-3000)/1000) = P(Z > 2) = 1 - P(Z < 2)
1 - pnorm(2) # = 0.02275013


#calc the prob of an infant weighing less than 3500 g -> P(X < 3500)
pnorm(3500, 3000, 1000) # = 0.6914625

#another way to do this would be to first write this in terms of the strd normal dist -> 
#P(X <3500) = P(Z < (3500 - 3000)/1000) = P(Z < 0.5)
pnorm(0.5) # = 0.6914625


#calculate the prob of an infant weighting between 2500 and 4000 g -> P(2500 < X< 4000) = P(X < 4000) - P(X < 2500)
pnorm(4000, 3000, 1000) - pnorm(2500, 3000, 1000) # = 0.5328072

#another way to fo this would be to write this in terms of the strd normal dist. -> 
#P((2500-3000)/1000 < Z < (4000-3000)/1000) = P(-0.5 < Z < 1) = P(Z<1) - P(Z<-0.5)
pnorm(1) - pnorm(-0.5) # = 0.5328072
