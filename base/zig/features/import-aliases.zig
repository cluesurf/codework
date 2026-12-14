const std = @import("std");

// In multi-file projects: const json_parser = @import("json_parser.zig");
const json_parser = struct {
    pub fn parse(input: []const u8) []const u8 {
        _ = input;
        return "json_ok";
    }
};

const toml_parser = struct {
    pub fn parse(input: []const u8) []const u8 {
        _ = input;
        return "toml_ok";
    }
};

const parseJson = json_parser.parse;
const parseToml = toml_parser.parse;

pub fn main() void {
    std.debug.print("{s} {s}\n", .{ parseJson("{}"), parseToml("a = 1") });
}
