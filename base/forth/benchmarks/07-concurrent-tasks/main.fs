decimal

c-library codework_forth_posix
\c #include <sys/types.h>
\c #include <sys/socket.h>
\c #include <netdb.h>
\c #include <fcntl.h>
\c #include <poll.h>
\c #include <unistd.h>
\c #include <string.h>
\c #include <errno.h>
\c #include <time.h>
\c #include <signal.h>
\c static void cw_ignore_sigpipe(void) {
\c   signal(SIGPIPE, SIG_IGN);
\c }
\c static long cw_now_ms(void) {
\c   struct timespec ts;
\c   clock_gettime(CLOCK_MONOTONIC, &ts);
\c   return (long)ts.tv_sec * 1000L + (long)(ts.tv_nsec / 1000000L);
\c }
\c static long cw_connect_nonblock(const char *host, const char *port) {
\c   struct addrinfo hints, *res = NULL;
\c   memset(&hints, 0, sizeof(hints));
\c   hints.ai_family = AF_UNSPEC;
\c   hints.ai_socktype = SOCK_STREAM;
\c   if (getaddrinfo(host, port, &hints, &res) != 0 || !res) return -1;
\c   int fd = socket(res->ai_family, res->ai_socktype, res->ai_protocol);
\c   if (fd < 0) { freeaddrinfo(res); return -1; }
\c   int fl = fcntl(fd, F_GETFL, 0);
\c   if (fl >= 0) fcntl(fd, F_SETFL, fl | O_NONBLOCK);
\c   int rc = connect(fd, res->ai_addr, res->ai_addrlen);
\c   freeaddrinfo(res);
\c   if (rc < 0 && errno != EINPROGRESS) { close(fd); return -1; }
\c   return (long)fd;
\c }
\c static long cw_send(long fd, const char *buf, long len) {
\c   ssize_t n = send((int)fd, buf, (size_t)len, 0);
\c   if (n < 0) return (errno == EAGAIN || errno == EWOULDBLOCK || errno == EINTR) ? -2 : -1;
\c   return (long)n;
\c }
\c static long cw_recv(long fd, char *buf, long len) {
\c   ssize_t n = recv((int)fd, buf, (size_t)len, 0);
\c   if (n < 0) return (errno == EAGAIN || errno == EWOULDBLOCK || errno == EINTR) ? -2 : -1;
\c   return (long)n;
\c }
\c static long cw_poll_many(long *fds, long *want_write, long *out_masks, long n, long timeout_ms) {
\c   struct pollfd pfds[256];
\c   if (n > 256) n = 256;
\c   for (long i = 0; i < n; i++) {
\c     pfds[i].fd = (int)fds[i];
\c     pfds[i].events = want_write[i] ? POLLOUT : POLLIN;
\c     pfds[i].revents = 0;
\c   }
\c   int rc = poll(pfds, (nfds_t)n, (int)timeout_ms);
\c   for (long i = 0; i < n; i++) {
\c     long m = 0;
\c     if (pfds[i].revents & POLLOUT) m |= 1;
\c     if (pfds[i].revents & POLLIN)  m |= 2;
\c     if (pfds[i].revents & POLLHUP) m |= 4;
\c     if (pfds[i].revents & POLLERR) m |= 8;
\c     out_masks[i] = m;
\c   }
\c   return (long)rc;
\c }
\c static long cw_close(long fd) { return (long)close((int)fd); }
c-function cw-ignore-sigpipe cw_ignore_sigpipe -- void
c-function cw-now-ms cw_now_ms -- n
c-function cw-connect-nb cw_connect_nonblock a a -- n
c-function cw-send cw_send n a n -- n
c-function cw-recv cw_recv n a n -- n
c-function cw-poll-many cw_poll_many a a a n n -- n
c-function cw-close cw_close n -- n
end-c-library

1 constant out-ok
2 constant out-http-error
3 constant out-timeout

16 cells allocate throw value user-arg-addrs
16 cells allocate throw value user-arg-lens
0 value user-arg-count

create host-cstr 256 allot
create port-cstr 32 allot
create host-hdr 288 allot
0 value host-hdr-len

0 value jobs-buf
0 value jobs-len
0 value jobs-arr
0 value job-count
0 value jobs-cap

0 value res-arr
0 value res-count
0 value order-arr

4 value concurrency
0 value slots-arr
0 value active-count
0 value next-job

256 cells allocate throw value poll-fds
256 cells allocate throw value poll-ww
256 cells allocate throw value poll-masks
256 cells allocate throw value poll-slots

create io-scratch 4096 allot
create enc-buf 512 allot

: .int ( n -- )
  s>d dup >r dabs <# #s r> sign #> type ;

: ends-with-fs? ( c-addr u -- flag )
  dup 3 >= if
    + 3 - 3 s" .fs" compare 0=
  else
    2drop false
  then ;

: collect-user-args ( -- )
  0 { skipped-script }
  1 begin dup argc @ < while
    dup arg 2dup s" -e" compare 0= if
      2drop 2 +
    else
      skipped-script 0= if
        2dup ends-with-fs? if
          2drop 1 to skipped-script 1 +
        else
          user-arg-count 16 < if
            user-arg-count cells user-arg-lens + !
            user-arg-count cells user-arg-addrs + !
            user-arg-count 1+ to user-arg-count
          else
            2drop
          then
          1+
        then
      else
        user-arg-count 16 < if
          user-arg-count cells user-arg-lens + !
          user-arg-count cells user-arg-addrs + !
          user-arg-count 1+ to user-arg-count
        else
          2drop
        then
        1+
      then
    then
  repeat
  drop ;

: get-user-arg ( idx -- c-addr u )
  dup user-arg-count < if
    dup cells user-arg-addrs + @ swap cells user-arg-lens + @
  else
    drop 0 0
  then ;

: ws-char? ( ch -- flag )
  dup 32 = over 9 = or over 10 = or swap 13 = or ;

: trim-slice ( c-addr u -- c-addr' u' )
  begin dup 0> if over c@ ws-char? else false then while
    1- swap 1+ swap
  repeat
  begin dup 0> if 2dup + 1- c@ ws-char? else false then while
    1-
  repeat ;

: parse-uint ( c-addr u -- n )
  0 0 2swap >number 2drop drop ;

: parse-sint ( c-addr u -- n ok? )
  0 0 0 0 { addr len i neg val }
  to len to addr
  len 0= if 0 false exit then
  0 to i
  false to neg
  addr i + c@ [char] - = if
    true to neg
    i 1+ to i
    i len >= if 0 false exit then
  then
  0 to val
  begin i len < while
    addr i + c@ dup [char] 0 >= swap [char] 9 <= and 0= if
      0 false exit
    then
    val 10 * addr i + c@ [char] 0 - + to val
    i 1+ to i
  repeat
  neg if val negate else val then true ;

: parse-base-url ( c-addr u -- )
  0 0 0 0 0 { addr len pos colon-pos hlen plen }
  to len to addr
  len 7 >= if
    addr 7 s" http://" compare 0= if
      addr 7 + to addr
      len 7 - to len
    then
  then
  0 to pos
  begin pos len < while
    addr pos + c@ [char] / = if
      pos to len
    else
      pos 1+ to pos
    then
  repeat
  -1 to colon-pos
  0 to pos
  begin pos len < while
    addr pos + c@ [char] : = if
      pos to colon-pos
      len to pos
    else
      pos 1+ to pos
    then
  repeat
  colon-pos 0>= if
    colon-pos 250 min to hlen
    addr host-cstr hlen cmove
    0 host-cstr hlen + c!
    len colon-pos - 1- 30 min to plen
    addr colon-pos + 1+ port-cstr plen cmove
    0 port-cstr plen + c!
  else
    len 250 min to hlen
    addr host-cstr hlen cmove
    0 host-cstr hlen + c!
    s" 80" port-cstr swap cmove
    0 port-cstr 2 + c!
    2 to plen
  then
  host-cstr host-hdr hlen cmove
  [char] : host-hdr hlen + c!
  port-cstr host-hdr hlen + 1+ plen cmove
  hlen 1+ plen + to host-hdr-len ;

: job-addr ( idx -- addr )
  3 * cells jobs-arr + ;

: add-job ( id-addr id-len timeout -- )
  0 { j }
  job-count jobs-cap >= if
    jobs-cap 2 * to jobs-cap
    jobs-arr jobs-cap 3 * cells resize throw to jobs-arr
  then
  job-count job-addr to j
  j 2 cells + !
  j cell+ !
  j !
  job-count 1+ to job-count ;

: parse-jobs-line ( c-addr u -- )
  0 0 0 0 0 { addr len pos id-len t-start }
  trim-slice to len to addr
  len 0= if exit then
  addr c@ [char] # = if exit then
  0 to pos
  begin pos len < while
    addr pos + c@ ws-char? 0= while
    pos 1+ to pos
  repeat
  pos to id-len
  begin pos len < while
    addr pos + c@ ws-char? while
    pos 1+ to pos
  repeat
  pos to t-start
  t-start len >= if exit then
  addr t-start + len t-start - parse-uint
  addr id-len rot add-job ;

: load-jobs ( c-addr u -- )
  0 0 { pos line-start }
  slurp-file to jobs-len to jobs-buf
  64 to jobs-cap
  jobs-cap 3 * cells allocate throw to jobs-arr
  0 to job-count
  0 to pos
  0 to line-start
  begin pos jobs-len < while
    jobs-buf pos + c@ 10 = if
      jobs-buf line-start + pos line-start - parse-jobs-line
      pos 1+ to line-start
    then
    pos 1+ to pos
  repeat
  line-start jobs-len < if
    jobs-buf line-start + jobs-len line-start - parse-jobs-line
  then ;

\ Slot layout (10 cells):
\ 0: in-use, 1: fd, 2: job-idx, 3: state (1=writing, 2=reading),
\ 4: deadline-ms, 5: req-buf, 6: req-len, 7: req-sent,
\ 8: resp-buf, 9: resp-len, 10: resp-cap -> 11 cells
11 cells constant slot-size

: >slot ( s -- addr )
  slot-size * slots-arr + ;

: res-addr ( idx -- addr )
  4 * cells res-arr + ;

: record-result ( job-idx kind detail -- )
  0 { r }
  res-count res-addr to r
  r 3 cells + !
  r 2 cells + !
  dup job-addr dup @ r ! cell+ @ r cell+ !
  res-count 1+ to res-count ;

: hex-digit ( n -- ch )
  dup 10 < if [char] 0 + else 10 - [char] A + then ;

: safe-url-char? ( ch -- flag )
  dup [char] A >= over [char] Z <= and if drop true exit then
  dup [char] a >= over [char] z <= and if drop true exit then
  dup [char] 0 >= over [char] 9 <= and if drop true exit then
  dup [char] - = over [char] _ = or over [char] . = or swap [char] ~ = or ;

: percent-encode ( c-addr u -- enc-addr enc-len )
  0 0 0 { addr len i out ch }
  to len to addr
  0 to out
  0 to i
  begin i len < while
    addr i + c@ to ch
    ch safe-url-char? if
      ch enc-buf out + c!
      out 1+ to out
    else
      [char] % enc-buf out + c!
      ch 4 rshift 15 and hex-digit enc-buf out + 1+ c!
      ch 15 and hex-digit enc-buf out + 2 + c!
      out 3 + to out
    then
    i 1+ to i
  repeat
  enc-buf out ;

: append-req ( slot-buf cur-len c-addr u -- new-len )
  0 0 0 { buf clen addr len }
  to len to addr to clen to buf
  addr buf clen + len cmove
  clen len + ;

: build-http-request ( job-idx req-buf -- req-len )
  0 0 0 0 { jidx rbuf len enc-a enc-l }
  to rbuf to jidx
  jidx job-addr dup @ swap cell+ @ percent-encode to enc-l to enc-a
  0 to len
  rbuf len s" GET /job/" append-req to len
  rbuf len enc-a enc-l append-req to len
  rbuf len s"  HTTP/1.1" append-req to len
  13 rbuf len + c! 10 rbuf len + 1+ c! len 2 + to len
  rbuf len s" Host: " append-req to len
  rbuf len host-hdr host-hdr-len append-req to len
  13 rbuf len + c! 10 rbuf len + 1+ c! len 2 + to len
  rbuf len s" Connection: close" append-req to len
  13 rbuf len + c! 10 rbuf len + 1+ c! len 2 + to len
  13 rbuf len + c! 10 rbuf len + 1+ c! len 2 + to len
  len ;

: finish-slot ( s kind detail -- )
  0 0 { sl kind detail }
  to detail to kind >slot to sl
  sl @ 0= if exit then
  sl cell+ @ cw-close drop
  sl 2 cells + @ kind detail record-result
  0 sl !
  -1 sl cell+ !
  active-count 1- to active-count ;

: launch-pending ( -- )
  0 0 0 0 { s sl fd rlen }
  begin active-count concurrency < next-job job-count < and while
    -1 to s
    concurrency 0 ?do
      i >slot @ 0= if i to s leave then
    loop
    s 0< if exit then
    host-cstr port-cstr cw-connect-nb to fd
    fd 0< if
      next-job out-timeout 0 record-result
      next-job 1+ to next-job
    else
      s >slot to sl
      1 sl !
      fd sl cell+ !
      next-job sl 2 cells + !
      1 sl 3 cells + !
      cw-now-ms next-job job-addr 2 cells + @ + sl 4 cells + !
      next-job sl 5 cells + @ build-http-request to rlen
      rlen sl 6 cells + !
      0 sl 7 cells + !
      0 sl 9 cells + !
      active-count 1+ to active-count
      next-job 1+ to next-job
    then
  repeat ;

: find-substr-ci ( hay hlen needle nlen -- idx | -1 )
  0 0 0 0 0 0 { h hl n nl i j ok c1 c2 }
  to nl to n to hl to h
  nl 0= if 0 exit then
  hl nl < if -1 exit then
  0 to i
  begin i hl nl - <= while
    true to ok
    0 to j
    begin j nl < while
      h i + j + c@ to c1
      n j + c@ to c2
      c1 [char] A >= c1 [char] Z <= and if c1 32 + to c1 then
      c2 [char] A >= c2 [char] Z <= and if c2 32 + to c2 then
      c1 c2 <> if false to ok nl to j else j 1+ to j then
    repeat
    ok if i exit then
    i 1+ to i
  repeat
  -1 ;

: find-hdr-end ( buf len -- hdr-end body-start ok? )
  0 0 0 { buf len i }
  to len to buf
  0 to i
  begin i 3 + len < while
    buf i + c@ 13 =
    buf i + 1+ c@ 10 = and
    buf i + 2 + c@ 13 = and
    buf i + 3 + c@ 10 = and if
      i i 4 + true exit
    then
    i 1+ to i
  repeat
  0 to i
  begin i 1+ len < while
    buf i + c@ 10 =
    buf i + 1+ c@ 10 = and if
      i i 2 + true exit
    then
    i 1+ to i
  repeat
  0 0 false ;

: decode-chunked ( raw rlen -- dec-addr dec-len ok? )
  0 0 0 0 0 0 0 { raw rlen dec dlen pos crlf csz ch }
  to rlen to raw
  rlen 1+ allocate throw to dec
  0 to dlen
  0 to pos
  begin pos rlen < while
    -1 to crlf
    pos to csz
    begin csz 1+ rlen < while
      raw csz + c@ 13 = raw csz + 1+ c@ 10 = and if
        csz to crlf rlen to csz
      else
        csz 1+ to csz
      then
    repeat
    crlf 0< if dec free throw 0 0 false exit then
    0 to csz
    pos begin dup crlf < while
      raw over + c@ to ch
      ch [char] ; = if drop crlf else
        ch [char] 0 >= ch [char] 9 <= and if csz 16 * ch [char] 0 - + to csz 1+ else
        ch [char] A >= ch [char] F <= and if csz 16 * ch [char] A - 10 + + to csz 1+ else
        ch [char] a >= ch [char] f <= and if csz 16 * ch [char] a - 10 + + to csz 1+ else
          1+
        then then then
      then
    repeat drop
    crlf 2 + to pos
    csz 0= if dec dlen true exit then
    pos csz + rlen > if dec free throw 0 0 false exit then
    raw pos + dec dlen + csz cmove
    dlen csz + to dlen
    pos csz + to pos
    pos 2 + rlen <= if
      raw pos + c@ 13 = raw pos + 1+ c@ 10 = and if pos 2 + to pos then
    then
  repeat
  dec dlen true ;

: parse-http ( buf len -- kind detail )
  0 0 0 0 0 0 0 0 { buf len hend bstart ok sp1 st body blen dec-buf }
  to len to buf
  buf len find-hdr-end to ok to bstart to hend
  ok 0= if out-timeout 0 exit then
  -1 to sp1
  0 to st
  begin st hend < while
    buf st + c@ 32 = if st to sp1 hend to st else st 1+ to st then
  repeat
  sp1 0< if out-timeout 0 exit then
  sp1 1+ to sp1
  begin sp1 hend < while
    buf sp1 + c@ 32 = while sp1 1+ to sp1
  repeat
  0 to st
  begin sp1 hend < while
    buf sp1 + c@ dup [char] 0 >= swap [char] 9 <= and while
    st 10 * buf sp1 + c@ [char] 0 - + to st
    sp1 1+ to sp1
  repeat
  st 0<= if out-timeout 0 exit then
  st 200 <> if out-http-error st exit then

  buf bstart + to body
  len bstart - to blen
  0 to dec-buf
  buf hend s" transfer-encoding:" find-substr-ci 0>=
  buf hend s" chunked" find-substr-ci 0>= and if
    body blen decode-chunked to ok to blen to dec-buf
    ok 0= if out-timeout 0 exit then
    dec-buf to body
  then
  body blen trim-slice parse-sint
  dec-buf 0<> if dec-buf free throw then
  if
    out-ok swap
  else
    drop out-timeout 0
  then ;

: handle-write ( s -- )
  0 0 0 { sl rem n }
  >slot to sl
  sl 6 cells + @ sl 7 cells + @ - to rem
  rem 0<= if
    2 sl 3 cells + !
    exit
  then
  sl cell+ @ sl 5 cells + @ sl 7 cells + @ + rem cw-send to n
  n 0> if
    sl 7 cells + @ n + sl 7 cells + !
    sl 7 cells + @ sl 6 cells + @ >= if
      2 sl 3 cells + !
    then
  else
    n -1 = if
      \ wait for POLLERR or deadline on next poll
    then
  then ;

: handle-read ( s -- )
  0 0 0 0 0 { s sl n rlen rcap kind detail }
  dup to s >slot to sl
  begin
    sl cell+ @ io-scratch 4096 cw-recv to n
    n 0>
  while
    sl 9 cells + @ to rlen
    sl 10 cells + @ to rcap
    rlen n + rcap > if
      begin rlen n + rcap > while rcap 2 * to rcap repeat
      sl 8 cells + @ rcap resize throw sl 8 cells + !
      rcap sl 10 cells + !
    then
    io-scratch sl 8 cells + @ rlen + n cmove
    rlen n + sl 9 cells + !
  repeat
  n 0= if
    sl 8 cells + @ sl 9 cells + @ parse-http to detail to kind
    s kind detail finish-slot
  else
    n -1 = if
      s out-timeout 0 finish-slot
    then
  then ;

: res-before? ( i1 i2 -- flag )
  0 0 { r1 r2 }
  res-addr to r2
  res-addr to r1
  r1 @ r1 cell+ @ r2 @ r2 cell+ @ compare 0< ;

: qsort-res ( lo hi -- )
  0 0 0 { lo hi pivot i j }
  begin lo hi < while
    lo hi + 2/ cells order-arr + @ to pivot
    lo to i
    hi to j
    begin
      begin i cells order-arr + @ pivot res-before? while i 1+ to i repeat
      begin pivot j cells order-arr + @ res-before? while j 1- to j repeat
      i j <= if
        i cells order-arr + @
        j cells order-arr + @
        i cells order-arr + !
        j cells order-arr + !
        i 1+ to i
        j 1- to j
      then
      i j >
    until
    j lo - hi i - < if
      lo j < if lo j recurse then
      i to lo
    else
      i hi < if i hi recurse then
      j to hi
    then
  repeat ;

: run-concurrent ( -- )
  0 0 0 0 0 0 0 0 0 0 0 0 0 0 { k sl nowt minrem rem npoll prc mask s completed failed slp ra checksum }
  cw-ignore-sigpipe
  collect-user-args
  user-arg-count 2 < if
    ." Usage: main.fs <base_url> <jobs_file> [concurrency]" cr
    1 (bye)
  then

  0 get-user-arg parse-base-url
  1 get-user-arg load-jobs
  user-arg-count 3 >= if
    2 get-user-arg parse-uint 1 max 256 min to concurrency
  then

  job-count 0> if
    job-count 4 * cells allocate throw to res-arr
  then
  0 to res-count

  concurrency slot-size * allocate throw to slots-arr
  slots-arr concurrency slot-size * erase
  concurrency 0 ?do
    i >slot to slp
    1024 allocate throw slp 5 cells + !
    16384 allocate throw slp 8 cells + !
    16384 slp 10 cells + !
  loop

  0 to active-count
  0 to next-job
  launch-pending

  begin active-count 0> while
    cw-now-ms to nowt
    50 to minrem
    concurrency 0 ?do
      i >slot to sl
      sl @ 0<> if
        sl 4 cells + @ nowt - to rem
        rem 0<= if
          i out-timeout 0 finish-slot
        else
          rem minrem min to minrem
        then
      then
    loop

    launch-pending
    active-count 0= if leave then

    0 to npoll
    concurrency 0 ?do
      i >slot to sl
      sl @ 0<> if
        sl cell+ @ npoll cells poll-fds + !
        sl 3 cells + @ 1 = if 1 else 0 then npoll cells poll-ww + !
        0 npoll cells poll-masks + !
        i npoll cells poll-slots + !
        npoll 1+ to npoll
      then
    loop

    poll-fds poll-ww poll-masks npoll minrem 1 max 50 min cw-poll-many to prc
    prc 0> if
      npoll 0 ?do
        i cells poll-masks + @ to mask
        mask 0<> if
          i cells poll-slots + @ to s
          s >slot to sl
          sl @ 0<> if
            mask 8 and 0<> if
              s out-timeout 0 finish-slot
            else
              sl 3 cells + @ 1 = mask 1 and 0<> and if
                s handle-write
              else
                sl 3 cells + @ 2 = mask 6 and 0<> and if
                  s handle-read
                then
              then
            then
          then
        then
      loop
    then

    launch-pending
  repeat

  res-count 0> if
    res-count cells allocate throw to order-arr
    res-count 0 ?do i i cells order-arr + ! loop
    0 res-count 1- qsort-res
  then

  0 to completed
  0 to failed
  0 to checksum

  res-count 0 ?do
    i cells order-arr + @ res-addr to ra
    ra @ ra cell+ @ type
    ra 2 cells + @ out-ok = if
      completed 1+ to completed
      ra 3 cells + @ dup checksum + to checksum
      ."  ok " .int cr
    else
      failed 1+ to failed
      ra 2 cells + @ out-http-error = if
        ."  http_error " ra 3 cells + @ .int cr
      else
        ."  timeout" cr
      then
    then
  loop

  ." completed " completed .int ."  failed " failed .int ."  checksum " checksum .int cr

  concurrency 0 ?do
    i >slot to slp
    slp 5 cells + @ free throw
    slp 8 cells + @ free throw
  loop
  slots-arr free throw
  order-arr 0<> if order-arr free throw then
  res-arr 0<> if res-arr free throw then
  jobs-arr 0<> if jobs-arr free throw then
  jobs-buf 0<> if jobs-buf free throw then ;

run-concurrent
bye
