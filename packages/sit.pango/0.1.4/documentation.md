# Foundation API Reference

## Package `sit.pango`

### Types

#### `AttrList`

A list of text attributes, each over a range of bytes.

```foundation
struct AttrList
```

##### Methods

###### `InsertUnderline`

Adds an underline over the bytes from start up to end.

```foundation
fn InsertUnderline(self, style Underline, start u32, end u32) void
```

###### `Pointer`

Returns the native list.

```foundation
fn Pointer(self) *void
```

#### `Extents`

The ink and logical rectangles of laid out text.

```foundation
struct Extents
```

Fields:

- `Ink Rectangle`

  The area the glyphs actually cover.
- `Logical Rectangle`

  The area the text takes in the line layout.

#### `FontDescription`

A font request: family, size, weight and style.

```foundation
struct FontDescription
```

##### Methods

###### `Copy`

Makes an independent copy.

```foundation
fn Copy(self) own FontDescription
```

###### `Family`

Tells the requested family, or an empty text when unset.

```foundation
fn Family(self) String
```

###### `GetStyle`

Tells the requested style.

```foundation
fn GetStyle(self) Style
```

###### `GetWeight`

Tells the requested weight.

```foundation
fn GetWeight(self) Weight
```

###### `Pointer`

Gives the native description to libraries that read it.

SAFETY: the pointer is borrowed and stays valid only while this
description is alive.

```foundation
fn Pointer(self) *void
```

###### `SetAbsoluteSize`

Requests a size in device units.

```foundation
fn SetAbsoluteSize(self, pixels f64) void
```

###### `SetFamily`

Names the font family, or a comma separated list of families.

```foundation
fn SetFamily(self, family String) void
```

###### `SetSize`

Requests a size in points.

```foundation
fn SetSize(self, points f64) void
```

###### `SetStyle`

Requests a style.

```foundation
fn SetStyle(self, style Style) void
```

###### `SetWeight`

Requests a weight.

```foundation
fn SetWeight(self, weight Weight) void
```

###### `Size`

Tells the requested size in Pango units, or 0 when unset.

```foundation
fn Size(self) i32
```

###### `SizeIsAbsolute`

Tells whether the size is in device units rather than points.

```foundation
fn SizeIsAbsolute(self) bool
```

###### `Text`

Writes the description in the form ParseFontDescription reads.

```foundation
fn Text(self) String
```

#### `FontFile`

A font file and the private font map that supplies its first face.

```foundation
struct FontFile
```

Fields:

- `Face own FontDescription`

  Describes the first available face in this file.

##### Methods

###### `MapPointer`

Returns the font map for widget integration.

SAFETY: the map remains valid while the file is alive.

```foundation
fn MapPointer(self) *void
```

#### `Layout`

A paragraph of text laid out with one font and one set of rules.

```foundation
struct Layout
```

##### Methods

###### `Baseline`

Tells the baseline of the first line, in Pango units from the top.

```foundation
fn Baseline(self) i32
```

###### `ContextChanged`

Lays the text out again after its context changed.

```foundation
fn ContextChanged(self) void
```

###### `Ellipsize`

Tells where text that does not fit is cut.

```foundation
fn Ellipsize(self) EllipsizeMode
```

###### `Extents`

Tells the ink and logical rectangles in Pango units.

```foundation
fn Extents(self) Extents
```

###### `GetAlignment`

Tells how lines line up.

```foundation
fn GetAlignment(self) Alignment
```

###### `IsEllipsized`

Tells whether some text was cut to fit.

```foundation
fn IsEllipsized(self) bool
```

###### `LineCount`

Tells how many lines the text takes.

```foundation
fn LineCount(self) i32
```

###### `PixelExtents`

Tells the ink and logical rectangles in pixels.

```foundation
fn PixelExtents(self) Extents
```

###### `PixelSize`

Tells the logical size in pixels.

```foundation
fn PixelSize(self) Size
```

###### `Pointer`

Gives the native layout to libraries that draw it.

SAFETY: the pointer is borrowed and stays valid only while this
layout is alive.

```foundation
fn Pointer(self) *void
```

###### `SetAlignment`

Chooses how lines line up.

```foundation
fn SetAlignment(self, alignment Alignment) void
```

###### `SetEllipsize`

Chooses where text that does not fit is cut.

```foundation
fn SetEllipsize(self, mode EllipsizeMode) void
```

###### `SetFontDescription`

Uses a font request for the whole text.

```foundation
fn SetFontDescription(self, description FontDescription) void
```

###### `SetHeight`

Limits the height in Pango units, or a negative line count.

```foundation
fn SetHeight(self, height i32) void
```

###### `SetMarkup`

Replaces the text with Pango markup.

```foundation
fn SetMarkup(self, value String) void
```

###### `SetSpacing`

Adds space between lines, in Pango units.

```foundation
fn SetSpacing(self, spacing i32) void
```

###### `SetText`

Replaces the text.

```foundation
fn SetText(self, value String) void
```

###### `SetWidth`

Wraps or ellipsizes at a width in Pango units, -1 for no limit.

```foundation
fn SetWidth(self, width i32) void
```

###### `SetWrap`

Chooses where long lines break.

```foundation
fn SetWrap(self, mode WrapMode) void
```

###### `Size`

Tells the logical size in Pango units.

```foundation
fn Size(self) Size
```

###### `Text`

Tells the text without markup.

```foundation
fn Text(self) String
```

###### `Width`

Tells the width limit in Pango units, -1 when there is none.

```foundation
fn Width(self) i32
```

###### `Wrap`

Tells where long lines break.

```foundation
fn Wrap(self) WrapMode
```

#### `Rectangle`

A rectangle in Pango units or pixels, depending on where it came from.

```foundation
struct Rectangle
```

Fields:

- `X i32`

  Left edge.
- `Y i32`

  Top edge.
- `Width i32`

  Width.
- `Height i32`

  Height.

#### `Size`

The width and height of laid out text.

```foundation
struct Size
```

Fields:

- `Width i32`

  Width.
- `Height i32`

  Height.

### Enums

#### `Alignment`

How the lines of a layout line up with each other.

```foundation
enum Alignment
```

Variants:

- `Left`

  Lines start at the left edge.
- `Center`

  Lines are centred.
- `Right`

  Lines end at the right edge.

#### `EllipsizeMode`

`PangoEllipsizeMode` describes what sort of ellipsization should be applied
to text.

```foundation
enum EllipsizeMode
```

Variants:

- `None`

  The None value.
- `Start`

  The Start value.
- `Middle`

  The Middle value.
- `End`

  The End value.

#### `Style`

Whether a font is upright or slanted.

```foundation
enum Style
```

Variants:

- `Normal`

  Upright.
- `Oblique`

  Slanted by the renderer.
- `Italic`

  Drawn with italic glyphs.

#### `Underline`

Styles the line drawn under text.

```foundation
enum Underline
```

Variants:

- `None`

  Draws no line.
- `Single`

  Draws a single line.
- `Double`

  Draws a double line.
- `Low`

  Draws a single line below the descenders.
- `Error`

  Draws a wavy line that marks an error, such as a misspelling.

#### `Weight`

How heavy the strokes of a font are.

```foundation
enum Weight
```

Variants:

- `Thin`

  Weight 100.
- `Ultralight`

  Weight 200.
- `Light`

  Weight 300.
- `Normal`

  Weight 400.
- `Medium`

  Weight 500.
- `Semibold`

  Weight 600.
- `Bold`

  Weight 700.
- `Ultrabold`

  Weight 800.
- `Heavy`

  Weight 900.

#### `WrapMode`

`PangoWrapMode` describes how to wrap the lines of a `PangoLayout` to the
desired width.

```foundation
enum WrapMode
```

Variants:

- `Word`

  The Word value.
- `Char`

  The Char value.
- `WordChar`

  The WordChar value.
- `None`

  The None value.

### Functions

#### `AlignmentFrom`

Returns the Alignment for a native value.

```foundation
fn AlignmentFrom(value i32) Alignment
```

#### `AlignmentValue`

Returns the native value of an Alignment.

```foundation
fn AlignmentValue(value Alignment) i32
```

#### `AttrListFrom`

Wraps a native attribute list, taking a new reference unless full
ownership is handed over.

```foundation
fn AttrListFrom(pointer *void, full bool) own AttrList
```

#### `BorrowLayout`

Wraps a layout made elsewhere, taking a reference of its own.

SAFETY: the pointer must be a live PangoLayout.

```foundation
fn BorrowLayout(handle *void) own Layout
```

#### `CopyFontDescription`

Copies a description owned by someone else, such as the one a pango
context reports.

SAFETY: the pointer must name a live PangoFontDescription.

```foundation
fn CopyFontDescription(pointer *void) own FontDescription
```

#### `CreateLayout`

Makes a layout that measures and draws for a cairo context.

```foundation
fn CreateLayout(cr Context) own Layout
```

#### `EllipsizeModeFrom`

Returns the EllipsizeMode for a native value.

```foundation
fn EllipsizeModeFrom(value i32) EllipsizeMode
```

#### `EllipsizeModeValue`

Returns the native value of a EllipsizeMode.

```foundation
fn EllipsizeModeValue(value EllipsizeMode) i32
```

#### `LayoutPath`

Adds the outlines of a layout to the current path.

```foundation
fn LayoutPath(cr Context, layout Layout) void
```

#### `LinePixelExtents`

Returns the logical line extents rounded to pixels.

```foundation
fn LinePixelExtents(layout Layout, index i32) Option<Rectangle>
```

#### `NewAttrList`

Creates an empty attribute list.

```foundation
fn NewAttrList() own AttrList
```

#### `NewFontDescription`

Makes an empty font request.

```foundation
fn NewFontDescription() own FontDescription
```

#### `OpenFontFile`

Loads a local font without installing it into the desktop font map.

```foundation
fn OpenFontFile(path String) Option<FontFile>
```

#### `ParseFontDescription`

Reads a font request such as "Sans Bold 12" or "Monospace 9px".

```foundation
fn ParseFontDescription(value String) own FontDescription
```

#### `Resolution`

Tells the resolution used to convert points to device units.

```foundation
fn Resolution(layout Layout) f64
```

#### `Scale`

Returns how many Pango units make one device unit.

```foundation
fn Scale() i32
```

#### `SetFontOptions`

Renders a layout with these font options from now on.

```foundation
fn SetFontOptions(layout Layout, options FontOptions) void
```

#### `SetResolution`

Converts points to device units at this resolution from now on.

```foundation
fn SetResolution(layout Layout, dpi f64) void
```

#### `ShowLayout`

Draws a layout with its top left corner at the current point.

```foundation
fn ShowLayout(cr Context, layout Layout) void
```

#### `StyleFrom`

Returns the Style for a native value.

```foundation
fn StyleFrom(value i32) Style
```

#### `StyleValue`

Returns the native value of a Style.

```foundation
fn StyleValue(value Style) i32
```

#### `UnitsFromDouble`

Converts a length in device units to Pango units.

```foundation
fn UnitsFromDouble(value f64) i32
```

#### `UnitsToDouble`

Converts a length in Pango units to device units.

```foundation
fn UnitsToDouble(value i32) f64
```

#### `UpdateLayout`

Matches a layout to the current transformation of a cairo context.

```foundation
fn UpdateLayout(cr Context, layout Layout) void
```

#### `WeightFrom`

Returns the Weight nearest to a numeric weight.

```foundation
fn WeightFrom(value i32) Weight
```

#### `WeightValue`

Returns the numeric weight of a Weight.

```foundation
fn WeightValue(value Weight) i32
```

#### `WrapModeFrom`

Returns the WrapMode for a native value.

```foundation
fn WrapModeFrom(value i32) WrapMode
```

#### `WrapModeValue`

Returns the native value of a WrapMode.

```foundation
fn WrapModeValue(value WrapMode) i32
```
