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

###### `Height`

```foundation
fn Height(self) u32
```

###### `Light`

/ Adds a lamp to this frame. Up to 95 fit.

```foundation
fn Light(&self, device Device, item Lamp) void
```

###### `Show`

/ Records the frame with the first cars of a list. At most eight are drawn.

```foundation
fn Show(&self, &device Device, seen Camera, vehicles [Pose], count usize) void
```

###### `Solid`

/ Adds a solid to this frame. Up to 8192 fit.

```foundation
fn Solid(&self, device Device, item Solid) void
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

### Functions

#### `NewRenderer`

/ Loads shaders and prepared data. It must own the first buffer of the device. Scale is the share of 1920x1080 that is drawn before reconstruction.

```foundation
fn NewRenderer(&device Device, shaders String, data String, scale f64) Renderer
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
