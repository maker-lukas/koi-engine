# Koi Engine

> A 3D koi pond wallpaper for Hyprland, built with Quickshell and Qt Quick3D.

![preview](docs/preview.gif)

Koi engine renders a procedurally animated koi fish swimming in your
desktop in the wlroots background layer. The koi follows a 12 segment skeleton
simulation which drives a 3D model, and the scene is shaded with cel shading and ink outline styling.

## Features

- 3D koi with a 12 bone rig, skinned and posed with a swimming simulation
- fish like motion: traveling tail wave, real fish based beat frequency, turn
  leaning, and boundarys so it never leaves the screen
- Cel/toon shader with rim light and an ink outline
- Ink like outlined lily pads spreaded in each corner
- Renders on all monitors as a click through background layer

## Requirements

- A wlroots compositor with layer-shell support (developed on **Hyprland**)
- [Quickshell](https://quickshell.org/)
- Qt 6 with Qt Quick 3D (`qt6-quick3d`)
- `qsb` / Qt Shader Tools (`qt6-shadertools`) for runtime shader compilation

## Installation

Clone into your Quickshell config directory:

```sh
git clone https://github.com/maker-lukas/koi-engine ~/.config/quickshell/koi
```

Then start it from your Hyprland config:

```sh
# ~/.config/hypr/hyprland.conf
exec-once = qs -c koi
```

Or run it directly without a config folder:

```sh
qs -p ~/.config/quickshell/koi
```

Important: stop any other wallpaper daemon (hyprpaper, swaybg, etc, etc)
first, it runs on the same background layer and will cover the pond.

Made by Lukas with <3