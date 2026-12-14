# Octave manages array storage via deterministic reference counting without a tracing GC
values = [10, 20, 30, 40];
sliceSum = sum(values(2:4));
values(1) = 99;

printf("sliceSum=%d first=%d\n", sliceSum, values(1));
