
#R Notes 4 Part 1

library(tidyverse)
setwd("/Users/alyssa/Desktop/Biostats 1/R Notes 4")

#dbinom(x, n, p) will give P(X = x) or the prob of observing x successes out of n trials
#pbinom(x, n, p) will give P(X <= x) or the prob of observing x or few successes out of n trials
# 1 - pbinom(x, n, p) to get P(X > x) = 1 - P(X <= x)
# 1 - pbinom(x-1, n, p) to get P(X >= x) = 1 - P(X < x) = 1 - P(X <= x -1)


#prob of success of exactly 3 events in 10 trials where the prob of success on a single trial is 0.5
dbinom(3, 10, 0.5)

#prob of 3 or more events in 10 trials where prob of success on a single trial is 0.5
1 - pbinom(3, 10, 0.5)

n = 3 #designating number of trials n is going to be 3 or 3 indviduals 
x = 0:n #generates four possible outcomes of these trials {0, 1, 2, 3}

#defined the possible combinations of outcomes and trials
cbind(x, n)

#generates prob P(X = x) for each possible outcome
is_prob = dbinom(x, n, 0.9)

#generates cumulative prob, P(X <= x), for each possible outcome
qprob = pbinom(x, n, 0.9)

#generates upper tail probs, P(X > x) for each possible outcome
cprob = 1 - pbinom(x, n, 0.9)

#we have now defined P(X = x), P(X <= x), P(X > x) 
cbind(x, n, iprob, qprob, cprob)


n = 10 #10 trials
x = 0:n #generates 11 possible outcomes for trials {0, 1, 2, ..., 10}

#defined the possible combinations of outcomes and trials
cbind(x, n)

#generates prob P(X = x) for each possible outcome 
iprob = dbinom(x, n, 0.1)

#generates cumulative prob P(X <= x) for each possible outcome
qprob = pbinom(x, n, 0.1)

#generaties upper tail prob P(X > x for each possible outcome)
cprob = 1 - pbinom(x, n, 0.1)

#we have now defined P(X = x), P(X <= x), P(X > x) 
cbind(x, n, iprob, qprob, cprob)



#SEP
#10 people, what is the prob that 8 are successes; prob of success = 0.78
n = 10 #10 trials
x = 0:n #generates 11 possible outcomes for trials {0, 1, 2, ..., 10}

#defined the possible combinations of outcomes and trials
cbind(x, n)

#generates prob P(X = x) for each possible outcome 
iprob = dbinom(x, n, 0.78)

#generates cumulative prob P(X <= x) for each possible outcome
qprob = pbinom(x, n, 0.78)

#generaties upper tail prob P(X > x for each possible outcome)
cprob = 1 - pbinom(x, n, 0.78)

#we have now defined P(X = x), P(X <= x), P(X > x) 
cbind(x, n, iprob, qprob, cprob)