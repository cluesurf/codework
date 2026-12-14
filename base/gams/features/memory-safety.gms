* GAMS checks array domains statically with no raw pointers or GC pauses
Set idx / 1*4 /;
Parameter values(idx) / 1 2, 2 4, 3 6, 4 8 /;
Scalar total;
total = sum(idx, values(idx));
values('4') = 10;
Display total, values;
