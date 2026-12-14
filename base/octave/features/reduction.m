matrix = [1, 2, 3; 4, 5, 6];
rowSums = sum(matrix, 2);
grandTotal = sum(matrix(:));

disp(rowSums.');
printf("total=%d\n", grandTotal);
