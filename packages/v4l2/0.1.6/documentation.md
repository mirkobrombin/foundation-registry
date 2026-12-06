# Foundation API Reference

## Package `v4l2`

### Types

#### `Codec`

A memory-to-memory codec that turns raw pictures into one coded
format, or one coded format into raw pictures.

```foundation
struct Codec
```

Fields:

- `Path String`

  Names the device node.
- `Card String`

  Holds the name the driver gives the device.
- `Format u64`

  Holds the fourcc of the coded format.

##### Methods

###### `Multiplanar`

Tells whether the codec uses multi-planar buffers.

```foundation
fn Multiplanar(self) bool
```

###### `Relayed`

Tells whether the codec is reached through a helper program.

```foundation
fn Relayed(self) bool
```

###### `Text`

Writes the codec as one line that `ParseCodec` reads back, to hand
a codec found once to another process.

```foundation
fn Text(self) String
```

#### `Decoder`

A hardware decoder for frames of one coded format.

```foundation
struct Decoder
```

##### Methods

###### `Close`

Stops the codec and releases it.

```foundation
fn Close(&self) void
```

###### `Decode`

Decodes one coded frame and returns the picture, blue first, rows
packed, or nothing while the codec has none ready.

```foundation
fn Decode(&self, data Bytes) Result<own Bytes, String>
```

###### `Height`

Returns the height of the pictures.

```foundation
fn Height(self) u64
```

###### `Width`

Returns the width of the pictures.

```foundation
fn Width(self) u64
```

#### `Encoder`

A hardware encoder taking pictures of one size.

```foundation
struct Encoder
```

##### Methods

###### `Close`

Stops the codec and releases it.

```foundation
fn Close(&self) void
```

###### `Encode`

Encodes one picture, blue first, rows `stride` bytes apart, and
returns the coded frame, or nothing while the codec holds it back.

```foundation
fn Encode(&self, pix Bytes, stride u64) Result<own Bytes, String>
```

###### `ForceKeyFrame`

Asks for a key frame next, as a viewer that lost a picture does.

```foundation
fn ForceKeyFrame(&self) Result<void, String>
```

###### `Format`

Returns the fourcc of the coded format.

```foundation
fn Format(self) u64
```

#### `Exchange`

What a request left behind: the error number, zero on success, or -1
when the codec helper stopped, and the structure and planes as the
kernel filled them.

```foundation
struct Exchange
```

Fields:

- `Code i32`

  Holds the error number.
- `Arg own Bytes`

  Holds the request structure.
- `Planes own Bytes`

  Holds the array of planes, or nothing.

#### `PixFormat`

The layout of the pictures a queue of the codec carries.

```foundation
struct PixFormat
```

Fields:

- `W u64`

  Holds the width in pixels.
- `H u64`

  Holds the height in pixels.
- `Format u64`

  Holds the fourcc of the pixel format.
- `Planes u64`

  Holds how many memory planes a picture takes.
- `Stride0 u64`

  Holds the bytes per row of the first two planes.
- `Stride1 u64`

  Holds the bytes per row of the second plane.
- `Size0 u64`

  Holds the size of the first plane.
- `Size1 u64`

  Holds the size of the second plane.

#### `Planes`

The two planes of an NV12 picture.

```foundation
struct Planes
```

Fields:

- `Luma own Bytes`

  Holds the luma rows.
- `Chroma own Bytes`

  Holds the interleaved chroma rows.

#### `Taken`

A buffer taken back from the codec and how full its planes are.

```foundation
struct Taken
```

Fields:

- `Index u64`

  Holds the index of the buffer.
- `Used used`

  Holds the bytes used in each plane.

### Functions

#### `BadFormat`

Returns why a codec was given up: it refused the picture format.

```foundation
fn BadFormat() String
```

#### `Coded`

Lists the coded formats this package uses, best first.

```foundation
fn Coded() own Queue<u64>
```

#### `DefaultHelper`

Names the program that reaches codecs behind a vendor V4L2 library.

```foundation
fn DefaultHelper() String
```

#### `FWHT`

Returns the fourcc of FWHT, the format of the kernel's test codec.

```foundation
fn FWHT() u64
```

#### `Find`

Finds the codecs among the `video` nodes of a directory, encoders when
`encoder` is set and decoders otherwise, one entry per coded format,
best format first.

```foundation
fn Find(dir String, encoder bool) own Queue<Codec>
```

#### `FindAll`

Finds the codecs of a directory and, when `helper` is given, the ones
it reaches at `nodes`, those after the others.

```foundation
fn FindAll(dir String, helper String, &nodes Queue<String>, encoder bool) own Queue<Codec>
```

#### `FindProxy`

Finds the codecs that `helper` reaches at the given nodes, or none
when the helper is not installed.

```foundation
fn FindProxy(helper String, &paths Queue<String>, encoder bool) own Queue<Codec>
```

#### `Fourcc`

Packs four characters into a fourcc, the first in the lowest byte.

```foundation
fn Fourcc(name String) u64
```

#### `FromNV12`

Converts NV12 planes into `width` by `height` pixels, blue first, rows
packed, the fourth byte 255.

```foundation
fn FromNV12(luma Bytes, lumaStride u64, chroma Bytes, chromaStride u64, width u64, height u64) Result<own Bytes, String>
```

#### `H264`

Returns the fourcc of H.264.

```foundation
fn H264() u64
```

#### `HEVC`

Returns the fourcc of HEVC.

```foundation
fn HEVC() u64
```

#### `HelperStopped`

Returns why a request through a codec helper failed when the helper
itself stopped.

```foundation
fn HelperStopped() String
```

#### `NV12`

Returns the fourcc of NV12 in one memory plane.

```foundation
fn NV12() u64
```

#### `NV12M`

Returns the fourcc of NV12 in two memory planes.

```foundation
fn NV12M() u64
```

#### `Name`

Returns the four characters of a fourcc.

```foundation
fn Name(fourcc u64) String
```

#### `NewDecoder`

Opens a decoder for frames of `w` by `h` pixels.

```foundation
fn NewDecoder(codec Codec, w u64, h u64) Result<own Decoder, String>
```

#### `NewEncoder`

Opens an encoder for pictures of `w` by `h` pixels, fed in the first
raw format the codec takes among NV12, NV12M and XR24.

```foundation
fn NewEncoder(codec Codec, w u64, h u64) Result<own Encoder, String>
```

#### `NewEncoderFor`

Opens an encoder fed in a given raw format.

```foundation
fn NewEncoderFor(codec Codec, w u64, h u64, raw u64) Result<own Encoder, String>
```

#### `NoDevice`

Returns why a codec was not used: no codec for this format.

```foundation
fn NoDevice() String
```

#### `ParseCodec`

Reads a codec written by `Codec.Text`; nothing when the line is not
one.

```foundation
fn ParseCodec(line String) Option<Codec>
```

#### `Problem`

Returns the text of an error number, as the C library writes it.

```foundation
fn Problem(code i32) String
```

#### `ProxyNodes`

Lists the nodes the helper serves, encoder first.

```foundation
fn ProxyNodes() own Queue<String>
```

#### `ServeHelper`

Serves the codec calls of another process over standard input and
output, through a vendor V4L2 library when one is installed, so a
process that cannot load that library still reaches the codec behind it.
Returns when the other side closes the device or the pipe.

```foundation
fn ServeHelper() i32
```

#### `ToNV12`

Converts pixels, blue first, rows `stride` bytes apart, into the NV12
planes held in `luma` and `chroma`, rows `lumaStride` and
`chromaStride` apart, keeping the bytes the picture does not cover.

```foundation
fn ToNV12(luma Bytes, lumaStride u64, chroma Bytes, chromaStride u64, pix Bytes, stride u64, width u64, height u64) Result<own Planes, String>
```

#### `TooBig`

Returns why a frame was refused: it is larger than a codec buffer.

```foundation
fn TooBig() String
```

#### `TooSmall`

Returns why a conversion was refused.

```foundation
fn TooSmall() String
```

#### `VP8`

Returns the fourcc of VP8.

```foundation
fn VP8() u64
```

#### `XR24`

Returns the fourcc of 32-bit pixels, blue first, the fourth byte unused.

```foundation
fn XR24() u64
```
