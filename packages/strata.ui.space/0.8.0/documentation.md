# Foundation API Reference

## Package `strata.ui.space`

### Types

#### `Part`

One solid piece of a component. Places are in pixels from the upper left corner of the frame, and `Back` and `Deep` are pixels
towards the eye.

```foundation
struct Part
```

Fields:

- `Element i32`

  The component that it belongs to, or 0.
- `Shape i32`

  The number of the shape among those of its component, and of the piece in the shape.
- `Cell i32`
- `X f64`
- `Y f64`
- `HalfX f64`
- `HalfY f64`
- `Back f64`
- `Deep f64`
- `Color Color`
- `Letter bool = false`

  Says that it is a part of a letter.

### Functions

#### `Arrange`

Arranges the components of a session for letters that are made of dots.

```foundation
fn Arrange<S>(session Session<S>, wide f32, high f32) Frame
```

#### `Ground`

The ground of a panel as flat pieces, with its upper right corner cut.

```foundation
fn Ground(wide f64, high f64, cut f64, step f64, deep f64, color Color) Array<Part>
```

#### `Parts`

Turns what a frame draws into solid pieces. What lies on something else stands on it, and a component with sides is as deep as
they are.

```foundation
fn Parts(frame Frame) Array<Part>
```

#### `Width`

The width of a text whose letters have this size.

```foundation
fn Width(words String, size f32) f32
```

#### `Write`

Adds a text of its own to the pieces of a frame.

```foundation
fn Write(&parts Array<Part>, words String, x f64, y f64, size f64, back f64, deep f64, color Color) void
```
