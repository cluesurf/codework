const values = [3, 1, 4, 1, 5];
const runningSums = + scan values;
const runningProds = * scan [1, 2, 3, 4];

assert(runningSums[4] == 14);
assert(runningProds[3] == 24);
writeln(runningSums);
writeln(runningProds);
