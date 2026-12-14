**FREE
ctl-opt dftactgrp(*no) actgrp(*new) bnddir('QC2LE');

dcl-ds MatrixSummary_t qualified template;
  size int(10);
  trace float(8);
  sum float(8);
  c00 float(8);
  cmid float(8);
  cnn float(8);
end-ds;

dcl-pr multiplyMatrices likeds(MatrixSummary_t) extproc('MULTIPLYMATRICES');
  n int(10) value;
  aPtr pointer value;
  bPtr pointer value;
end-pr;

dcl-pr fopen pointer extproc('fopen');
  path pointer value options(*string);
  mode pointer value options(*string);
end-pr;

dcl-pr fscanfInt int(10) extproc('fscanf');
  stream pointer value;
  format pointer value options(*string);
  outVal int(10);
end-pr;

dcl-pr fscanfDouble int(10) extproc('fscanf');
  stream pointer value;
  format pointer value options(*string);
  outVal float(8);
end-pr;

dcl-pr fclose int(10) extproc('fclose');
  stream pointer value;
end-pr;

dcl-pr printf1D int(10) extproc('printf');
  format pointer value options(*string);
  v1 float(8) value;
end-pr;

dcl-pr printf3D int(10) extproc('printf');
  format pointer value options(*string);
  v1 float(8) value;
  v2 float(8) value;
  v3 float(8) value;
end-pr;

dcl-pr printfInt int(10) extproc('printf');
  format pointer value options(*string);
  v1 int(10) value;
end-pr;

dcl-pi *n;
  pathParm char(512);
  iterParm char(32) options(*nopass);
end-pi;

dcl-s iterations int(10) inz(1);
dcl-s fp pointer;
dcl-s n int(10) inz(0);
dcl-s total int(10);
dcl-s aPtr pointer;
dcl-s bPtr pointer;
dcl-s curPtr pointer;
dcl-s curVal float(8) based(curPtr);
dcl-s i int(10);
dcl-ds res likeds(MatrixSummary_t);

if %parms() >= 2 and %trim(iterParm) <> '';
  iterations = %int(%trim(iterParm));
  if iterations < 1;
    iterations = 1;
  endif;
endif;

fp = fopen(%trim(pathParm): 'r');
if fp = *null;
  *inlr = *on;
  return;
endif;

fscanfInt(fp: '%d': n);
total = n * n;
aPtr = %alloc(total * 8);
bPtr = %alloc(total * 8);

for i = 0 to total - 1;
  curPtr = aPtr + i * 8;
  fscanfDouble(fp: '%lf': curVal);
endfor;
for i = 0 to total - 1;
  curPtr = bPtr + i * 8;
  fscanfDouble(fp: '%lf': curVal);
endfor;
fclose(fp);

for i = 1 to iterations;
  res = multiplyMatrices(n: aPtr: bPtr);
endfor;

printfInt('size %d' + x'25': res.size);
printf1D('trace %.6f' + x'25': res.trace);
printf1D('sum %.6f' + x'25': res.sum);
printf3D('corners %.6f %.6f %.6f' + x'25': res.c00: res.cmid: res.cnn);

dealloc aPtr;
dealloc bPtr;
*inlr = *on;
return;
