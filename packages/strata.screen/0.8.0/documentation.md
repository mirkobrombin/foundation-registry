# Foundation API Reference

## Package `strata.screen`

### Types

#### `Box`

```foundation
struct Box
```

Fields:

- `Fill Color`
- `Radius f64 = 0.0`
- `Border f64 = 0.0`
- `Edge Color = Color { R = 0.0 G = 0.0 B = 0.0 A = 0.0 }`
- `Blur f64 = 0.0`

  Width of the soft edge, for shadows and glows.

#### `Canvas`

Collects shapes for one frame and draws them over an image. Coordinates are pixels from the top left.

```foundation
struct Canvas
```

##### Methods

###### `Begin`

Starts a frame. The slot comes from Device.Slot after Device.Begin.

```foundation
fn Begin(&self, slot u32, width u32, height u32) void
```

###### `Box`

```foundation
fn Box(&self, area Rect, look Box) void
```

###### `Center`

```foundation
fn Center(&self, x f64, y f64, size f64, weight Weight, color Color, value String) void
```

###### `Clip`

Limits the following shapes to an area inside the current one and returns the previous limit.

```foundation
fn Clip(&self, area Rect) Rect
```

###### `Draw`

Draws the collected shapes over an image.

```foundation
fn Draw(&self, &device Device, target u32, width u32, height u32) void
```

###### `Fill`

```foundation
fn Fill(&self, area Rect, color Color, radius f64) void
```

###### `Flat`

Ends the turn of Tilt.

```foundation
fn Flat(&self) void
```

###### `Height`

```foundation
fn Height(self) f64
```

###### `Line`

```foundation
fn Line(&self, ax f64, ay f64, bx f64, by f64, thickness f64, color Color) void
```

###### `Mark`

Draws the letter of cubes that stands for the engine. X and y are its middle, tall is its height.

```foundation
fn Mark(&self, x f64, y f64, tall f64) void
```

###### `Measure`

```foundation
fn Measure(self, size f64, weight Weight, value String) f64
```

###### `Picture`

```foundation
fn Picture(&self, image u32, area Rect, tint Color, radius f64) void
```

###### `Plate`

```foundation
fn Plate(&self, plate Plate, color Color) void
```

###### `PlateBehind`

Fills the part of a plate behind a line: the angle that it looks to, and how far it is from the middle.

```foundation
fn PlateBehind(&self, plate Plate, angle f64, far f64, color Color) void
```

###### `PlateFrame`

Draws the line along the sides of a plate.

```foundation
fn PlateFrame(&self, plate Plate, line f64, color Color) void
```

###### `PlateGlow`

Lights a plate around a point as far as a distance.

```foundation
fn PlateGlow(&self, plate Plate, x f64, y f64, far f64, color Color) void
```

###### `PlateWave`

Fills a circle around a point that stays inside of a plate.

```foundation
fn PlateWave(&self, plate Plate, x f64, y f64, far f64, color Color) void
```

###### `Print`

Draws the collected shapes on one cleared layer of an image and waits for it. For pictures made while loading.

```foundation
fn Print(&self, &device Device, target u32, layer u32, width u32, height u32) void
```

###### `Quad`

Fills a shape with four corners, given in turn. It grows by the given width on every side.

```foundation
fn Quad(&self, corners [8]f64, grow f64, color Color) void
```

###### `Restore`

Restores a limit returned by Clip.

```foundation
fn Restore(&self, area Rect) void
```

###### `Right`

```foundation
fn Right(&self, x f64, y f64, size f64, weight Weight, color Color, value String) void
```

###### `Ring`

Draws part of a ring. Angles are turns, clockwise from the top.

```foundation
fn Ring(&self, x f64, y f64, radius f64, thickness f64, from f64, to f64, color Color) void
```

###### `Ruler`

```foundation
fn Ruler(self) Ruler
```

###### `Text`

Draws one line of text with its baseline at y and returns its width.

```foundation
fn Text(&self, x f64, y f64, size f64, weight Weight, color Color, value String) f64
```

###### `Tilt`

Turns the following shapes like a panel in space around an upright line through x and y, seen from the given distance.
A positive turn moves the right side away.

```foundation
fn Tilt(&self, x f64, y f64, turn f64, distance f64) void
```

###### `Under`

The point of the leaning panel that appears at a position of the canvas.

```foundation
fn Under(self, x f64, y f64) [2]f64
```

###### `Width`

```foundation
fn Width(self) f64
```

###### `Wire`

Draws a smooth curve that leaves and arrives horizontally.

```foundation
fn Wire(&self, ax f64, ay f64, bx f64, by f64, thickness f64, color Color) void
```

#### `Color`

```foundation
struct Color
```

Fields:

- `R f64`
- `G f64`
- `B f64`
- `A f64 = 1.0`

##### Methods

###### `Fade`

```foundation
fn Fade(self, amount f64) Color
```

###### `Mix`

```foundation
fn Mix(self, other Color, amount f64) Color
```

#### `Plate`

A box that can lean and lose its upper right corner.

```foundation
struct Plate
```

Fields:

- `Area Rect`
- `Round f64 = 0.0`
- `Corner f64 = 0.0`

  The radius of the upper right corner.
- `Cut f64 = 0.0`

  The size of the cut of that corner.
- `Lean f64 = 0.0`

  How far it goes to the right for each pixel of its height.

#### `Rect`

```foundation
struct Rect
```

Fields:

- `X f64`
- `Y f64`
- `W f64`
- `H f64`

##### Methods

###### `Holds`

```foundation
fn Holds(self, x f64, y f64) bool
```

###### `Inset`

```foundation
fn Inset(self, amount f64) Rect
```

#### `Ruler`

The widths of the letters of a canvas, for a program that arranges texts while the canvas draws something else.

```foundation
struct Ruler
```

##### Methods

###### `Measure`

```foundation
fn Measure(self, size f64, weight Weight, value String) f64
```

### Enums

#### `Weight`

```foundation
enum Weight
```

Variants:

- `Regular`
- `Bold`

### Functions

#### `Area`

```foundation
fn Area(x f64, y f64, w f64, h f64) Rect
```

#### `Clear`

```foundation
fn Clear() Color
```

#### `Gray`

```foundation
fn Gray(level f64) Color
```

#### `NewCanvas`

Loads two weights of a TrueType font and prepares drawing.

```foundation
fn NewCanvas(&device Device, shaders String, regular String, bold String) Result<Canvas, String>
```
