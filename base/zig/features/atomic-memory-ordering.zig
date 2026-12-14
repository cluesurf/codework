const std = @import("std");

const Channel = struct {
    payload: i32 = 0,
    ready: std.atomic.Value(bool) = std.atomic.Value(bool).init(false),
};

fn producer(channel: *Channel) void {
    channel.payload = 42;
    channel.ready.store(true, .release);
}

fn consumer(channel: *Channel, observed: *i32) void {
    while (!channel.ready.load(.acquire)) {
        std.atomic.spinLoopHint();
    }
    observed.* = channel.payload;
}

pub fn main() !void {
    var channel: Channel = .{};
    var observed: i32 = 0;
    const producer_thread = try std.Thread.spawn(.{}, producer, .{&channel});
    const consumer_thread = try std.Thread.spawn(.{}, consumer, .{ &channel, &observed });
    producer_thread.join();
    consumer_thread.join();
    std.debug.print("{d}\n", .{observed});
}
