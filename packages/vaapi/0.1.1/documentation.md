# Foundation API Reference

## Package `vaapi`

### Types

#### `Encoder`

An H.264 encoder on a GPU through VA-API, taking pictures of one size in
32-bit pixels, blue first, and giving back one Annex B access unit for
each: Main profile with CABAC, one reference frame, an IDR picture at the
start of every period, and a constant bit rate when the driver offers it.

```foundation
struct Encoder
```

##### Methods

###### `Close`

Closes the encoder and the GPU it opened.

```foundation
fn Close(&self) void
```

###### `Encode`

Codes one picture of `stride` bytes per row.

```foundation
fn Encode(&self, pixels Bytes, stride u64) Result<own Bytes, String>
```

###### `Format`

Returns the fourcc of what `Encode` gives back.

```foundation
fn Format(self) u64
```

###### `Restart`

Asks for an IDR picture next, as when a new viewer joins.

```foundation
fn Restart(&self) void
```

### Functions

#### `DefaultNode`

Returns the render node of the first GPU.

```foundation
fn DefaultNode() String
```

#### `H264`

Returns the fourcc of H.264, numbered as Video4Linux numbers it.

```foundation
fn H264() u64
```

#### `NewEncoder`

Opens an H.264 encoder on the GPU behind a render node, for pictures of
`width` by `height` pixels, at `bitrate` bits per second and `rate`
frames per second, with an IDR picture every `period` frames.

```foundation
fn NewEncoder(node String, width u64, height u64, bitrate u32, rate u32, period u64) Result<own Encoder, String>
```

#### `NoEncoder`

Returns why an encoder could not be opened when the GPU has no H.264
encoder.

```foundation
fn NoEncoder() String
```

#### `TooLarge`

Returns why a picture was refused for being larger than H.264 level 5.2.

```foundation
fn TooLarge() String
```
