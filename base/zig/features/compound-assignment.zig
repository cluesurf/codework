const std = @import("std");

const IndexTracker = struct {
    call_counter: usize = 0,

    fn getIndex(self: *IndexTracker) usize {
        self.call_counter += 1;
        return 1;
    }
};

fn bumpSlot(counts: []i32, tracker: *IndexTracker) void {
    counts[tracker.getIndex()] += 5;
}

pub fn main() void {
    var counts = [_]i32{ 10, 20 };
    var tracker = IndexTracker{};
    bumpSlot(&counts, &tracker);
    std.debug.print("[{d}, {d}] calls={d}\n", .{
        counts[0],
        counts[1],
        tracker.call_counter,
    });
}
