const std = @import("std");
pub fn mostOftenMultiplied(io: std.Io, allocator: std.mem.Allocator) !i64 {
    var buf: [6]u8 = undefined;
    var stdin_reader = std.Io.File.stdin().reader(io, &buf);
    var reader = &stdin_reader.interface;
    const key_list: []const i32 = &.{};
    const value_list: []const i32 = &.{};
    var freq_map = try std.array_hash_map.Custom(i32, i32, std.array_hash_map.AutoContext(i32), false).init(allocator, key_list, value_list);
    defer freq_map.deinit(allocator);

    var fhf: i32 = 0;
    var shf: i32 = 0;
    var thf: i32 = 0;

    var first: i32 = 0;
    var second: i32 = 0;
    var third: i32 = 0;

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

        if (val > thf and val > shf and val > fhf) {
            thf = shf;
            third = second;
            shf = fhf;
            second = first;
            fhf = val;
            first = n;
        } else if (val > thf and val > shf) {
            thf = shf;
            third = second;
            shf = val;
            second = n;
        } else if (val > thf) {
            thf = val;
            third = n;
        }
    }
    std.debug.print("{}, {}, {}", .{ fhf, shf, thf });
    return first * second * third;
}
