Scalar temp / 22 /;
Scalar tierCode;
* 3 = hot, 2 = mild, 1 = cold
tierCode = ifte(temp >= 30, 3, ifte(temp >= 15, 2, 1));
Display tierCode;
