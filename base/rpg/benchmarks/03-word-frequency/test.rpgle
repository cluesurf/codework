**FREE
ctl-opt dftactgrp(*no) actgrp(*new) bnddir('QC2LE');

dcl-ds WordEntry_t qualified template;
  word varchar(128);
  count int(10);
end-ds;

dcl-pr countWords extproc('COUNTWORDS');
  contentPtr pointer value;
  contentLen int(10) value;
  topN int(10) value;
  totalWords int(20);
  uniqueWords int(10);
  outWords likeds(WordEntry_t) dim(1024);
  outCount int(10);
end-pr;

dcl-pr ifsOpen int(10) extproc('open');
  path pointer value options(*string);
  oflag int(10) value;
end-pr;

dcl-pr ifsRead int(10) extproc('read');
  fd int(10) value;
  buf pointer value;
  nbytes uns(10) value;
end-pr;

dcl-pr ifsClose int(10) extproc('close');
  fd int(10) value;
end-pr;

dcl-pr printf int(10) extproc('printf');
  format pointer value options(*string);
  text pointer value options(*string);
end-pr;

dcl-pi *n;
  pathParm char(512);
  topParm char(32) options(*nopass);
  iterParm char(32) options(*nopass);
end-pi;

dcl-c O_RDONLY 1;
dcl-c MAX_BUF 8388608;

dcl-s topN int(10) inz(10);
dcl-s iterations int(10) inz(1);
dcl-s fd int(10);
dcl-s bufPtr pointer;
dcl-s nRead int(10) inz(0);
dcl-s totalRead int(10) inz(0);
dcl-s totalWords int(20);
dcl-s uniqueWords int(10);
dcl-ds outWords likeds(WordEntry_t) dim(1024);
dcl-s outCount int(10);
dcl-s i int(10);
dcl-s lineOut varchar(256);

if %parms() >= 2 and %trim(topParm) <> '';
  topN = %int(%trim(topParm));
endif;
if %parms() >= 3 and %trim(iterParm) <> '';
  iterations = %int(%trim(iterParm));
  if iterations < 1;
    iterations = 1;
  endif;
endif;

bufPtr = %alloc(MAX_BUF);
fd = ifsOpen(%trim(pathParm): O_RDONLY);
if fd >= 0;
  dow totalRead < MAX_BUF;
    nRead = ifsRead(fd: bufPtr + totalRead: MAX_BUF - totalRead);
    if nRead <= 0;
      leave;
    endif;
    totalRead += nRead;
  enddo;
  ifsClose(fd);
endif;

for i = 1 to iterations;
  countWords(bufPtr: totalRead: topN: totalWords: uniqueWords: outWords: outCount);
endfor;

for i = 1 to outCount;
  lineOut = outWords(i).word + ' ' + %char(outWords(i).count);
  printf('%s' + x'25': lineOut);
endfor;

lineOut = 'total ' + %char(totalWords) + ' unique ' + %char(uniqueWords);
printf('%s' + x'25': lineOut);

dealloc bufPtr;
*inlr = *on;
return;
