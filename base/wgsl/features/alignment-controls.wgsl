struct CacheLineCounter {
    @align(64) countLow: u32,
    countHigh: u32,
}

@group(0) @binding(0) var<storage, read_write> counters: array<CacheLineCounter>;

@compute @workgroup_size(1)
fn bump(@builtin(global_invocation_id) gid: vec3<u32>) {
    counters[gid.x].countLow += 1u;
}
