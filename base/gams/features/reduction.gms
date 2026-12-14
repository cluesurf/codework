Set r / r1, r2 /, c / c1, c2, c3 /;
Table mat(r, c)
       c1  c2  c3
   r1   1   2   3
   r2   4   5   6 ;

Parameter rowSums(r);
Scalar totalSum;
rowSums(r) = sum(c, mat(r, c));
totalSum   = sum((r, c), mat(r, c));
Display rowSums, totalSum;
