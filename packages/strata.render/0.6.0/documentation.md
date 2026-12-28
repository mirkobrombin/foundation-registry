# Foundation API Reference

## Package `strata.render`

### Types

#### `Camera`

/ What the picture shows. Sun points toward the light and Seconds drives wind, water and clouds.

```foundation
struct Camera
```

Fields:

- `Eye Vec3`
- `Frame Axes`
- `Lens f64 = 1.5`

  / Height of the view at a distance of one is 2 / Lens.
- `Sun Vec3`
- `Light f64 = 20.0`

  / Strength of the sun, or of the moon at night.
- `Exposure f64 = 0.0`

  / Highest exposure, so that nights stay dark. Zero leaves it free.
- `Rain f64 = 0.0`
- `Wet f64 = 0.0`
- `Seconds f64 = 0.0`

#### `Lamp`

```foundation
struct Lamp
```

Fields:

- `Position Vec3`
- `Color Vec3`
- `Range f64 = 20.0`
- `Size f64 = 0.05`

  / Radius of the source in meters.
- `Aim Vec3 = math.Vec3 { X = 0.0 Y = -1.0 Z = 0.0 }`
- `Cone f64 = -1.0`

  / Cosine of the half angle, or -1 for light in every direction.

#### `Model`

/ Triangles of a model file in a box from -1 to 1. Three vertices make a triangle and eight numbers a vertex: place, packed
/ color, normal, and packed roughness, metal and light.

```foundation
struct Model
```

Fields:

- `Vertices Vec<f64>`
- `Size Vec3`

  / Size in meters as the file has it.

#### `Pose`

/ Placement and state of a car. Paint is a linear color, Lamps turns the headlamps on.

```foundation
struct Pose
```

Fields:

- `Position Vec3`
- `Yaw f64 = 0.0`
- `Pitch f64 = 0.0`
- `Roll f64 = 0.0`
- `Steer f64 = 0.0`
- `Spin f64 = 0.0`
- `Brake f64 = 0.0`
- `Lamps f64 = 0.0`
- `Paint Vec3 = math.Vec3 { X = 0.46 Y = 0.010 Z = 0.012 }`

#### `Renderer`

/ Draws the alpine valley with cars, solids and lamps into a display image.

```foundation
struct Renderer
```

Fields:

- `Budget f64 = 0.0`

  / Time that the GPU may spend on a frame, in milliseconds, or zero to keep the resolution.

##### Methods

###### `Begin`

/ Starts a frame and returns its slot. Solids and lamps are added between Begin and Show.

```foundation
fn Begin(&self, &device Device) u32
```

###### `Cut`

/ Forgets earlier frames, so the next one can show another place.

```foundation
fn Cut(&self) void
```

###### `Display`

/ Image that holds the finished frame.

```foundation
fn Display(self) u32
```

###### `Draw`

/ Records one frame. The display image holds the result.

```foundation
fn Draw(&self, &device Device, seen Camera, vehicle Pose) void
```

###### `Fit`

/ Chooses the output resolution for a window, 1280x720 or 1920x1080, so that a small window wastes no work.

```foundation
fn Fit(&self, width u32) void
```

###### `Found`

/ Puts the scene on ground of the game's own, or back into the valley. The same ground again costs nothing.

```foundation
fn Found(&self, relief Relief) void
```

###### `Height`

```foundation
fn Height(self) u32
```

###### `Ink`

/ Writes one record of a material. Row 0 holds the number of steps and the steps for color, roughness, metal and light.
/ The others hold an operation, three earlier steps and a constant. Solids use a material as pattern 100 plus its number.

```foundation
fn Ink(&self, material i32, row i32, values [8]f64) void
```

###### `Light`

/ Adds a lamp to this frame. Up to 95 fit.

```foundation
fn Light(&self, item Lamp) void
```

###### `Mould`

/ Stores a model under a number for Solid.Model. False means that there is no room for it.

```foundation
fn Mould(&self, number i32, model Model) bool
```

###### `Sculpt`

/ Changes the ground of the valley. Only the parts of the height maps that differ are computed again.

```foundation
fn Sculpt(&self, hills Vec<Hill>) void
```

###### `Sharpness`

/ Share of the output width at which the scene is drawn now.

```foundation
fn Sharpness(self) f64
```

###### `Show`

/ Records the frame with the first cars of a list. At most eight are drawn.

```foundation
fn Show(&self, &device Device, seen Camera, vehicles [Pose], count usize) void
```

###### `Solid`

/ Adds a solid to this frame. Up to 8192 fit.

```foundation
fn Solid(&self, item Solid) void
```

###### `Width`

```foundation
fn Width(self) u32
```

#### `Solid`

/ A solid box or cylinder. Position is its center and Size holds half extents.

```foundation
struct Solid
```

Fields:

- `Position Vec3`
- `Size Vec3`
- `Yaw f64 = 0.0`
- `Round bool = false`
- `Color Vec3`
- `Rough f64 = 0.6`
- `Metal f64 = 0.0`
- `Glows bool = false`
- `Pattern i32 = 0`

  / Look of the surface: 0 plain, 1 warning stripes, 2 concrete. The ones from 100 on are the
  / materials written with Renderer.Ink.
- `Model i32 = -1`

  / Number of a model from Renderer.Mould, or -1 for a box or a cylinder. The model fills the size, and its colors, roughness
  / and metal are multiplied.
- `Seed f64 = 0.0`

  / Varies the look of solids with the same pattern, from 0 to 1.

### Functions

#### `MaterialLimit`

```foundation
fn MaterialLimit() i32
```

#### `ModelLimit`

```foundation
fn ModelLimit() i32
```

#### `NewRenderer`

/ Loads shaders and prepared data. It must own the first buffer of the device. Scale is the share of 1920x1080 that is drawn before reconstruction.

```foundation
fn NewRenderer(&device Device, shaders String, data String, scale f64) Renderer
```

#### `ReadModel`

/ Reads a .glb or .obj file, or explains why it cannot.

```foundation
fn ReadModel(path String) Result<Model, String>
```

#### `Rest`

/ A car that stands on the road.

```foundation
fn Rest(z f64) Pose
```

#### `RoadPoint`

/ Point on the center line of the road.

```foundation
fn RoadPoint(z f64) Vec3
```

#### `StepLimit`

/ Records of one material: a heading and its steps.

```foundation
fn StepLimit() i32
```

#### `VertexLimit`

/ Vertices that all models together may have.

```foundation
fn VertexLimit() i32
```
