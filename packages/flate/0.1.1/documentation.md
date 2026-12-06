# Foundation API Reference

## Package `flate`

### Types

#### `Compressor`

A stream being compressed a piece at a time.

```foundation
struct Compressor
```

##### Methods

###### `Finish`

Ends the stream and returns its last bytes. Nothing may be
written after it.

```foundation
fn Finish(&self) Result<own Bytes, Error>
```

###### `Write`

Compresses the next piece and returns the bytes of the stream that
are ready.

```foundation
fn Write(&self, data Bytes) Result<own Bytes, Error>
```

#### `Decompressor`

A stream being decompressed a piece at a time.

```foundation
struct Decompressor
```

##### Methods

###### `Ended`

Tells whether the stream reached its end; one that has not when
the data runs out was cut short.

```foundation
fn Ended(self) bool
```

###### `Feed`

Takes the next piece of the stream and returns what it decompressed
to. Pieces after the end of the stream are ignored.

```foundation
fn Feed(&self, data Bytes) Result<own Bytes, Error>
```

### Enums

#### `Error`

Tells why a stream could not be made or read.

```foundation
enum Error
```

Variants:

- `Invalid`

  A level or an argument is out of range.
- `Corrupt`

  The stream is damaged, or ends before it should.
- `TooLarge`

  The output would pass the limit asked for.
- `Failed`

  zlib failed, as when memory runs out.

#### `Format`

The container a deflate stream travels in.

```foundation
enum Format
```

Variants:

- `Raw`

  The bare stream of RFC 1951, as zip entries and PNG-less protocols
  carry it.
- `Zlib`

  The zlib wrapping of RFC 1950, with an Adler-32 check, as PNG and
  PDF use.
- `Gzip`

  The gzip wrapping of RFC 1952, with a CRC-32 check. Members that
  follow one another read as one stream.

### Functions

#### `BestCompression`

Holds the level that compresses smallest.

```foundation
fn BestCompression() i32
```

#### `BestSpeed`

Holds the level that compresses fastest.

```foundation
fn BestSpeed() i32
```

#### `Compress`

Compresses data into a stream of its own at a level from
`DefaultCompression` to `BestCompression`.

```foundation
fn Compress(format Format, level i32, data Bytes) Result<own Bytes, Error>
```

#### `Crc32`

Returns the CRC-32 of `data` as zlib, gzip, PNG and STUN compute it
(IEEE 802.3, reflected).

```foundation
fn Crc32(data Bytes) u32
```

#### `Decompress`

Decompresses a whole stream that must end within the data, refusing
one that would make more than `limit` bytes. What follows the end is
ignored.

```foundation
fn Decompress(format Format, data Bytes, limit u64) Result<own Bytes, Error>
```

#### `DecompressPrefix`

Decompresses the first `size` bytes of a stream, as a reader that
fills a buffer of that size: what follows them is not looked at, and
fewer come back when the stream or the data ends first.

```foundation
fn DecompressPrefix(format Format, data Bytes, size u64) Result<own Bytes, Error>
```

#### `DefaultCompression`

Holds zlib's own balance between the two.

```foundation
fn DefaultCompression() i32
```

#### `Describe`

Says in words what went wrong.

```foundation
fn Describe(error Error) String
```

#### `NewCompressor`

Starts a stream to compress at a level from `DefaultCompression` to
`BestCompression`.

```foundation
fn NewCompressor(format Format, level i32) Result<own Compressor, Error>
```

#### `NewDecompressor`

Starts a stream to decompress. With a `limit` other than 0, the
stream fails once it would make more bytes than that in all.

```foundation
fn NewDecompressor(format Format, limit u64) Result<own Decompressor, Error>
```

#### `UpdateCrc32`

Continues a CRC-32 over more data: `UpdateCrc32(Crc32(a), b)` equals the
CRC-32 of `a` followed by `b`.

```foundation
fn UpdateCrc32(crc u32, data Bytes) u32
```
