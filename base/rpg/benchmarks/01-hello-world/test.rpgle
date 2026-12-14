**FREE
ctl-opt dftactgrp(*no) actgrp(*new) bnddir('QC2LE');

dcl-pr helloWorld varchar(32) extproc('HELLOWORLD');
end-pr;

dcl-pr printf int(10) extproc('printf');
  format pointer value options(*string);
  text pointer value options(*string);
end-pr;

dcl-s message varchar(32);
dcl-s iterations int(10) inz(1);
dcl-s i int(10);

for i = 1 to iterations;
  message = helloWorld();
endfor;

printf('%s' + x'25': message);
*inlr = *on;
return;
