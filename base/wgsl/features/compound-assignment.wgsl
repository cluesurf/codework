var<private> callCounter: u32 = 0u;

fn getIndex() -> u32 {
    callCounter += 1u;
    return 1u;
}

fn bumpSlot(counts: ptr<function, array<i32, 3>>) {
    (*counts)[getIndex()] += 5;
}
