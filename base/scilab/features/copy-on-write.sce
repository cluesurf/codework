original = [10, 20, 30];
copy = original; // shares backing storage until written
copy(1) = 99;    // clones lazily on mutation
disp(original);  // 10  20  30
disp(copy);      // 99  20  30
