var<private> probeCount: u32 = 0u;

fn probeSideEffect() -> bool {
    probeCount += 1u;
    return true;
}

fn safeDivides(divisor: i32, dividend: i32) -> bool {
    return (divisor != 0) && ((dividend % divisor) == 0);
}

fn runShortCircuit() -> vec2<u32> {
    let safe = safeDivides(0, 10);
    let skipped = true || probeSideEffect();
    return vec2<u32>(select(0u, 1u, safe || skipped), probeCount);
}
