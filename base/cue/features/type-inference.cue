// Concrete values carry their inferred lattice types automatically without manual annotations.
import "list"

nums:    [1, 2, 3]
doubled: [for x in nums {x * 2}] // [2, 4, 6]
total:   list.Sum(doubled)       // 12
