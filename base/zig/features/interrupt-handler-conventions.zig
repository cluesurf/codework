// Compile for bare-metal target: zig build-obj -target x86_64-freestanding timer.zig
var tick_count: u32 = 0;

export fn timerInterruptHandler() callconv(.interrupt) void {
    const volatile_ticks: *volatile u32 = &tick_count;
    volatile_ticks.* += 1;
}
