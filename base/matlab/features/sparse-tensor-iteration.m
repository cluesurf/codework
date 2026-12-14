% sparse stores CSC compressed matrices; find iterates only over stored nonzeros
rows = [1, 3, 4];
cols = [2, 4, 1];
vals = [5, 7, 2];
M = sparse(rows, cols, vals, 4, 4);

[~, ~, nonzeros] = find(M);
total = 0;
visited = 0;
for k = 1:numel(nonzeros)
    total = total + nonzeros(k);
    visited = visited + 1;
end

assert(total == 14 && visited == 3 && nnz(M) == 3);
