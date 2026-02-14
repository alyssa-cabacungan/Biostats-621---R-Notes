
#R Notes 4 Part 2

library(tidyverse)
setwd("/Users/alyssa/Desktop/Biostats 1/R Notes 4")

#dpois(x, m) will give P(X = x), the prob observing x outcomes distributed as Poisson with mean m
#ppois(x, m) will give P(X <= x), the prob observing x or fewer events when m are expected
# 1 - ppois(x, m) will give  P(X > x) = 1 - P(X <= x), the prob observing more than x events when m are expected


#prob of observing exactly 3 events when 10 are expected
dpois(3, 10)

#prob of observing 3 or fewer events when 10 are expected
ppois(3, 10)

n = 25 #25 women who are 40 yrs old who are having babies
x = 0:n #there are 25 trials (babies); this generates possible outcomes of {1, 2, 3, ... 25} - 26 total

#generates prob P(X = x) for each possible outcome
iprob = dpois (x, 0.25)

#generates cumulative prob P(X <= x) for each possible outcome
cprob = 1 - ppois(x, 0.25)

#we haev now dfeinded all the probs needed
cbind(x, n, iprob, qprob, cprob)
