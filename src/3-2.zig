const std = @import("std");
pub fn countSquaresRotated(io: std.Io, gpa: std.mem.Allocator) !i64 {
    var buf: [1024]u8 = undefined;
    var stdin_reader = std.Io.File.stdin().reader(io, &buf);
    var reader = &stdin_reader.interface;

    var map: std.ArrayList(std.ArrayList(u8)) = .empty;
    defer {
        for (map.items) |*row| row.deinit(gpa); // each entry's bytes
        map.deinit(gpa); // the outer buffer
    }
    while (try reader.takeDelimiter('\n')) |line| {
        const trimmed = std.mem.trim(u8, line, " \r\t");
        var entry: std.ArrayList(u8) = .empty;
        errdefer entry.deinit(gpa);

        for (trimmed) |c| {
            try switch (c) {
                '#' => entry.append(gpa, 1),
                '.' => entry.append(gpa, 0),
                else => break,
            };
        }
        try map.append(gpa, entry);
    }

    const l = map.items.len;
    const b = map.items[0].items.len;

    var squares: i64 = 0;
    for (0..l - 1) |i| {
        // std.debug.print("i-{}\n", .{i});
        for (0..b - 1) |j| {
            // std.debug.print("j-{}\n", .{j});
            if (map.items[i].items[j] != 1) {
                continue;
            }
            // check right, down and diagonal , sweeping together
            // assuming input is perfectly a square for ease (hack)
            var k: usize = 1;
            while (i + k < l and j + k < b) {
                var r: usize = 0;
                while (i + k + r < l and r <= j) {
                    if (map.items[i + r].items[j + k] == 1 and map.items[i + k].items[j - r] == 1 and map.items[i + k + r].items[j + k - r] == 1) {
                        squares += 1;
                    }
                    r += 1;
                }
                k += 1;
            }
        }
    }
    return squares;
}
