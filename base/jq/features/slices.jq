[10, 20, 30, 40, 50] as $elements
| $elements[1:4] as $middle
| { slice: $middle, total: ($middle | add) }
