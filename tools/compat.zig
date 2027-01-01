// TODO(zig-0.18): Inline walker.deinit(io) once all supported versions take io.
/// Release the snapshot walker using the cleanup signature provided by Zig.
pub fn deinitWalker(walker: *std.Io.Dir.Walker, io: std.Io) void {
    if (@TypeOf(std.Io.Dir.Walker.deinit) == fn (*std.Io.Dir.Walker, std.Io) void) {
        walker.deinit(io);
    } else {
        walker.deinit();
    }
}

const std = @import("std");
