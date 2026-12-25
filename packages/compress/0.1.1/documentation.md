# Foundation API Reference

## Package `compress`

### Types

#### `Decompressor`

A stream being decompressed a piece at a time.

```foundation
struct Decompressor
```

##### Methods

###### `Feed`

Takes the next piece of the stream and returns what it decompressed
to.

```foundation
fn Feed(&self, data Bytes) Result<own Bytes, Error>
```

###### `Finish`

Says no more pieces will come and returns the last of the output.
A stream that did not reach its end is `Corrupt`.

```foundation
fn Finish(&self) Result<own Bytes, Error>
```

### Enums

#### `Error`

Tells why a stream could not be made or read.

```foundation
enum Error
```

Variants:

- `Invalid`

  An argument is out of range.
- `Corrupt`

  The stream is damaged, or ends before it should.
- `TooLarge`

  The output would pass the limit asked for.
- `Failed`

  The library failed, as when memory runs out.

#### `Format`

The formats a stream can be in.

```foundation
enum Format
```

Variants:

- `Xz`

  The .xz container of LZMA2 data. Streams that follow one another
  read as one, as `xz -d` reads them.
- `Zstd`

  Zstandard frames, one after another.
- `Bzip2`

  bzip2 streams, one after another.

### Functions

#### `Decompress`

Decompresses a whole stream, refusing one that would make more than
`limit` bytes or that stops before its end.

```foundation
fn Decompress(format Format, data Bytes, limit u64) Result<own Bytes, Error>
```

#### `Describe`

Says in words what went wrong.

```foundation
fn Describe(error Error) String
```

#### `FormatOf`

Picks the format a file name's extension names: .xz, .txz, .zst,
.tzst, .bz2 or .tbz2.

```foundation
fn FormatOf(name String) Option<Format>
```

#### `NewDecompressor`

Starts a stream to decompress. With a `limit` other than 0, the
stream fails once it would make more bytes than that in all.

```foundation
fn NewDecompressor(format Format, limit u64) Result<own Decompressor, Error>
```
