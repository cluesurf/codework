%let scale = 2;

%macro scaled(value);
    %eval(&value * &scale)
%mend;

%macro withScaleTen(value);
    %local scale;
    %let scale = 10;
    %scaled(&value)
%mend;

%put inner=%withScaleTen(4) outer=%scaled(4);
