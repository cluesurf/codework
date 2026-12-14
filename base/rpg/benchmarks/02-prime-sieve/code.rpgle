**FREE
ctl-opt nomain;

dcl-ds SieveResult_t qualified template;
  count int(20);
  lastPrime int(20);
  sum int(20);
end-ds;

dcl-proc sievePrimes export;
  dcl-pi *n likeds(SieveResult_t);
    limit int(10) value;
  end-pi;

  dcl-ds res likeds(SieveResult_t) inz;
  dcl-s basePtr pointer;
  dcl-s flagPtr pointer;
  dcl-s flag uns(3) based(flagPtr);
  dcl-s p int(20);
  dcl-s m int(20);
  dcl-s n int(20);

  if limit < 2;
    return res;
  endif;

  basePtr = %alloc(limit + 1);
  flagPtr = basePtr;
  flag = 0;
  flagPtr = basePtr + 1;
  flag = 0;
  for n = 2 to limit;
    flagPtr = basePtr + n;
    flag = 1;
  endfor;

  p = 2;
  dow p * p <= limit;
    flagPtr = basePtr + p;
    if flag <> 0;
      m = p * p;
      dow m <= limit;
        flagPtr = basePtr + m;
        flag = 0;
        m += p;
      enddo;
    endif;
    p += 1;
  enddo;

  for n = 2 to limit;
    flagPtr = basePtr + n;
    if flag <> 0;
      res.count += 1;
      res.lastPrime = n;
      res.sum += n;
    endif;
  endfor;

  dealloc basePtr;
  return res;
end-proc;
