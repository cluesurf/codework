comment Counted loop sums squares of 1 through 5 inclusively;
vars i total;
0 -> total;
for i from 1 by 1 to 5 do
  total + i * i -> total
close;
total =>
