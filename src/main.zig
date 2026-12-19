const std = @import("std");

pub fn main(init: std.process.Init) !void {
    const stdout = std.Io.File.stdout();
    try stdout.writeStreamingAll(init.io, "tmdbz is a Zig library. Run `zig build test` to validate it.\n");
}
