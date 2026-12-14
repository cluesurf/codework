/ Monadic `&` repeats each index by its aligned non-negative count.
replicate:{[counts;items] items@&counts}

replicate[2 0 3; ("a";"b";"c")]   / ("a";"a";"c";"c";"c")
replicate[1 2; 5 9]               / 5 9 9
