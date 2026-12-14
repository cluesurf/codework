let minutes = 2m;
let seconds = 30s;
let timeout = duration.fromSeconds(minutes.seconds + seconds.seconds);
let totalMs = timeout.seconds * 1000;

assert(timeout.seconds == 150);
assert(totalMs == 150000);
