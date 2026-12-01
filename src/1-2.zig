const std = @import("std");
pub fn leastOftenMultiplied(io: std.Io, allocator: std.mem.Allocator) !i64 {
    var buf: [6]u8 = undefined;
    var stdin_reader = std.Io.File.stdin().reader(io, &buf);
    var reader = &stdin_reader.interface;
    const key_list: []const i32 = &.{};
    const value_list: []const i32 = &.{};
    var freq_map = try std.array_hash_map.Custom(i32, i32, std.array_hash_map.AutoContext(i32), false).init(allocator, key_list, value_list);
    defer freq_map.deinit(allocator);

    var flf: i32 = std.math.maxInt(i32);
    var slf: i32 = std.math.maxInt(i32);
    var tlf: i32 = std.math.maxInt(i32);

    var first: i32 = 1;
    var second: i32 = 1;
    var third: i32 = 1;

    while (try reader.takeDelimiter('\n')) |line| {
        const trimmed = std.mem.trim(u8, line, " \r\t");
        const n = try std.fmt.parseInt(i32, trimmed, 10);
        const v = freq_map.get(n);
        var val: i32 = 0;
        if (v) |value| {
            val = value;
        }
        val += 1;
        try freq_map.put(allocator, n, val);
    }

    for (freq_map.keys(), freq_map.values()) |n, val| {
        if (val < tlf and val < slf and val < flf) {
            tlf = slf;
            third = second;
            slf = flf;
            second = first;
            flf = val;
            first = n;
        } else if (val < tlf and val < slf) {
            tlf = slf;
            third = second;
            slf = val;
            second = n;
        } else if (val < tlf) {
            tlf = val;
            third = n;
        }
        std.debug.print("K-{}, V-{}\n", .{ n, val });
        std.debug.print("flf-{}, slf-{}, tlf-{}\n", .{ flf, slf, tlf });
    }
    std.debug.print("{}, {}, {}", .{ first, second, third });
    return first * second * third;
}
