**FREE
ctl-opt nomain;

dcl-c TABLE_CAP 131072;
dcl-c MAX_ENTRIES 65536;
dcl-c UPPER 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
dcl-c LOWER 'abcdefghijklmnopqrstuvwxyz';

dcl-ds WordEntry_t qualified template;
  word varchar(128);
  count int(10);
end-ds;

dcl-s gSlots int(10) dim(TABLE_CAP);
dcl-ds gEntries likeds(WordEntry_t) dim(MAX_ENTRIES);
dcl-s gOrder int(10) dim(MAX_ENTRIES);
dcl-s gScratch int(10) dim(MAX_ENTRIES);

dcl-proc hashWord;
  dcl-pi *n int(10);
    word varchar(128) const;
  end-pi;

  dcl-s h int(20) inz(5381);
  dcl-s i int(10);
  dcl-s ch char(1);
  dcl-s code uns(3);

  for i = 1 to %len(word);
    ch = %subst(word: i: 1);
    code = %scan(ch: LOWER) + 96;
    h = %rem(h * 33 + code: 2147483647);
  endfor;
  return %rem(h: TABLE_CAP) + 1;
end-proc;

dcl-proc entryLess;
  dcl-pi *n ind;
    a int(10) value;
    b int(10) value;
  end-pi;

  if gEntries(a).count <> gEntries(b).count;
    return gEntries(a).count > gEntries(b).count;
  endif;
  return gEntries(a).word < gEntries(b).word;
end-proc;

dcl-proc mergeSort;
  dcl-pi *n;
    lo int(10) value;
    hi int(10) value;
  end-pi;

  dcl-s mid int(10);
  dcl-s l int(10);
  dcl-s r int(10);
  dcl-s d int(10);
  dcl-s i int(10);

  if lo >= hi;
    return;
  endif;

  mid = %div(lo + hi: 2);
  mergeSort(lo: mid);
  mergeSort(mid + 1: hi);

  l = lo;
  r = mid + 1;
  d = lo;
  dow l <= mid and r <= hi;
    if entryLess(gOrder(l): gOrder(r));
      gScratch(d) = gOrder(l);
      l += 1;
    else;
      gScratch(d) = gOrder(r);
      r += 1;
    endif;
    d += 1;
  enddo;
  dow l <= mid;
    gScratch(d) = gOrder(l);
    l += 1;
    d += 1;
  enddo;
  dow r <= hi;
    gScratch(d) = gOrder(r);
    r += 1;
    d += 1;
  enddo;
  for i = lo to hi;
    gOrder(i) = gScratch(i);
  endfor;
end-proc;

dcl-proc countWords export;
  dcl-pi *n;
    contentPtr pointer value;
    contentLen int(10) value;
    topN int(10) value;
    totalWords int(20);
    uniqueWords int(10);
    outWords likeds(WordEntry_t) dim(1024);
    outCount int(10);
  end-pi;

  dcl-s chPtr pointer;
  dcl-s ch char(1) based(chPtr);
  dcl-s current varchar(128) inz('');
  dcl-s i int(10);
  dcl-s idx int(10);
  dcl-s slot int(10);
  dcl-s pos int(10);
  dcl-s placed ind;
  dcl-s lim int(10);

  totalWords = 0;
  uniqueWords = 0;
  outCount = 0;
  clear gSlots;

  if contentLen <= 0;
    return;
  endif;

  for i = 0 to contentLen - 1;
    chPtr = contentPtr + i;
    pos = %scan(ch: UPPER);
    if pos > 0;
      if %len(current) < 128;
        current += %subst(LOWER: pos: 1);
      endif;
    elseif %scan(ch: LOWER) > 0;
      if %len(current) < 128;
        current += ch;
      endif;
    elseif %len(current) > 0;
      totalWords += 1;
      idx = hashWord(current);
      placed = *off;
      dow not placed;
        slot = gSlots(idx);
        if slot = 0;
          uniqueWords += 1;
          gEntries(uniqueWords).word = current;
          gEntries(uniqueWords).count = 1;
          gSlots(idx) = uniqueWords;
          placed = *on;
        elseif gEntries(slot).word = current;
          gEntries(slot).count += 1;
          placed = *on;
        else;
          idx += 1;
          if idx > TABLE_CAP;
            idx = 1;
          endif;
        endif;
      enddo;
      current = '';
    endif;
  endfor;

  if %len(current) > 0;
    totalWords += 1;
    idx = hashWord(current);
    placed = *off;
    dow not placed;
      slot = gSlots(idx);
      if slot = 0;
        uniqueWords += 1;
        gEntries(uniqueWords).word = current;
        gEntries(uniqueWords).count = 1;
        gSlots(idx) = uniqueWords;
        placed = *on;
      elseif gEntries(slot).word = current;
        gEntries(slot).count += 1;
        placed = *on;
      else;
        idx += 1;
        if idx > TABLE_CAP;
          idx = 1;
        endif;
      endif;
    enddo;
  endif;

  if uniqueWords > 0;
    for i = 1 to uniqueWords;
      gOrder(i) = i;
    endfor;
    if uniqueWords > 1;
      mergeSort(1: uniqueWords);
    endif;
    lim = topN;
    if uniqueWords < lim;
      lim = uniqueWords;
    endif;
    if lim > 1024;
      lim = 1024;
    endif;
    for i = 1 to lim;
      outWords(i) = gEntries(gOrder(i));
    endfor;
    outCount = lim;
  endif;
end-proc;
