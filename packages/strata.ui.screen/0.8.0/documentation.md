# Foundation API Reference

## Package `strata.ui.screen`

### Functions

#### `Arrange`

Arranges the components of a session for an area of this size, in pixels of the canvas.

```foundation
fn Arrange<S>(session Session<S>, canvas Canvas, wide i32, high i32) Frame
```

#### `Draw`

Draws a frame on a canvas, with its upper left corner at a place. The canvas has the letters of Latin scripts only, and no room
between them.

```foundation
fn Draw(&canvas Canvas, frame Frame, x f64, y f64) void
```
