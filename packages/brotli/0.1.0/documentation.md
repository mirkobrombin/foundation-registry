# Foundation API Reference

## Package `brotli`

### Enums

#### `Level`

How much work goes into making data small.

```foundation
enum Level
```

Variants:

- `Fast`

  Little: for data that is made anew for each reader.
- `Good`

  Enough for most uses.
- `Best`

  Much: for files that are packed once and sent often.

### Functions

#### `Compress`

Packs data into a stream that browsers and the `brotli` program read.

```foundation
fn Compress(data Octets, level Level) Octets
```

#### `Decompress`

Unpacks a stream. Data that would get larger than `limit` bytes is refused.

```foundation
fn Decompress(data Octets, limit usize) Result<Octets, String>
```
