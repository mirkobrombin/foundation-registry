# Foundation API Reference

## Package `zstd`

### Types

#### `Dictionary`

Bytes that packed data may repeat though they are not in it. Small texts that
are alike get much smaller with one.

```foundation
struct Dictionary
```

##### Methods

###### `ID`

Returns the number of the dictionary, or 0 when it has none.

```foundation
fn ID(self) u64
```

### Enums

#### `Level`

How much work goes into making data small.

```foundation
enum Level
```

Variants:

- `Fast`

  Little: for data that is soon read again.
- `Good`

  Enough for most uses.
- `Best`

  Much: for data that is packed once and read often.

### Functions

#### `Compress`

Packs data into a frame that the `zstd` program and others read, with a
checksum.

```foundation
fn Compress(data Octets, level Level) Octets
```

#### `CompressWith`

Packs data with a dictionary, which the reader needs too.

```foundation
fn CompressWith(data Octets, dictionary Dictionary, level Level) Octets
```

#### `Decompress`

Unpacks data that the `zstd` program or this package made, of one frame or
of several. It never returns more bytes than the limit, whatever the data
says.

```foundation
fn Decompress(data Octets, limit usize) Result<Octets, String>
```

#### `DecompressWith`

Unpacks data that was packed with a dictionary.

```foundation
fn DecompressWith(data Octets, dictionary Dictionary, limit usize) Result<Octets, String>
```

#### `ReadDictionary`

Reads a dictionary as `zstd --train` makes it. Any other bytes are taken as
they are.

```foundation
fn ReadDictionary(data Octets) Result<Dictionary, String>
```
