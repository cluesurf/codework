xquery version "3.1";

let $matrix := [[1, 2, 3], [4, 5, 6]]
let $row-sums := array:for-each($matrix, function($row) {
  fold-left($row?*, 0, function($total, $cell) { $total + $cell })
})
let $grand-total := fold-left($row-sums?*, 0, function($total, $value) { $total + $value })
return map {
  "row-sums": $row-sums,
  "total": $grand-total
}
