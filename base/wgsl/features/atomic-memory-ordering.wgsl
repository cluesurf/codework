var<workgroup> payload: i32;
var<workgroup> ready: atomic<u32>;

@compute @workgroup_size(2)
fn publishConsume(@builtin(local_invocation_index) tid: u32) {
    if (tid == 0u) {
        payload = 42;
        workgroupBarrier();
        atomicStore(&ready, 1u);
    } else {
        workgroupBarrier();
        if (atomicLoad(&ready) == 1u) {
            _ = payload;
        }
    }
}
