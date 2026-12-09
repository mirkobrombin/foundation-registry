# Foundation API Reference

## Package `sinty.iride.data`

### Types

#### `IconData`

Holds a copy of an Iride file, or of one look inside it, in native
memory the reader works on.

```foundation
struct IconData
```

##### Methods

###### `Bytes`

Returns a copy of the bytes.

```foundation
fn Bytes(self) Result<own Bytes, i32>
```

###### `Frame`

Draws the frame at a time in milliseconds as premultiplied BGRA
pixels, side rows of side pixels.

```foundation
fn Frame(self, pixels u32, msec f64, work Work, side u32) Result<own Bytes, i32>
```

###### `Len`

Returns the number of bytes.

```foundation
fn Len(self) u64
```

###### `Look`

Picks the look of the icon for a scheme. With accented, it prefers
the pair of icons that TintFrame colours.

```foundation
fn Look(self, scheme Scheme, accented bool) Result<IconLook, i32>
```

###### `Motion`

Reads the motion of the icon drawn at a size in pixels.

```foundation
fn Motion(self, pixels u32) Result<MotionSize, i32>
```

###### `Prepare`

Decodes the motion of the icon at a size in pixels into a workspace.

```foundation
fn Prepare(self, pixels u32, motion MotionSize) Result<Work, i32>
```

#### `IconLook`

Holds the look picked for a scheme: the icon drawn in black, and the
same icon drawn in white when the look takes an accent colour.

```foundation
struct IconLook
```

Fields:

- `Black IconData`

  Holds the black icon, or the only one.
- `White IconData`

  Holds the white icon, empty when the look has no accent.

##### Methods

###### `Accented`

Tells whether the look has a white icon to tint with an accent.

```foundation
fn Accented(self) bool
```

#### `MotionSize`

Holds what playing the motion of an icon needs.

```foundation
struct MotionSize
```

Fields:

- `Duration u32`

  Holds the length of the motion in milliseconds.
- `Side u32`

  Holds the side of each frame in pixels.
- `WorkSize u64`

  Holds the size of the workspace IconData.Prepare fills.

#### `Work`

Holds the decoded pieces of a motion that IconData.Frame draws from.

```foundation
struct Work
```

### Enums

#### `Scheme`

Picks the light or the dark look of an icon.

```foundation
enum Scheme
```

Variants:

- `Light`

  The look for light surfaces.
- `Dark`

  The look for dark surfaces.

### Functions

#### `NewIconData`

Copies the bytes of an Iride file for the reader.

```foundation
fn NewIconData(file Bytes) Result<IconData, i32>
```

#### `TintFrame`

Colours a frame drawn in black and the same frame drawn in white with
an accent, given as 0xRRGGBB.

```foundation
fn TintFrame(black Bytes, white Bytes, rgb u32) Result<own Bytes, i32>
```
