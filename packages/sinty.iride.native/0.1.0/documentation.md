# Foundation API Reference

## Package `sinty.iride.native`

### Types

#### `FrameBuffer`

Owned RGBA/BGRA pixel buffer for iride_frame and iride_tint.

```foundation
struct FrameBuffer
```

##### Methods

###### `CopyBytes`

Copies the current pixel contents into an owned bytes.Bytes.

```foundation
fn CopyBytes(self) own Bytes
```

###### `Len`

Returns the buffer size in bytes.

```foundation
fn Len(self) usize
```

#### `LookResult`

Decoded monochrome/accented variant slices returned by Look.

```foundation
struct LookResult
```

Fields:

- `Black own Bytes`

  Primary monochrome/dark-or-light variant payload.
- `White Option<own Bytes>`

  Optional white mask variant payload for accent tinting.

#### `MotionInfo`

Motion metadata returned by Motion.

```foundation
struct MotionInfo
```

Fields:

- `Duration u32`

  Animation duration in milliseconds.
- `Side u32`

  Output pixel side length.
- `WorkSize usize`

  Required work buffer size in bytes.

#### `WorkBuffer`

Owned mutable scratch buffer for iride_prepare and iride_frame.

```foundation
struct WorkBuffer
```

##### Methods

###### `Len`

Returns the buffer size in bytes.

```foundation
fn Len(self) usize
```

### Enums

#### `Scheme`

Color scheme passed to libiride variant/look selection.

```foundation
enum Scheme
```

Variants:

- `Light`

  Light appearance variant.
- `Dark`

  Dark appearance variant.

### Functions

#### `Check`

Validates whether data is a well-formed Iride archive.

```foundation
fn Check(data Bytes) bool
```

#### `Frame`

Renders one frame at msec into out.

```foundation
fn Frame(data Bytes, pixels u32, msec f64, work WorkBuffer, out FrameBuffer) bool
```

#### `Look`

Selects the variant(s) matching scheme and accenting from data.

```foundation
fn Look(data Bytes, scheme Scheme, accented bool) Option<LookResult>
```

#### `Motion`

Queries motion duration, output side length, and work buffer size.

```foundation
fn Motion(data Bytes, pixels u32) Option<MotionInfo>
```

#### `NewFrameBuffer`

Allocates a zero-initialized FrameBuffer for a side x side BGRA frame.

```foundation
fn NewFrameBuffer(side u32) FrameBuffer
```

#### `NewWorkBuffer`

Allocates a zero-initialized WorkBuffer of size bytes.

```foundation
fn NewWorkBuffer(size usize) WorkBuffer
```

#### `NoAccent`

Sentinel RGB value indicating no accent color tinting.

```foundation
fn NoAccent() u32
```

#### `Prepare`

Initializes work for rendering animation frames at pixels resolution.

```foundation
fn Prepare(data Bytes, pixels u32, &work WorkBuffer) bool
```

#### `Tint`

Tints black and white frames with rgb into out.

```foundation
fn Tint(black FrameBuffer, white FrameBuffer, rgb u32, &out FrameBuffer) bool
```

#### `TintInPlace`

Tints pixels in-place using white and rgb.

```foundation
fn TintInPlace(pixels FrameBuffer, white FrameBuffer, rgb u32) bool
```
