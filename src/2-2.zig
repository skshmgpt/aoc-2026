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

fn next(c: u8) ?u8 {
    return switch (c) {
        'r' => 'v',
        'o' => 'r',
        'y' => 'o',
        'g' => 'y',
        'b' => 'g',
        'v' => 'b',
        else => null,
    };
}

fn dist(a: u8, b: u8) i64 {
    const x = waypoint(a).?;
    const y = waypoint(b).?;
    var d: i64 = 0;
    if (x <= y) {
        d = 6 - (y - x);
    } else {
        d = x - y;
    }
    return d;
}

pub fn travelDistMax(io: std.Io, gpa: std.mem.Allocator) !i64 {
    var buf: [6]u8 = undefined;
    var stdin_reader = std.Io.File.stdin().readerStreaming(io, &buf);
    var reader = &stdin_reader.interface;

    var buffer: [4096]u8 = undefined;

    var dist_travelled: i64 = 0;

    const key_list: []const u8 = &.{};
    const value_list: []const i32 = &.{};
    var freq_map = try std.array_hash_map.Custom(u8, i32, std.array_hash_map.AutoContext(u8), false).init(gpa, key_list, value_list);
    defer freq_map.deinit(gpa);

    while (true) {
        const n = try reader.readSliceShort(&buffer);
        if (n == 0) break;
        const chunk = buffer[0..n];
        for (chunk) |code| {
            if (code == '\n' or code == '\r') continue;
            const val = freq_map.get(code);
            var value: i32 = 0;
            if (val) |v| {
                value = v;
            }
            value += 1;
            try freq_map.put(gpa, code, value);
        }
        if (n < buffer.len) break;
    }
    var cur_pos: u8 = 'r';
    var next_best: u8 = 'v';
    while (next_best != 'r') {
        const c = cur_pos;
        if (freq_map.get(c)) |v| {
            std.debug.print("{c}\n", .{c});
            dist_travelled += v * 6;
            _ = freq_map.swapRemove(c);
            std.debug.print("dist-{}\n", .{dist_travelled});
        } else {
            continue;
        }
        next_best = next(cur_pos).?;
        while (true) {
            std.debug.print("cp - {c}\n", .{cur_pos});
            std.debug.print("next best - {c}\n", .{next_best});
            if (freq_map.get(next_best)) |v| {
                const d = dist(next_best, cur_pos);
                dist_travelled += d;
                try freq_map.put(gpa, next_best, v - 1);
                break;
            } else {
                next_best = next(next_best).?;
                if (next_best == cur_pos) {
                    next_best = 'r';
                    break;
                }
            }
        }
        cur_pos = next_best;
    }
    return dist_travelled;
}
