# Foundation API Reference

## Package `strata.ui.web`

### Functions

#### `Arrange`

Arranges the components of a session for a sheet of this size, in units of the sheet.

```foundation
fn Arrange<S>(session Session<S>, paper *Paper, wide f64, high f64) Frame
```

#### `Draw`

Draws a frame on a sheet, with its upper left corner at a place.

```foundation
fn Draw(&p Paper, frame Frame, x f64, y f64) void
```
