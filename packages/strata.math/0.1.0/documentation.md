# Foundation API Reference

## Package `strata.math`

### Types

#### `Axes`

```foundation
struct Axes
```

Fields:

- `Side Vec3`
- `Up Vec3`
- `Ahead Vec3`

#### `Vec3`

/ A turn is measured from +z toward +x. Y points up and lengths are meters.

```foundation
struct Vec3
```

Fields:

- `X f64 = 0.0`
- `Y f64 = 0.0`
- `Z f64 = 0.0`

### Functions

#### `Add`

```foundation
fn Add(a Vec3, b Vec3) Vec3
```

#### `Angle`

/ Angle of the direction (x, y), as in atan2.

```foundation
fn Angle(y f64, x f64) f64
```

#### `Between`

```foundation
fn Between(a Vec3, b Vec3, t f64) Vec3
```

#### `Clamp`

```foundation
fn Clamp(value f64, low f64, high f64) f64
```

#### `Cosine`

```foundation
fn Cosine(value f64) f64
```

#### `Cross`

```foundation
fn Cross(a Vec3, b Vec3) Vec3
```

#### `Dot`

```foundation
fn Dot(a Vec3, b Vec3) f64
```

#### `Ease`

/ Share of a gap that closes in a time, for motion that does not depend on the frame rate.

```foundation
fn Ease(rate f64, seconds f64) f64
```

#### `Exponential`

```foundation
fn Exponential(value f64) f64
```

#### `Floor`

```foundation
fn Floor(value f64) f64
```

#### `Least`

```foundation
fn Least(a f64, b f64) f64
```

#### `Length`

```foundation
fn Length(a Vec3) f64
```

#### `LookAlong`

/ Builds a level frame that looks along a direction.

```foundation
fn LookAlong(ahead Vec3) Axes
```

#### `Magnitude`

```foundation
fn Magnitude(value f64) f64
```

#### `Most`

```foundation
fn Most(a f64, b f64) f64
```

#### `Offset`

/ Turns an offset of left, up and ahead by a heading and adds it to a position.

```foundation
fn Offset(base Vec3, yaw f64, by Vec3) Vec3
```

#### `Root`

```foundation
fn Root(value f64) f64
```

#### `Scale`

```foundation
fn Scale(a Vec3, k f64) Vec3
```

#### `Sine`

```foundation
fn Sine(value f64) f64
```

#### `Smooth`

```foundation
fn Smooth(low f64, high f64, value f64) f64
```

#### `Subtract`

```foundation
fn Subtract(a Vec3, b Vec3) Vec3
```

#### `Unit`

/ Scales a vector to length one. A zero vector stays zero.

```foundation
fn Unit(a Vec3) Vec3
```

#### `Vector`

```foundation
fn Vector(x f64, y f64, z f64) Vec3
```

#### `Whole`

/ Rounds down to an integer. Values outside the range of i32 stop the program.

```foundation
fn Whole(value f64) i32
```

#### `Wrap`

/ Brings an angle into the range from -pi to pi.

```foundation
fn Wrap(angle f64) f64
```
