$macro MAX_VALUE(a, b) ifte((a) > (b), (a), (b))
Scalar firstMax, secondMax;
firstMax  = MAX_VALUE(10, 25);
secondMax = MAX_VALUE(3 + 4, 6);
Display firstMax, secondMax;
