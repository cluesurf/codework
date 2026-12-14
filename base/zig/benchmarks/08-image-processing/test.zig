const std = @import("std");
const code = @import("code.zig");

pub fn main(init: std.process.Init) !void {
    const allocator = init.gpa;
    const io = init.io;
    const args = try init.minimal.args.toSlice(init.arena.allocator());

    if (args.len < 5) {
        try std.Io.File.stderr().writeStreamingAll(
            io,
            "Usage: main <input_ppm> <output_pgm> <out_width> <out_height> [workers]\n",
        );
        std.process.exit(1);
    }

    const input_path = args[1];
    const output_path = args[2];
    const out_w = try std.fmt.parseInt(usize, args[3], 10);
    const out_h = try std.fmt.parseInt(usize, args[4], 10);
    const workers: usize = if (args.len > 5)
        @max(@as(usize, 1), try std.fmt.parseInt(usize, args[5], 10))
    else
        1;

    const raw = try std.Io.Dir.cwd().readFileAlloc(io, input_path, allocator, .unlimited);
    defer allocator.free(raw);

    const image = try code.processImage(allocator, raw, out_w, out_h, workers);
    defer allocator.free(image.pixels);

    const out_file = try std.Io.Dir.cwd().createFile(io, output_path, .{});
    defer out_file.close(io);
    var header_buf: [128]u8 = undefined;
    const pgm_header = try std.fmt.bufPrint(&header_buf, "P5\n{d} {d}\n255\n", .{ image.width, image.height });
    try out_file.writeStreamingAll(io, pgm_header);
    try out_file.writeStreamingAll(io, image.pixels);

    var stdout_buf: [1024]u8 = undefined;
    var stdout_writer = std.Io.File.stdout().writerStreaming(io, &stdout_buf);
    try stdout_writer.interface.print(
        "dimensions {d}x{d} min {d} max {d} mean {d:.4} sum {d}\n",
        .{ image.width, image.height, image.min_byte, image.max_byte, image.mean, image.pixel_sum },
    );
    try stdout_writer.interface.flush();
}
