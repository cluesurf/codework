values = [10, 20, 30, 40, 50];
mask = logical([1, 0, 1, 0, 1]);
filtered = values(mask);

disp(filtered);
