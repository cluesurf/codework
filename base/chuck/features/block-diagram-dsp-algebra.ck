// One-pole feedback filter: y[n] = x[n] + 0.5 * y[n - 1]
Impulse imp => Gain sum => blackhole;
sum => DelayL fbDelay => Gain fbGain => sum;
1::samp => fbDelay.max;
1::samp => fbDelay.delay;
0.5 => fbGain.gain;

1.0 => imp.next;
for (0 => int i; i < 4; i++) {
    1::samp => now;
    <<< sum.last() >>>; // 1.0, 0.5, 0.25, 0.125
}
