const std = @import("std");

inline fn impossible_disasm() void {
    asm volatile (
        \\ .byte 0x66, 0xB8, 0xEB, 0x05, 0x31, 0xC0, 0x74, 0xFA, 0xE8
    );
}

pub fn main() !void {
    impossible_disasm();
    std.debug.print("Hello, world\n", .{});
}
