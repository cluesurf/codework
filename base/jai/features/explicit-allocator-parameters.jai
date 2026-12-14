#import "Basic";

Fixed_Buffer :: struct { data: [] u8; used: s64; }

fixed_alloc_proc :: (mode: Allocator_Mode, size: s64, old_size: s64, old_memory: *void, data: *void) -> *void {
    buffer := cast(*Fixed_Buffer) data;
    if mode != .ALLOCATE || buffer.used + size > buffer.data.count return null;
    ptr := *buffer.data[buffer.used];
    buffer.used += size;
    return ptr;
}

join_with_dash :: (allocator: Allocator, left: string, right: string) -> string, bool {
    total := left.count + 1 + right.count;
    bytes := cast(*u8) allocator.proc(.ALLOCATE, total, 0, null, allocator.data);
    if !bytes return "", false;
    memcpy(bytes, left.data, left.count);
    bytes[left.count] = #char "-";
    memcpy(bytes + left.count + 1, right.data, right.count);
    return string.{ count = total, data = bytes }, true;
}

main :: () {
    ok_storage: [64] u8;
    ok_buffer := Fixed_Buffer.{ data = ok_storage };
    joined, ok := join_with_dash(Allocator.{ proc = fixed_alloc_proc, data = *ok_buffer }, "foo", "bar");
    tiny_storage: [2] u8;
    tiny_buffer := Fixed_Buffer.{ data = tiny_storage };
    _, oom_ok := join_with_dash(Allocator.{ proc = fixed_alloc_proc, data = *tiny_buffer }, "foo", "bar");
    print("ok=% (%) oom_ok=%\n", ok, joined, oom_ok);
}
