**FREE
ctl-opt dftactgrp(*no) actgrp(*new) bnddir('QC2LE');

dcl-ds SieveResult_t qualified template;
  count int(20);
  lastPrime int(20);
  sum int(20);
end-ds;

dcl-pr sievePrimes likeds(SieveResult_t) extproc('SIEVEPRIMES');
  limit int(10) value;
end-pr;

dcl-pr printf int(10) extproc('printf');
  format pointer value options(*string);
  text pointer value options(*string);
end-pr;

dcl-pi *n;
  limitParm char(32) options(*nopass);
  iterParm char(32) options(*nopass);
end-pi;

dcl-s limit int(10) inz(1000000);
dcl-s iterations int(10) inz(1);
dcl-s i int(10);
dcl-ds res likeds(SieveResult_t);
dcl-s outLine varchar(128);

if %parms() >= 1 and %trim(limitParm) <> '';
  limit = %int(%trim(limitParm));
endif;
if %parms() >= 2 and %trim(iterParm) <> '';
  iterations = %int(%trim(iterParm));
  if iterations < 1;
    iterations = 1;
  endif;
endif;

for i = 1 to iterations;
  res = sievePrimes(limit);
endfor;

outLine = %char(res.count) + ' ' + %char(res.lastPrime) + ' ' + %char(res.sum);
printf('%s' + x'25': outLine);
*inlr = *on;
return;
