values = [10, 20, 30, 40, 50];
mask = [1, 0, 1, 0, 1] <> 0;
selected = values(mask); // [10, 30, 50]
disp(selected);
