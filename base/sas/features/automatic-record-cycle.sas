data work.sales;
    input name $ amount;
    datalines;
Ada 100
Ben 250
Cam 150
;
run;

data _null_;
    set work.sales end=last_rec;
    grandTotal + amount;
    if last_rec then put grandTotal=;
run;
