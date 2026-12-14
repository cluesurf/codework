#import "Basic";

Counting_Allocator :: struct {
    backing: Allocator;
    count:   int;
}

counting_alloc_proc :: (mode: Allocator_Mode, size: s64, old_size: s64, old_memory: *void, allocator_data: *void) -> *void {
    state := cast(*Counting_Allocator) allocator_data;
    if mode == .ALLOCATE state.count += 1;
    return state.backing.proc(mode, size, old_size, old_memory, state.backing.data);
}

allocate_tag :: (name: string) -> string {
    return sprint("tag:%", name);
}

main :: () {
    counter := Counting_Allocator.{ backing = context.allocator };
    scoped := context;
    scoped.allocator = Allocator.{ proc = counting_alloc_proc, data = *counter };

    push_context scoped {
        alpha := allocate_tag("alpha");
        defer free(alpha);
        print("% allocations=%\n", alpha, counter.count);
    }

    beta := allocate_tag("beta");
    defer free(beta);
    print("% allocations=%\n", beta, counter.count);
}
