/ Flipped dictionaries store records natively in Structure-of-Arrays columns.
particles:+`x`y`mass!(1.0 2.0 3.0 4.0; 0.0 0.0 0.0 0.0; 1.0 1.0 1.0 1.0)

/ Vectorized update mutates the contiguous `x` column directly.
particles[`x]+:10.0

xColumn:particles[`x]    / 11.0 12.0 13.0 14.0
thirdX:particles[2;`x]   / 13.0
(xColumn;thirdX)
