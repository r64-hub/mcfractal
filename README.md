# Minecraft Fractal Generator

A Minecraft datapack that generates beautiful mathematical fractals in-game using only Minecraft's built-in command system (mcfunction). This project demonstrates the intersection of mathematics, computer science, and gaming.

## Project Overview

This datapack enables players to generate and visualize both 2D and 3D fractals directly in Minecraft. The implementation works within Minecraft's technical limitations while still producing mathematically accurate results.

### Key Features

- **2D Fractal Generation:**
  - Mandelbrot Set
  - Julia Set
  - Import custom fractals

- **3D Fractal Generation:**
  - Sierpinski Tetrahedron
  - Menger Sponge
  - Custom 3D patterns

### Technical Challenges

The implementation works around several Minecraft limitations:
- Limited to existing block types for visualization
- Integer-only scoreboard calculations
- Command execution speed constraints

## Installation

1. Create a new Minecraft world
2. Locate your world's save directory (typically `~/.minecraft/saves/[world_name]`)
3. Copy this datapack folder into the `datapacks` directory
4. Type `/reload` in game

## Usage

### 2D Fractals
1. Type `/trigger lobby set 1`
2. Press one of the render buttons to generate the fractal

To import a new fractal's `.mcfunction` file (such as `f_cczcpaczcp.mcfunction`):
1. Place the `.mcfunction` file in the `datapacks/fractal/data/fractal/functions/` directory
2. Reload the world with `/reload` to make the new fractal available
3. Select the fractal by typing `/function equation_set {file="f_cczcpaczcp"}` or the name of your fractal
4. Right click the big red button

Change type of mandelbrot and render it like [here](videos/MCmandelbrots.mkv)...

### 3D Fractals
1. Type `/trigger lobby set 2`
2. Use the command blocks to set the build size (2 or 3 recommended)
3. Place stone blocks to create your pattern (see screenshot below)
4. Press the render button

![clone platform](images/clone_platform.png "clone platform")

Recording of the procedure can be found [here](videos/MCclonebased.mp4).

#### Examples
##### Perpendicular Burning Ship
![Perpendicular Burning Ship](images/perpendicular_ship.png "Perpendicular Burning Ship")

##### Menger Sponge
![Menger Sponge](images/sponge.png "Menger Sponge")

![Menger Sponge](images/sponge_diagonal.png "Menger Sponge")

## Project Information

This project was created as a 7th-grade mathematics and computer science demonstration. It showcases how complex mathematical concepts can be visualized using game mechanics.

### Project Links
- [Source Code](https://github.com/r64-hub/mcfractal)
- Screenshots and videos available in the repository