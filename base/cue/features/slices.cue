// list.Slice extracts the contiguous sub-range [1, 4) for summation.
import "list"

items:  [10, 20, 30, 40, 50]
middle: list.Slice(items, 1, 4) // [20, 30, 40]
total:  list.Sum(middle)        // 90
