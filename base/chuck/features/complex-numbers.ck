#(3.0, 4.0) => complex first;
#(1.0, -2.0) => complex second;

first + second => complex sum;
first * second => complex prod;
(first $ polar).mag => float magnitude;

<<< sum, prod, magnitude >>>; // #(4.0, 2.0), #(11.0, -2.0), 5.0
