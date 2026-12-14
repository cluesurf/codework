module fixit_demo

// `swarmx check fixit_demo.sw` reports exact line/column spans with fixes:
//   line 7: cannot mutate immutable binding `count` -> fix: `let mut count = 1`
//   line 9: unknown identifier `totalCout` -> fix: rename to `totalCount`
pub def broken() -> int {
    let count = 1
    count = 2
    let totalCount = count + 10
    return totalCout
}
