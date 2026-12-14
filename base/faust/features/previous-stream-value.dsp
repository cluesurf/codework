// Reference the previous sample via `letrec` (or 1-sample delay `'` / `prefix`).
// At tick 0 the previous `total` is 0, so `total[0] = input[0]`.
sampleIndex = (+(1) ~ _) - 1;
inputStream = (waveform{2, 5, 3}, min(sampleIndex, 2)) : rdtable;

runningTotal(x) = total
letrec {
    'total = total + x;
};

// Input [2, 5, 3] -> runningTotal outputs [2, 7, 10]
process = runningTotal(inputStream);
