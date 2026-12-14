[10, 20, 30, 40] @=> int data[];
[true, false, true, false] @=> int mask[];
int subClocked[0];
int heldBase[0];
0 => int last;

for (0 => int i; i < data.size(); i++) {
    if (mask[i]) {
        data[i] => last;
        subClocked << data[i];
    }
    heldBase << last;
    1::samp => now;
}
<<< subClocked.size(), heldBase[3] >>>; // 2 30
