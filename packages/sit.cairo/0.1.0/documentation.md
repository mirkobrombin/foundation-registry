# Foundation API Reference

## Package `sit.cairo`

### Types

#### `Context`

A drawing context on a surface or on a widget being drawn.

```foundation
struct Context
```

##### Methods

###### `Arc`

Adds an arc around a centre, angles in radians, clockwise on screen.

```foundation
fn Arc(self, x f64, y f64, radius f64, from f64, to f64) void
```

###### `ArcNegative`

Adds an arc around a centre, angles in radians, counter-clockwise.

```foundation
fn ArcNegative(self, x f64, y f64, radius f64, from f64, to f64) void
```

###### `Clip`

Limits drawing to the path and clears it.

```foundation
fn Clip(self) void
```

###### `ClipPreserve`

Limits drawing to the path and keeps it.

```foundation
fn ClipPreserve(self) void
```

###### `ClosePath`

Closes the current piece of the path.

```foundation
fn ClosePath(self) void
```

###### `CurveTo`

Adds a cubic Bezier curve through two control points.

```foundation
fn CurveTo(self, x1 f64, y1 f64, x2 f64, y2 f64, x3 f64, y3 f64) void
```

###### `Fill`

Fills the path and clears it.

```foundation
fn Fill(self) void
```

###### `FillPreserve`

Fills the path and keeps it.

```foundation
fn FillPreserve(self) void
```

###### `IdentityMatrix`

Resets the user space to device space.

```foundation
fn IdentityMatrix(self) void
```

###### `IsValid`

Reports whether the context is in a working state.

```foundation
fn IsValid(self) bool
```

###### `LineTo`

Adds a straight line to a point.

```foundation
fn LineTo(self, x f64, y f64) void
```

###### `MoveTo`

Starts a new piece of the path at a point.

```foundation
fn MoveTo(self, x f64, y f64) void
```

###### `NewPath`

Clears the path.

```foundation
fn NewPath(self) void
```

###### `NewSubPath`

Starts a piece of the path without a current point.

```foundation
fn NewSubPath(self) void
```

###### `Paint`

Paints the source everywhere inside the clip.

```foundation
fn Paint(self) void
```

###### `PaintWithAlpha`

Paints the source everywhere inside the clip, faded.

```foundation
fn PaintWithAlpha(self, alpha f64) void
```

###### `Rectangle`

Adds a rectangle to the path.

```foundation
fn Rectangle(self, x f64, y f64, width f64, height f64) void
```

###### `ResetClip`

Removes the clip.

```foundation
fn ResetClip(self) void
```

###### `Restore`

Restores the last saved drawing state.

```foundation
fn Restore(self) void
```

###### `Rotate`

Rotates the user space, in radians.

```foundation
fn Rotate(self, angle f64) void
```

###### `Save`

Saves the drawing state.

```foundation
fn Save(self) void
```

###### `Scale`

Scales the user space.

```foundation
fn Scale(self, x f64, y f64) void
```

###### `SetAntialias`

Sets how edges are smoothed.

```foundation
fn SetAntialias(self, mode Antialias) void
```

###### `SetDash`

Sets a dash pattern of count on and off lengths read from native
storage, starting at an offset.

SAFETY: dashes must point at count numbers that stay valid for the
call; cairo copies them.

```foundation
fn SetDash(self, dashes *const f64, count i32, offset f64) void
```

###### `SetFillRule`

Sets which parts of a crossing path are inside.

```foundation
fn SetFillRule(self, rule FillRule) void
```

###### `SetLineCap`

Sets how stroke ends look.

```foundation
fn SetLineCap(self, cap LineCap) void
```

###### `SetLineJoin`

Sets how stroked corners meet.

```foundation
fn SetLineJoin(self, join LineJoin) void
```

###### `SetLineWidth`

Sets the stroke width.

```foundation
fn SetLineWidth(self, width f64) void
```

###### `SetMiterLimit`

Sets how far a mitred join may reach.

```foundation
fn SetMiterLimit(self, limit f64) void
```

###### `SetOperator`

Sets how drawing combines with what is already there.

```foundation
fn SetOperator(self, operator Operator) void
```

###### `SetSolid`

Draws solid lines again after a dash pattern.

```foundation
fn SetSolid(self) void
```

###### `SetSourceRgb`

Sets an opaque colour, each part from 0 to 1.

```foundation
fn SetSourceRgb(self, red f64, green f64, blue f64) void
```

###### `SetSourceRgba`

Sets a solid colour, each part from 0 to 1.

```foundation
fn SetSourceRgba(self, red f64, green f64, blue f64, alpha f64) void
```

###### `SetSourceSurface`

Uses a surface as the source, its origin at a point.

```foundation
fn SetSourceSurface(self, surface Surface, x f64, y f64) void
```

###### `ShowPage`

Ends the page on surfaces with pages.

```foundation
fn ShowPage(self) void
```

###### `Stroke`

Strokes the path and clears it.

```foundation
fn Stroke(self) void
```

###### `StrokePreserve`

Strokes the path and keeps it.

```foundation
fn StrokePreserve(self) void
```

###### `Translate`

Moves the origin.

```foundation
fn Translate(self, x f64, y f64) void
```

#### `Surface`

Something cairo draws into: an image in memory or a document file.

```foundation
struct Surface
```

##### Methods

###### `Finish`

Finishes the surface; document surfaces write their file here.

```foundation
fn Finish(self) void
```

###### `Flush`

Finishes pending drawing so the pixels can be read.

```foundation
fn Flush(self) void
```

###### `Height`

Returns the height of an image surface in pixels.

```foundation
fn Height(self) i32
```

###### `IsValid`

Reports whether the surface was made and still works.

```foundation
fn IsValid(self) bool
```

###### `Pixels`

Copies the pixels of an image surface, premultiplied BGRA on little
endian machines, row by row with Stride bytes per row.

```foundation
fn Pixels(self) Result<own Bytes, Error>
```

###### `Stride`

Returns the bytes in one row of an image surface.

```foundation
fn Stride(self) i32
```

###### `Width`

Returns the width of an image surface in pixels.

```foundation
fn Width(self) i32
```

###### `WritePng`

Writes an image surface to a PNG file.

```foundation
fn WritePng(self, path String) bool
```

### Enums

#### `Antialias`

How edges are smoothed.

```foundation
enum Antialias
```

Variants:

- `Default`

  Uses the surface default.
- `None`

  Keeps hard edges.
- `Gray`

  Smooths with grey levels.

#### `FillRule`

Which parts of a crossing path count as inside.

```foundation
enum FillRule
```

Variants:

- `Winding`

  Counts the winding direction.
- `EvenOdd`

  Alternates inside and outside.

#### `LineCap`

How the ends of a stroke look.

```foundation
enum LineCap
```

Variants:

- `Butt`

  Stops at the end point.
- `Round`

  Rounds past the end point.
- `Square`

  Squares off past the end point.

#### `LineJoin`

How stroked corners meet.

```foundation
enum LineJoin
```

Variants:

- `Miter`

  Meets in a sharp point.
- `Round`

  Rounds the corner.
- `Bevel`

  Cuts the corner straight.

#### `Operator`

How drawing combines with what is already there.

```foundation
enum Operator
```

Variants:

- `Clear`

  Erases.
- `Source`

  Replaces.
- `Over`

  Draws on top.

### Functions

#### `BorrowContext`

Wraps a context lent by a drawing callback; it is not released here.

SAFETY: the pointer must be a live cairo context for as long as the
returned value is used.

```foundation
fn BorrowContext(handle *void) Context
```

#### `NewContext`

Makes a context that draws on a surface.

```foundation
fn NewContext(surface Surface) own Context
```

#### `NewImageSurface`

Makes a transparent ARGB image of a size in pixels.

```foundation
fn NewImageSurface(width i32, height i32) own Surface
```

#### `NewPdfSurface`

Makes a PDF document written to a file, page size in points.

```foundation
fn NewPdfSurface(path String, width f64, height f64) own Surface
```
