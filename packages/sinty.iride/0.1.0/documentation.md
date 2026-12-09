# Foundation API Reference

## Package `sinty.iride`

### Types

#### `Blob`

Holds the offset, length and CRC-32 of a span inside a file.

```foundation
struct Blob
```

Fields:

- `Offset usize = 0`
- `Length usize = 0`
- `Crc u32 = 0`

#### `ImageRow`

Holds the side of an image and the span of its PNG.

```foundation
struct ImageRow
```

Fields:

- `Side u32 = 0`
- `Data Blob = Blob {}`

#### `LookSelection`

Holds the spans of the black and white icons of a look.

```foundation
struct LookSelection
```

Fields:

- `BlackAt usize = 0`
- `BlackLen usize = 0`
- `WhiteAt usize = 0`
- `WhiteLen usize = 0`

#### `MotionImage`

Holds one motion image: side, crop rectangle and compressed span.

```foundation
struct MotionImage
```

Fields:

- `Side u32 = 0`
- `X u32 = 0`
- `Y u32 = 0`
- `Width u32 = 0`
- `Height u32 = 0`
- `Offset usize = 0`
- `Length usize = 0`

#### `MotionPiece`

Holds the origin and clip of a motion piece.

```foundation
struct MotionPiece
```

Fields:

- `X u32 = 0`
- `Y u32 = 0`
- `Clip MotionValues = MotionValues {}`

#### `MotionTrack`

Holds one animated track of a motion piece.

```foundation
struct MotionTrack
```

Fields:

- `Piece u8 = 0`
- `Kind u8 = 0`
- `Ease u8 = 0`
- `At u32 = 0`
- `Duration u32 = 0`
- `From MotionValues = MotionValues {}`

#### `MotionValues`

Holds four f32 values stored as bits.

```foundation
struct MotionValues
```

Fields:

- `A u32 = 0`
- `B u32 = 0`
- `C u32 = 0`
- `D u32 = 0`

#### `PixelBounds`

Holds a rectangle of visible pixels.

```foundation
struct PixelBounds
```

Fields:

- `X u32 = 0`
- `Y u32 = 0`
- `Width u32 = 0`
- `Height u32 = 0`

### Functions

#### `Average`

Averages samples by samples blocks of the premultiplied BGRA image at data, size bytes, into
out, room bytes, as a side by side image. The caller owns both buffers.

```foundation
fn Average(data *const u8, size usize, out *u8, room usize, side u16, samples u16) bool
```

#### `Check`

Checks a complete Iride file. Reads size bytes at data, which the caller owns and keeps alive
for the call. Returns 0 when the file is valid and -22 otherwise.

```foundation
fn Check(data *const u8, size usize) i32
```

#### `CopyCrop`

Copies the crop rectangle of the side by side image at data, size bytes, into out, room bytes.
The caller owns both buffers.

```foundation
fn CopyCrop(data *const u8, size usize, side u16, &crop PixelBounds, out *u8, room usize) bool
```

#### `Frame`

Draws the frame at t milliseconds as premultiplied BGRA. Reads size bytes at data, which the
caller owns and keeps alive for the call. work holds room bytes filled by Prepare for the same
data and pixels; out holds capacity writable bytes, at least side by side by 4. The caller owns
every buffer.

```foundation
fn Frame(data *const u8, size usize, pixels u32, t f64, work *const u8, room usize, out *u8, capacity usize) i32
```

#### `LoaderChoose`

Stores in chosen the image that best fits width by height. Reads size bytes at data, which the
caller owns and keeps alive for the call.

```foundation
fn LoaderChoose(data *const u8, size usize, width i32, height i32, &chosen ImageRow) i32
```

#### `LoaderInspect`

Stores in largest the largest image of a file. Reads size bytes at data, which the caller owns
and keeps alive for the call.

```foundation
fn LoaderInspect(data *const u8, size usize, &largest ImageRow) i32
```

#### `LoaderReserve`

Computes in capacity the buffer size that holds size plus count bytes, growing current in powers
of two up to 32 MiB.

```foundation
fn LoaderReserve(size usize, count usize, current usize, &capacity usize) i32
```

#### `LookSpan`

Picks the look of an icon for scheme, 0 light or 1 dark. Reads size bytes at data, which the
caller owns and keeps alive for the call. Stores in selection the offsets and lengths inside
data of the black icon and, with accented and an accent pair, of the white icon.

```foundation
fn LookSpan(data *const u8, size usize, scheme u32, accented bool, &selection LookSelection) i32
```

#### `Motion`

Reads the motion of an icon drawn at pixels. Reads size bytes at data, which the caller owns and
keeps alive for the call. Stores the duration in milliseconds, the frame side and the number of
workspace bytes Prepare needs.

```foundation
fn Motion(data *const u8, size usize, pixels u32, &duration u32, &side u32, &work usize) i32
```

#### `Pick`

Finds the PNG for pixels. Reads size bytes at data, which the caller owns and keeps alive for
the call. Stores in png the offset and length of the PNG inside data, nothing is copied, and its
side in side. Returns 0, -34 when no image fits or -22.

```foundation
fn Pick(data *const u8, size usize, pixels u32, &png Blob, &side u32) i32
```

#### `PickImage`

Finds the image row for pixels in an Iride container. Reads size bytes at data, which the caller
owns and keeps alive for the call. Stores the side and the span of the PNG inside data in row.

```foundation
fn PickImage(data *const u8, size usize, pixels u32, &row ImageRow) i32
```

#### `PixelCrop`

Stores in bounds the visible rectangle of the side by side premultiplied BGRA image at data,
size bytes, owned by the caller.

```foundation
fn PixelCrop(data *const u8, size usize, side u16, &bounds PixelBounds) bool
```

#### `Prepare`

Decodes the motion at pixels into work. Reads size bytes at data, which the caller owns and
keeps alive for the call. work holds room writable bytes, history 32768 and codes 1024 scratch
bytes; all three belong to the caller and are only written.

```foundation
fn Prepare(data *const u8, size usize, pixels u32, work *u8, room usize, history *u8, codes *u8) i32
```

#### `Samples`

Returns the supersampling factor used to render an image of side pixels.

```foundation
fn Samples(side u16) u16
```

#### `Still`

Draws the still image at pixels for scheme and accent as premultiplied BGRA into out, which
holds room writable bytes. Reads size bytes at data, which the caller owns and keeps alive for
the call. history 32768 and codes 1024 scratch bytes belong to the caller.

```foundation
fn Still(data *const u8, size usize, pixels u32, scheme u32, accent u32, out *u8, room usize, &side u32, history *u8, codes *u8) i32
```

#### `Tint`

Colours size bytes of black and white premultiplied BGRA pixels with rgb, 0xRRGGBB, into out,
which holds room writable bytes. The caller owns all three buffers.

```foundation
fn Tint(black *const u8, white *const u8, size usize, rgb u32, out *u8, room usize) i32
```

#### `Variant`

Finds the embedded file for scheme and accent. Reads size bytes at data, which the caller owns
and keeps alive for the call. Stores in found the offset and length of that file inside data,
nothing is copied. Returns 0, -61 when the variant is missing or -22.

```foundation
fn Variant(data *const u8, size usize, scheme u32, accent u32, &found Blob) i32
```

#### `VerifyFile`

Verifies every table, CRC and embedded look of an Iride file. Reads size bytes at data, which
the caller owns and keeps alive for the call. Returns 0 or a negative code naming the first
fault.

```foundation
fn VerifyFile(data *const u8, size usize) i32
```

#### `VerifyMotion`

Verifies a motion block. Reads size bytes at data, which the caller owns and keeps alive for the
call.

```foundation
fn VerifyMotion(data *const u8, size usize) bool
```

#### `WriteImage`

Writes the table entry at e for an image of side pixels whose PNG of len bytes at data starts at
offset at. out holds size writable bytes.

```foundation
fn WriteImage(out *u8, size usize, e usize, side u16, at u32, data *const u8, len u32) bool
```

#### `WriteLayout`

Writes the file header for n images, with a motion slot when moving, into out, which holds size
writable bytes owned by the caller.

```foundation
fn WriteLayout(out *u8, size usize, moving bool, n u32) bool
```

#### `WriteMotionImage`

Writes image i from row, with its compressed pixels at data. out holds size writable bytes.

```foundation
fn WriteMotionImage(out *u8, size usize, i usize, &row MotionImage, data *const u8) bool
```

#### `WriteMotionLayout`

Writes the motion header. out holds size writable bytes.

```foundation
fn WriteMotionLayout(out *u8, size usize, duration u16, pieces u8, tracks u8, levels u16) bool
```

#### `WriteMotionPiece`

Writes piece i from row. out holds size writable bytes.

```foundation
fn WriteMotionPiece(out *u8, size usize, i usize, &row MotionPiece) bool
```

#### `WriteMotionTrack`

Writes track i from row. out holds size writable bytes.

```foundation
fn WriteMotionTrack(out *u8, size usize, i usize, &row MotionTrack) bool
```

#### `WriteMovement`

Writes the motion slot for a motion of len bytes at data that starts at offset at. out holds
size writable bytes.

```foundation
fn WriteMovement(out *u8, size usize, at u32, data *const u8, len u32) bool
```

#### `WriteVariant`

Writes the variant entry at e for the file of len bytes at data that starts at offset at. out
holds size writable bytes.

```foundation
fn WriteVariant(out *u8, size usize, e usize, at u32, data *const u8, len u32, scheme u8, accent u8) bool
```

#### `WriteVariantHeader`

Writes the variant table header for n variants at offset at. out holds size writable bytes.

```foundation
fn WriteVariantHeader(out *u8, size usize, at usize, n u8) bool
```
