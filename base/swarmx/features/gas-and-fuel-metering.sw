module fuel_demo

// Executed in SwarmX's fuel-metered wasmi runtime: `swarmx run fuel_demo.sw --fuel 500`
// spin(5) completes cleanly; spin(100000) traps deterministically with out-of-fuel.
pub def spin(n: int) -> int {
    let mut total = 0
    let mut i = 0
    while i < n {
        total += i
        i += 1
    }
    return total
}

test "spin within fuel budget" {
    assert spin(5) == 10
}
