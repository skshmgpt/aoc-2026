const std = @import("std");
fn waypoint(c: u8) ?u8 {
    return switch (c) {
        'r' => 1,
        'o' => 2,
        'y' => 3,
        'g' => 4,
        'b' => 5,
        'v' => 6,
        else => null,
    };
}

pub fn travelDist(io: std.Io, _: std.mem.Allocator) !i64 {
    var buf: [6]u8 = undefined;
    var stdin_reader = std.Io.File.stdin().readerStreaming(io, &buf);
    var reader = &stdin_reader.interface;

    var buffer: [4096]u8 = undefined;

    var cur_pos: u8 = 'r'; // starting from red
    var dist_travelled: i64 = 0;

    while (true) {
        const n = try reader.readSliceShort(&buffer);
        if (n == 0) break;
        const chunk = buffer[0..n];
        for (chunk) |code| {
            if (code == '\n' or code == '\r') continue;
            std.debug.print("{c}-{c}\n", .{ code, cur_pos });
            const a = waypoint(code).?;
            const b = waypoint(cur_pos).?;
            var dist: i64 = 0;
            if (a <= b) {
                dist = 6 - (b - a);
            } else {
                dist = a - b;
            }
            dist_travelled += dist;
            cur_pos = code;
        }
        if (n < buffer.len) break;
    }
    return dist_travelled;
}
