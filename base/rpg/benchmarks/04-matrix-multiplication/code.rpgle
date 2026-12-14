**FREE
ctl-opt nomain;

dcl-ds MatrixSummary_t qualified template;
  size int(10);
  trace float(8);
  sum float(8);
  c00 float(8);
  cmid float(8);
  cnn float(8);
end-ds;

dcl-proc multiplyMatrices export;
  dcl-pi *n likeds(MatrixSummary_t);
    n int(10) value;
    aPtr pointer value;
    bPtr pointer value;
  end-pi;

  dcl-ds res likeds(MatrixSummary_t) inz;
  dcl-s total int(10);
  dcl-s cPtr pointer;
  dcl-s pA pointer;
  dcl-s pB pointer;
  dcl-s pC pointer;
  dcl-s vA float(8) based(pA);
  dcl-s vB float(8) based(pB);
  dcl-s vC float(8) based(pC);
  dcl-s i int(10);
  dcl-s j int(10);
  dcl-s k int(10);
  dcl-s rowI int(10);
  dcl-s rowK int(10);
  dcl-s mid int(10);
  dcl-s aik float(8);

  total = n * n;
  cPtr = %alloc(total * 8);
  for i = 0 to total - 1;
    pC = cPtr + i * 8;
    vC = 0.0;
  endfor;

  for i = 0 to n - 1;
    rowI = i * n;
    for k = 0 to n - 1;
      pA = aPtr + (rowI + k) * 8;
      aik = vA;
      rowK = k * n;
      for j = 0 to n - 1;
        pB = bPtr + (rowK + j) * 8;
        pC = cPtr + (rowI + j) * 8;
        vC += aik * vB;
      endfor;
    endfor;
  endfor;

  res.size = n;
  res.trace = 0.0;
  res.sum = 0.0;
  for i = 0 to n - 1;
    pC = cPtr + (i * n + i) * 8;
    res.trace += vC;
    rowI = i * n;
    for j = 0 to n - 1;
      pC = cPtr + (rowI + j) * 8;
      res.sum += vC;
    endfor;
  endfor;

  mid = %div(n: 2);
  pC = cPtr;
  res.c00 = vC;
  pC = cPtr + (mid * n + mid) * 8;
  res.cmid = vC;
  pC = cPtr + (total - 1) * 8;
  res.cnn = vC;

  dealloc cPtr;
  return res;
end-proc;
