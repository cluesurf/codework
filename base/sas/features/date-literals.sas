data _null_;
    landing = '20JUL1969'd;
    yr = year(landing);
    mo = month(landing);
    dy = day(landing);
    put landing= date9. yr= mo= dy=;
run;
