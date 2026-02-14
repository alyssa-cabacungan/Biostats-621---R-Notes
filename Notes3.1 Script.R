
#R Notes 3 Part 1

library(tidyverse)
setwd("/Users/alyssa/Desktop/Biostats 1/R Notes 3")
old621 = read_csv("oldclass621.csv")

head(old621)

table(old621$sex, old621$exintens)
CT = table(old621$sex, old621$exintens)
addmargins(CT) #adds the sum margins to table
prop.table(CT, margin = 2) #returns table with percentages in columns for each of the categories of exercise
prop.table(CT, margin = 1) #returns table with percentages in rows for each of the categories of sex

