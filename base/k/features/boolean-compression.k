/ Monadic `&` (where) expands a truth mask to matching indices in one vector pass.
compress:{[mask;values] values@&mask}

compress[1 0 1 0 1; 10 20 30 40 50]   / 10 30 50
compress[0 0 0; 1 2 3]                / 0#0
