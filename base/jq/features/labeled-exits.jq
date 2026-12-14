def findInGrid($grid; $target):
  first(
    label $outer
    | range($grid | length) as $row
    | range($grid[$row] | length) as $col
    | if $grid[$row][$col] == $target then
        [$row, $col], break $outer
      else
        empty
      end
  );

findInGrid([[1, 2, 3], [4, 5, 6]]; 5)
