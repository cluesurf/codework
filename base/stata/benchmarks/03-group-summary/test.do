clear all
quietly do "code.do"

input str16 category double value
"alpha" 10
"alpha" 12
"alpha" 14
"alpha" 16
"alpha" 18
"beta"  2
"beta"  4
"beta"  6
"beta"  8
"gamma" 100
"gamma" 100
"gamma" 106
end

group_summary

assert _N == 3
assert category[1] == "alpha" & count[1] == 5 & abs(mean_value[1] - 14) < 1e-6 & abs(median_value[1] - 14) < 1e-6
assert category[2] == "beta"  & count[2] == 4 & abs(mean_value[2] - 5)  < 1e-6 & abs(median_value[2] - 5)  < 1e-6
assert category[3] == "gamma" & count[3] == 3 & abs(mean_value[3] - 102) < 1e-6 & abs(median_value[3] - 100) < 1e-6

forvalues i = 1/`=_N' {
    display category[`i'] " " count[`i'] " " %10.6f mean_value[`i'] " " %10.6f median_value[`i'] " " %10.6f stddev_value[`i']
}
