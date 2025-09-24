const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});
    
    const exe = b.addExecutable(.{
        .name = "simtouch",
        .root_source_file = b.path("simtouch.zig"),
        .target = target,
        .optimize = optimize,
    });
    
    // Link macOS frameworks
    exe.linkFramework("CoreGraphics");
    exe.linkFramework("ApplicationServices");
    exe.linkFramework("Foundation");
    exe.linkSystemLibrary("c");
    
    b.installArtifact(exe);
    
    // Create run command
    const run_cmd = b.addRunArtifact(exe);
    run_cmd.step.dependOn(b.getInstallStep());
    
    if (b.args) |args| {
        run_cmd.addArgs(args);
    }
    
    const run_step = b.step("run", "Run the app");
    run_step.dependOn(&run_cmd.step);
}