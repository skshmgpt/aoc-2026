const std = @import("std");
const Io = std.Io;

const aoc_26 = @import("aoc_26");
const mostOftenMultiplied = @import("1-1.zig").mostOftenMultiplied;
const leastOftenMultiplied = @import("1-2.zig").leastOftenMultiplied;
const travelDist = @import("2-1.zig").travelDist;
const travelDistMax = @import("2-2.zig").travelDistMax;
const countSquares = @import("3-1.zig").countSquares;
const countSquaresRotated = @import("3-2.zig").countSquaresRotated;
pub fn main(init: std.process.Init) !void {
    // Prints to stderr, unbuffered, ignoring potential errors.
    std.debug.print("All your {s} are belong to us.\n", .{"codebase"});
    const io = init.io;
    const gpa = init.gpa;
    const res = try countSquaresRotated(io, gpa);
    std.debug.print("{}", .{res});
}
