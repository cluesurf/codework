int results[2];

fun void compute(int slot, int a, int b) {
    a * b => results[slot];
}

spork ~ compute(0, 6, 7);
spork ~ compute(1, 3, 5);
me.yield();

<<< results[0] + results[1] >>>; // 57
