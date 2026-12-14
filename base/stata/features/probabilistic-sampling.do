set seed 42
clear
set obs 1
gen byte heads = rbinomial(1, 0.5)
gen double log_prob = ln(0.5)
list heads log_prob, noobs
