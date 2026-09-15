# Matthew Tibbitts 9/14/26
# Chapter 2 Exercises

# 2.1 Suppose you roll a fair six-sided die six times. Write R code to approximate the probability that each number comes up exactly once.
nloop = 10000 # experiments
prob = 0 # count successes

for (iloop in 1:nloop){
    x = sample(1:6, 6, replace=TRUE) # rolls dice 6 times
    if (length(unique(x)) == 6) # check all nums are present
        prob = prob + 1 # increment counter
}
print(prob/nloop) # calculate probability = 0.0181 

# 2.2 What is the probability of a "Full House" when five dice are folled? 3 of one number and 2 of another number.
prob = 0 # reset count successes
for (iloop in 1:nloop){
    x = sample(1:6, 5, replace=TRUE) # rolls dice 5 times
    if (length(unique(x)) == 2 & length(x[x == unique(x)[1]]) == 3) # by defn the other will be 2
        prob = prob + 1 # increment counter
}
print(prob/nloop) # calculate probability = 0.024