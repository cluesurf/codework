Set step / s1*s3 /, sign / pos, zero, neg /;
Set log(step, sign);
Parameter values(step) / s1 5, s2 0, s3 -3 /;

loop(step,
   if(values(step) > 0,
      log(step, 'pos') = yes;
   elseif values(step) = 0,
      log(step, 'zero') = yes;
   else
      log(step, 'neg') = yes;
   );
);
Display log;
