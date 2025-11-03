const std = @import("std");
const rl = @import("raylib");

pub fn main() anyerror!void {
    const screenWidth = 1000;
    const screenHeight = 800;

    rl.initWindow(screenWidth, screenHeight, "engine");
    rl.setWindowFocused();
    // I want to set the mix size of the engine
    // rl.setWindowMaxSize(, height: i32)
    defer rl.closeWindow(); // Close window and OpenGL context

    rl.setTargetFPS(60); // Set our game to run at 60 frames-per-second

    var camera = rl.Camera{
        .position = .init(10, 10, 10),
        .target = .init(0, 0, 0),
        .up = .init(0, 1, 0),
        .fovy = 45,
        .projection = .perspective,
    };

    const cubePosition = rl.Vector3.init(0, 0, 0);

    // Main game loop
    while (!rl.windowShouldClose()) {
        camera.update(.free);

        if (rl.isKeyPressed(.z)) {
            camera.target = .init(0, 0, 0);
        }

        rl.beginDrawing();
        defer rl.endDrawing();

        rl.clearBackground(.blue);

        {
            camera.begin();
            defer camera.end();
            rl.drawCube(cubePosition, 20, 20, 20, .black);
            rl.drawCubeWires(cubePosition, 20, 20, 20, .green);
        }
    }
}
