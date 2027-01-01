# MPV LED WALL

### Real-time LED Display Simulation using GLSL Shaders

**Powered by ChatGPT**

An experimental project that transforms ordinary video playback into a simulated LED wall display using custom GLSL shaders and the mpv media player.

## Features

- Circular LED emitters.
- RGB subpixel simulation.
- Customizable pixel pitch by editing shader constants.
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

### Requirements

- Windows.
- mpv media player with GLSL shader support.
- A compatible GPU rendering backend.

### Installation

1. Download and install [mpv](https://mpv.io/installation/).
2. Download this repository using **Code → Download ZIP**.
3. Extract the ZIP archive.
4. Open the mpv configuration directory by entering `%APPDATA%\mpv` in Windows File Explorer.
5. If the `mpv` folder does not exist, create it.
6. Copy the `shaders` folder from this project into the mpv configuration directory.
7. Open the `config/input.conf` file included in this project.
8. Copy its three keyboard shortcut lines into your own `%APPDATA%\mpv\input.conf` file.

**Important:** If `input.conf` already exists, append the three lines instead of replacing the existing file.

### Keyboard controls

| Key | Action |
|---|---|
| F5 | Activate RGB LED WALL |
| F6 | Activate classic LED WALL |
| F7 | Disable shaders and restore original video |

Restart mpv after installation. Open any video normally and activate the LED effects whenever you want using the keyboard shortcuts.

The shaders are optional and do not alter normal playback unless activated.

## Technical details

The project uses custom GLSL shaders executed by mpv through its GPU rendering pipeline.

The effect simulates the visual appearance of LED display panels. It does not reproduce the physical brightness or outdoor performance of real LED hardware.

## Credits

Concept and experimentation: Human-AI collaboration.

Shader development and technical assistance: **Powered by ChatGPT**.

Project contributors are welcome.
