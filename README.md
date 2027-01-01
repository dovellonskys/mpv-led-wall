# MPV LED WALL

### Real-time LED Display Simulation using GLSL Shaders

**Powered by ChatGPT**

An experimental project that transforms ordinary video playback into a simulated LED wall display using custom GLSL shaders and the mpv media player.

## Features

- Circular LED emitters.
- RGB subpixel simulation.
- Adjustable pixel pitch through shader parameters.
- Real-time GPU processing.
- Optional activation through keyboard shortcuts.

## Included shaders

### LED_WALL.glsl
Simulates a display made of circular luminous pixels.

### LED_WALL_RGB.glsl
Simulates individual red, green and blue emitters arranged in a triangular pattern.

## Keyboard controls

| Key | Action |
|---|---|
| F5 | Activate RGB LED WALL |
| F6 | Activate classic LED WALL |
| F7 | Disable shaders and restore original video |

## Windows installation

1. Install the mpv media player.
2. Open `%APPDATA%\mpv`.
3. Copy the `shaders` folder into that directory.
4. Copy `config/input.conf` into `%APPDATA%\mpv\input.conf`.
5. Restart mpv.

Open any video normally. The LED effects are optional and are activated only when pressing F5 or F6.

F7 restores normal playback.

## Technical details

The project uses custom GLSL shaders executed by mpv through its GPU rendering pipeline.

The effect simulates the visual appearance of LED display panels. It does not reproduce the physical brightness or outdoor performance of real LED hardware.

## Credits

Concept and experimentation: Human-AI collaboration.

Shader development and technical assistance: **Powered by ChatGPT**.

Project contributors are welcome.
