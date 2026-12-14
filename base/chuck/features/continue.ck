[3, -1, 4, -2, 5] @=> int items[];
0 => int total;

for (0 => int i; i < items.size(); i++) {
    if (items[i] < 0) {
        continue;
    }
    items[i] +=> total;
}

<<< total >>>; // 12
