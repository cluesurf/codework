Set r / 1*3 /, c / 1*3 /;
Set Grid(r, c);
Grid(r, c) = yes;

Parameter A(r, c), B(r, c);
A(Grid(r, c)) = ord(r) + ord(c);
B(Grid(r, c)) = ord(r) * ord(c);

Grid('3', c) = no;
Scalar sumA, sumB;
sumA = sum(Grid, A(Grid));
sumB = sum(Grid, B(Grid));
Display Grid, sumA, sumB;
