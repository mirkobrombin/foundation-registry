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

###### `GetSource`

Returns the current source as a pattern of its own.

```foundation
fn GetSource(self) own Pattern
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

###### `Pointer`

Gives the native context to libraries that draw on it.

SAFETY: the pointer is borrowed and stays valid only while this
context is alive.

```foundation
fn Pointer(self) *void
```

###### `PopGroupToSource`

Ends the group started by PushGroup and makes it the source.

```foundation
fn PopGroupToSource(self) void
```

###### `PushGroup`

Redirects drawing to an intermediate group until PopGroupToSource.

```foundation
fn PushGroup(self) void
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

###### `SelectFontFace`

Chooses the toy font face used by ShowText and TextExtents.

```foundation
fn SelectFontFace(self, family String, slant FontSlant, weight FontWeight) void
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

###### `SetFontSize`

Sets the size of the toy font in user units.

```foundation
fn SetFontSize(self, size f64) void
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

###### `SetSource`

Uses a pattern as the source.

```foundation
fn SetSource(self, pattern Pattern) void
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

###### `ShowText`

Draws text with the toy font at the current point.

```foundation
fn ShowText(self, value String) void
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

###### `TextExtents`

Measures text with the toy font.

```foundation
fn TextExtents(self, value String) TextExtents
```

###### `Translate`

Moves the origin.

```foundation
fn Translate(self, x f64, y f64) void
```

#### `FontOptions`

Rendering choices for text drawn with cairo or pango.

```foundation
struct FontOptions
```

##### Methods

###### `GetAntialias`

Tells how glyph edges are smoothed.

```foundation
fn GetAntialias(self) Antialias
```

###### `GetHintMetrics`

Tells whether advances are rounded to whole pixels.

```foundation
fn GetHintMetrics(self) HintMetrics
```

###### `GetHintStyle`

Tells how strongly outlines are fitted to pixels.

```foundation
fn GetHintStyle(self) HintStyle
```

###### `IsValid`

Reports whether the options were made and still work.

```foundation
fn IsValid(self) bool
```

###### `Pointer`

Gives the native options to libraries that read them.

SAFETY: the pointer is borrowed and stays valid only while these
options are alive.

```foundation
fn Pointer(self) *void
```

###### `SetAntialias`

Chooses how glyph edges are smoothed.

```foundation
fn SetAntialias(self, mode Antialias) void
```

###### `SetHintMetrics`

Chooses whether advances are rounded to whole pixels.

```foundation
fn SetHintMetrics(self, metrics HintMetrics) void
```

###### `SetHintStyle`

Chooses how strongly outlines are fitted to pixels.

```foundation
fn SetHintStyle(self, style HintStyle) void
```

#### `Pattern`

A source to paint with: a gradient, a surface or a solid colour.

```foundation
struct Pattern
```

##### Methods

###### `AddColorStopRgb`

Adds an opaque colour to a gradient at an offset from 0 to 1.

```foundation
fn AddColorStopRgb(self, offset f64, red f64, green f64, blue f64) void
```

###### `AddColorStopRgba`

Adds a colour with alpha to a gradient at an offset from 0 to 1.

```foundation
fn AddColorStopRgba(self, offset f64, red f64, green f64, blue f64, alpha f64) void
```

###### `ColorStopCount`

Returns the number of colour stops of a gradient, or 0 for other
patterns.

```foundation
fn ColorStopCount(self) i32
```

###### `GetExtend`

Returns what the pattern shows outside its own area.

```foundation
fn GetExtend(self) Extend
```

###### `GetFilter`

Returns how the pattern is sampled when it is scaled.

```foundation
fn GetFilter(self) Filter
```

###### `IsValid`

Reports whether the pattern was made and still works.

```foundation
fn IsValid(self) bool
```

###### `SetExtend`

Sets what the pattern shows outside its own area.

```foundation
fn SetExtend(self, extend Extend) void
```

###### `SetFilter`

Sets how the pattern is sampled when it is scaled.

```foundation
fn SetFilter(self, filter Filter) void
```

#### `RectangleInt`

An integer rectangle in device pixels.

```foundation
struct RectangleInt
```

Fields:

- `X i32`

  Holds the left edge.
- `Y i32`

  Holds the top edge.
- `Width i32`

  Holds the width.
- `Height i32`

  Holds the height.

#### `Region`

Holds one reference to a native Region.

```foundation
struct Region
```

Implements: `IsRegion`.

##### Methods

###### `IsNull`

Tells that the wrapper holds no instance.

```foundation
fn IsNull(self) bool
```

###### `Pointer`

Returns the native instance.

SAFETY: the pointer is valid while this wrapper is alive.

```foundation
fn Pointer(self) *void
```

#### `Surface`

Something cairo draws into: an image in memory or a document file.

```foundation
struct Surface
```

##### Methods

###### `Data`

Returns the writable pixels of an image surface, Stride bytes per
row and Height rows; call Flush before and MarkDirty after writing.

SAFETY: the pointer is valid only while the surface is alive.

```foundation
fn Data(self) *u8
```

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

###### `MarkDirty`

Tells cairo that the pixels were changed outside cairo.

```foundation
fn MarkDirty(self) void
```

###### `Pixels`

Copies the pixels of an image surface, premultiplied BGRA on little
endian machines, row by row with Stride bytes per row.

```foundation
fn Pixels(self) Result<own Bytes, Error>
```

###### `Status`

Returns the cairo status of the surface, 0 when it works.

```foundation
fn Status(self) i32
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

###### `WritePngStatus`

Writes an image surface to a PNG file and returns the cairo status,
0 on success.

```foundation
fn WritePngStatus(self, path String) i32
```

#### `TextExtents`

The size of a piece of text as cairo would draw it, in user units.

```foundation
struct TextExtents
```

Fields:

- `XBearing f64`

  Holds the distance from the origin to the left of the ink.
- `YBearing f64`

  Holds the distance from the origin to the top of the ink.
- `Width f64`

  Holds the width of the ink.
- `Height f64`

  Holds the height of the ink.
- `XAdvance f64`

  Holds how far the origin moves along x after the text.
- `YAdvance f64`

  Holds how far the origin moves along y after the text.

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

#### `Extend`

What a pattern shows outside its own area.

```foundation
enum Extend
```

Variants:

- `None`

  Shows nothing.
- `Repeat`

  Tiles the pattern.
- `Reflect`

  Tiles the pattern mirrored.
- `Pad`

  Repeats the edge pixels.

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

#### `Filter`

How a pattern is sampled when it is scaled.

```foundation
enum Filter
```

Variants:

- `Fast`

  Favours speed.
- `Good`

  Balances speed and quality.
- `Best`

  Favours quality.
- `Nearest`

  Takes the nearest pixel.
- `Bilinear`

  Mixes the four nearest pixels.

#### `FontSlant`

How a font face slants.

```foundation
enum FontSlant
```

Variants:

- `Normal`

  Stands upright.
- `Italic`

  Uses the italic design.
- `Oblique`

  Slants the upright design.

#### `FontWeight`

How heavy a font face is.

```foundation
enum FontWeight
```

Variants:

- `Normal`

  Uses the regular weight.
- `Bold`

  Uses the bold weight.

#### `Format`

How the pixels of an image surface are stored.

```foundation
enum Format
```

Variants:

- `Argb32`

  Holds 32 bit premultiplied alpha, red, green and blue.
- `Rgb24`

  Holds 32 bit red, green and blue with the top byte unused.
- `A8`

  Holds 8 bit alpha only.

#### `HintMetrics`

Whether glyph advances are rounded to whole pixels.

```foundation
enum HintMetrics
```

Variants:

- `Default`

  Uses the font backend default.
- `Off`

  Keeps fractional advances.
- `On`

  Rounds advances to whole pixels.

#### `HintStyle`

How strongly glyph outlines are fitted to the pixel grid.

```foundation
enum HintStyle
```

Variants:

- `Default`

  Uses the font backend default.
- `None`

  Leaves outlines untouched.
- `Slight`

  Fits outlines lightly.
- `Medium`

  Fits outlines moderately.
- `Full`

  Fits outlines as much as possible.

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

### Contracts

#### `IsRegion`

Operations of Region.

```foundation
contract IsRegion
```

Methods:

##### `Pointer`

Returns the native instance.

```foundation
fn Pointer(self) *void
```

### Functions

#### `BorrowContext`

Wraps a context lent by a drawing callback; it is not released here.

SAFETY: the pointer must be a live cairo context for as long as the
returned value is used.

```foundation
fn BorrowContext(handle *void) Context
```

#### `FormatStrideForWidth`

Returns the row length cairo wants for an image of a format and width,
or -1 when the width is too large.

```foundation
fn FormatStrideForWidth(format Format, width i32) i32
```

#### `NewContext`

Makes a context that draws on a surface.

```foundation
fn NewContext(surface Surface) own Context
```

#### `NewFontOptions`

Makes font options with every choice left to the backend.

```foundation
fn NewFontOptions() own FontOptions
```

#### `NewImageSurface`

Makes a transparent ARGB image of a size in pixels.

```foundation
fn NewImageSurface(width i32, height i32) own Surface
```

#### `NewImageSurfaceForData`

Makes an image surface over pixels the caller owns.

SAFETY: data must hold height rows of stride bytes, stride must come from
FormatStrideForWidth, and the storage must outlive the surface.

```foundation
fn NewImageSurfaceForData(data *u8, format Format, width i32, height i32, stride i32) own Surface
```

#### `NewImageSurfaceFromPng`

Reads a PNG file into an image surface; check IsValid or Status.

```foundation
fn NewImageSurfaceFromPng(path String) own Surface
```

#### `NewImageSurfaceOf`

Makes a transparent image of a format and a size in pixels.

```foundation
fn NewImageSurfaceOf(format Format, width i32, height i32) own Surface
```

#### `NewLinearGradient`

Makes a gradient along the line from one point to another.

```foundation
fn NewLinearGradient(x0 f64, y0 f64, x1 f64, y1 f64) own Pattern
```

#### `NewPdfSurface`

Makes a PDF document written to a file, page size in points.

```foundation
fn NewPdfSurface(path String, width f64, height f64) own Surface
```

#### `NewRadialGradient`

Makes a gradient between two circles.

```foundation
fn NewRadialGradient(cx0 f64, cy0 f64, radius0 f64, cx1 f64, cy1 f64, radius1 f64) own Pattern
```

#### `NewRectangleRegion`

Makes a region covering one rectangle.

```foundation
fn NewRectangleRegion(area RectangleInt) Region
```

#### `NewRegion`

Makes an empty region.

```foundation
fn NewRegion() Region
```

#### `NewSurfacePattern`

Makes a pattern that paints a surface.

```foundation
fn NewSurfacePattern(surface Surface) own Pattern
```

#### `RegionContainsPoint`

Tells whether a pixel lies inside the region.

```foundation
fn RegionContainsPoint(region IsRegion, x i32, y i32) bool
```

#### `RegionExtents`

Returns the smallest rectangle covering the region.

```foundation
fn RegionExtents(region IsRegion) RectangleInt
```

#### `RegionFrom`

Wraps a native Region, taking its reference when full.

SAFETY: the pointer must be a live Region instance.

```foundation
fn RegionFrom(pointer *void, full bool) Region
```

#### `RegionFromNullable`

Wraps a borrowed native Region that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Region.

```foundation
fn RegionFromNullable(pointer *void) Region
```

#### `RegionFromOptional`

Wraps a native Region that may be null.

SAFETY: the pointer must be null or a live Region.

```foundation
fn RegionFromOptional(pointer *void, full bool) Option<Region>
```

#### `RegionIsEmpty`

Tells whether the region covers no pixel.

```foundation
fn RegionIsEmpty(region IsRegion) bool
```

#### `RegionRectangle`

Returns one of the rectangles the region is made of.

```foundation
fn RegionRectangle(region IsRegion, index i32) Option<RectangleInt>
```

#### `RegionRectangleCount`

Counts the rectangles the region is made of.

```foundation
fn RegionRectangleCount(region IsRegion) i32
```

#### `RegionSubtractRectangle`

Removes a rectangle from the region; false when cairo ran out of memory.

```foundation
fn RegionSubtractRectangle(region IsRegion, area RectangleInt) bool
```

#### `RegionTranslate`

Moves the region by an offset in pixels.

```foundation
fn RegionTranslate(region IsRegion, dx i32, dy i32) void
```

#### `RegionType`

Returns the registered type of Region.

```foundation
fn RegionType() usize
```

#### `RegionUnionRectangle`

Adds a rectangle to the region; false when cairo ran out of memory.

```foundation
fn RegionUnionRectangle(region IsRegion, area RectangleInt) bool
```

#### `RetainRegion`

Takes one reference to a native Region.

SAFETY: the pointer must be a live Region instance.

```foundation
fn RetainRegion(pointer *void) *void
```

#### `SetDashPair`

Sets a repeating stroke with one dash and one gap.

```foundation
fn SetDashPair(context Context, dash f64, gap f64, offset f64) void
```

#### `StatusText`

Returns the cairo description of a status code.

```foundation
fn StatusText(status i32) String
```
