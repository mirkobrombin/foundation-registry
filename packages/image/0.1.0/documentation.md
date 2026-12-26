# Foundation API Reference

## Package `image`

### Types

#### `Color`

A colour. Each part goes from 0 to 255. An alpha of 0 is clear and one of
255 hides what is behind. The other parts are not multiplied by it.

```foundation
struct Color
```

Fields:

- `Red u64`

  Tells how much red there is.
- `Green u64`

  Tells how much green there is.
- `Blue u64`

  Tells how much blue there is.
- `Alpha u64`

  Tells how much it hides what is behind.

#### `Frame`

One of the images that a GIF shows one after the other.

```foundation
struct Frame
```

Fields:

- `Image Image`

  Holds the whole image, with what is left of those before.
- `Delay Duration`

  Tells how long to show it. Zero is for as fast as possible, which most
  programs take for a tenth of a second.

#### `Image`

A picture in memory. It has rows from the top, with pixels from the left.

```foundation
struct Image
```

##### Methods

###### `At`

Returns the colour of a pixel. A place outside panics.

```foundation
fn At(self, x usize, y usize) Color
```

###### `Copy`

Returns another one with the same pixels.

```foundation
fn Copy(self) Image
```

###### `Cover`

Returns it with just a size, and cuts away what is too much at two of
its sides. It keeps its shape.

```foundation
fn Cover(self, width usize, height usize) Image
```

###### `Crop`

Cuts a part out. What is outside of the image is left away.

```foundation
fn Crop(self, left usize, top usize, width usize, height usize) Image
```

###### `Draw`

Draws another image over this one, with its left upper corner at a
place that may be outside. What is behind shines through where the other
one is not opaque.

```foundation
fn Draw(&self, other Image, left i64, top i64) void
```

###### `Equal`

Tells whether both have the same size and pixels.

```foundation
fn Equal(self, other Image) bool
```

###### `Fit`

Returns it as large as it can be within a size, and never larger than it
is. It keeps its shape.

```foundation
fn Fit(self, width usize, height usize) Image
```

###### `FlipAcross`

Returns it as a mirror beside it shows it.

```foundation
fn FlipAcross(self) Image
```

###### `FlipDown`

Returns it as water below it shows it.

```foundation
fn FlipDown(self) Image
```

###### `Height`

Counts the rows.

```foundation
fn Height(self) usize
```

###### `IsOpaque`

Tells whether no pixel lets see what is behind.

```foundation
fn IsOpaque(self) bool
```

###### `Pixels`

Returns the pixels, each with a byte for red, green, blue and alpha.

```foundation
fn Pixels(self) Octets
```

###### `Resize`

Returns it with another size.

```foundation
fn Resize(self, width usize, height usize, filter Filter) Image
```

###### `Set`

Changes the colour of a pixel. A place outside panics.

```foundation
fn Set(&self, x usize, y usize, color Color) void
```

###### `Turn`

Returns it turned by some quarters, the way the hands of a clock go.

```foundation
fn Turn(self, quarters usize) Image
```

###### `Width`

Counts the pixels of a row.

```foundation
fn Width(self) usize
```

#### `Size`

How large an image is.

```foundation
struct Size
```

Fields:

- `Width usize`

  Counts the pixels of a row.
- `Height usize`

  Counts the rows.

### Enums

#### `Error`

Tells why an image cannot be read.

```foundation
enum Error
```

Variants:

- `Unknown`

  The data is in none of the formats.
- `Damaged(reason String)`

  The data is wrong or ends too early.
- `Unsupported(reason String)`

  The data uses a rare part of its format that is not understood here.
- `TooLarge`

  The image has more pixels than allowed.

#### `Filter`

A way to make pixels out of others when an image changes its size.

```foundation
enum Filter
```

Variants:

- `Nearest`

  Takes the nearest pixel. Keeps hard edges, such as those of drawings
  made of large pixels.
- `Box`

  Takes the mean of the pixels that a new one covers.
- `Linear`

  Mixes the pixels around, the near ones more. Is quick and soft.
- `Cubic`

  Mixes more pixels along a curve. Is good for most images.
- `Lanczos`

  Mixes even more. Is the sharpest one, best for making photos smaller.

#### `Format`

A format of images.

```foundation
enum Format
```

Variants:

- `Png`

  Loses nothing and has alpha.
- `Jpeg`

  For photographs.
- `Gif`

  Has up to 256 colours and may move.
- `Bmp`

  From Windows, not packed.

#### `Sampling`

Tells how exact the colours of a JPEG are beside its brightness, to which
eyes are more sensitive.

```foundation
enum Sampling
```

Variants:

- `Full`

  One colour for each pixel. Is best for text and drawings.
- `Quarter`

  One colour for four pixels. Is right for photos, and much smaller.

### Functions

#### `Clear`

Makes a colour that lets see nothing.

```foundation
fn Clear() Color
```

#### `Decode`

Reads a PNG, a JPEG, a GIF or a BMP of up to 50 million pixels. A photo comes
the way the camera was held, and an image that moves gives the first one.

```foundation
fn Decode(data Octets) Result<Image, Error>
```

#### `DecodeWithin`

Reads an image that has at most some pixels. Each one takes up to ten bytes
of memory while it is read, whatever the size of the data.

```foundation
fn DecodeWithin(data Octets, most usize) Result<Image, Error>
```

#### `EachFrame`

Shows the images of a GIF in their order, each with at most some pixels. It
stops when `visit` returns false. Returns how many times to show all of them,
or zero for without end.

```foundation
fn EachFrame(data Octets, most usize, visit fn(Frame) bool) Result<u64, Error>
```

#### `EncodeJpeg`

Writes a JPEG for a photo with a quality from 1 to 100. 75 is good, and more
than 95 only takes more room.

```foundation
fn EncodeJpeg(image Image, quality u64) Octets
```

#### `EncodeJpegWith`

Writes a JPEG with a quality from 1 to 100. A JPEG has no alpha, so what is
clear becomes white. An image without colours takes less room. The sides may
have 65535 pixels at most, and one at least, or else this panics.

```foundation
fn EncodeJpegWith(image Image, quality u64, sampling Sampling) Octets
```

#### `EncodePng`

Writes a PNG. It loses nothing. Images with up to 256 colours, grey ones and
those without alpha take less room.

```foundation
fn EncodePng(image Image) Octets
```

#### `FormatOf`

Tells the format of an image by its first bytes.

```foundation
fn FormatOf(data Octets) Option<Format>
```

#### `FromPixels`

Makes an image from its pixels, which have a byte for red, green, blue and
alpha each. It gives nothing when their number is wrong.

```foundation
fn FromPixels(width usize, height usize, $data Octets) Option<Image>
```

#### `Measure`

Reads the size of an image without its pixels, which takes no time. A photo
that has to be turned has the size that it has afterwards.

```foundation
fn Measure(data Octets) Result<Size, Error>
```

#### `New`

Makes an image of one colour.

```foundation
fn New(width usize, height usize, color Color) Image
```

#### `Reason`

Says in words what went wrong.

```foundation
fn Reason(error Error) String
```

#### `Rgb`

Makes a colour that hides what is behind.

```foundation
fn Rgb(red u64, green u64, blue u64) Color
```
