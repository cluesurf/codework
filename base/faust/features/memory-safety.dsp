// FAUST guarantees memory safety without GC: all tables and delay lines are
// statically allocated at compile time with zero pointers or heap allocation.
samples = waveform{2, 4, 6};

// Bounds-safe read modulo table size; sum [2, 4, 6] -> 12
readAt(i) = (samples, i % 3) : rdtable;
sliceSum = sum(i, 3, readAt(i));

// Delay buffers have fixed compile-time capacities with zero dynamic memory
extended = sliceSum, 8;

process = sliceSum, (extended : par(i, 2, @(2)));
