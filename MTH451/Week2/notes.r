# Matthew Tibbitts 9/14/26
# download r from https://cran.r-project.org/ then link to vscode

# Code to produce ten random numbers with integer values from 1 to 6 with equal probabilities (1/6) for each value.
x = sample(1:6, 10, replace = TRUE) # replace = true meaning a number can occur multiple times
y = sample(1:6, 4) # will have distinct numbers
print(x)
print(y)

nloop = 10000 ## this is the number of experiments
numsix = 1:nloop ## vector to record the number of sixes in each experiment
for (iloop in 1:nloop){ ## perform the experiment nloop times
x = sample(1:6, 10, replace=TRUE) ## roll the six-sided die ten times
numsix[iloop] = sum(x==6) ## count the number of sixes
}
sum(numsix>=5)/nloop ## find the desired proportion

br = 0:11-1/2
hist(numsix, breaks=br, main="", freq=FALSE, xaxt="n", ylim=c(0,0.35),col='beige')
for (i in 0:10) {text(i, sum(numsix==i)/nloop+0.02,i)}

