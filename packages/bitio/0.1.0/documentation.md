# Foundation API Reference

## Package `bitio`

### Types

#### `HighReader`

Reads bits from the highest to the lowest of each byte, as JPEG, HPACK and
most network protocols have them.

```foundation
struct HighReader
```

##### Methods

###### `Align`

Goes to the start of the next byte and returns the bits on the way.

```foundation
fn Align(&self) u64
```

###### `Bytes`

Reads whole bytes from the start of a byte, or gives nothing when there
are not as many.

```foundation
fn Bytes(&self, count usize) Option<Octets>
```

###### `IsOver`

Tells whether more bits were wanted than there were. Ask once after some
reading, for the values from then on are not of the data.

```foundation
fn IsOver(self) bool
```

###### `Left`

Counts the bits that are left.

```foundation
fn Left(self) u64
```

###### `Peek`

Returns the next bits, at most 56, and stays before them. The first one
is the highest. Behind the end are zeros.

```foundation
fn Peek(self, count u64) u64
```

###### `Position`

Counts the bits that were read.

```foundation
fn Position(self) u64
```

###### `Skip`

Goes over some bits. It stops at the end, and `IsOver` tells that there
were not as many.

```foundation
fn Skip(&self, count u64) void
```

###### `Take`

Reads bits, at most 56.

```foundation
fn Take(&self, count u64) u64
```

#### `HighWriter`

Writes bits from the highest to the lowest of each byte.

```foundation
struct HighWriter
```

##### Methods

###### `Align`

Fills the last byte with zeros, or with ones.

```foundation
fn Align(&self, isOne bool) void
```

###### `Bytes`

Adds whole bytes from the start of a byte.

```foundation
fn Bytes(&self, part Octets) void
```

###### `Finish`

Fills the last byte with zeros and returns all bytes. The writer is
empty then.

```foundation
fn Finish(&self) Octets
```

###### `Len`

Counts the bits.

```foundation
fn Len(self) u64
```

###### `Put`

Adds the lowest bits of a value, at most 56. The highest one of them
comes first.

```foundation
fn Put(&self, value u64, count u64) void
```

#### `LowReader`

Reads bits from the lowest to the highest of each byte, as Deflate, Brotli
and GIF have them.

```foundation
struct LowReader
```

##### Methods

###### `Align`

Goes to the start of the next byte and returns the bits on the way.

```foundation
fn Align(&self) u64
```

###### `Bytes`

Reads whole bytes from the start of a byte, or gives nothing when there
are not as many.

```foundation
fn Bytes(&self, count usize) Option<Octets>
```

###### `IsOver`

Tells whether more bits were wanted than there were. Ask once after some
reading, for the values from then on are not of the data.

```foundation
fn IsOver(self) bool
```

###### `Left`

Counts the bits that are left.

```foundation
fn Left(self) u64
```

###### `Peek`

Returns the next bits, at most 56, and stays before them. The first one
is the lowest. Behind the end are zeros.

```foundation
fn Peek(self, count u64) u64
```

###### `Position`

Counts the bits that were read.

```foundation
fn Position(self) u64
```

###### `Skip`

Goes over some bits. It stops at the end, and `IsOver` tells that there
were not as many.

```foundation
fn Skip(&self, count u64) void
```

###### `Take`

Reads bits, at most 56.

```foundation
fn Take(&self, count u64) u64
```

#### `LowWriter`

Writes bits from the lowest to the highest of each byte.

```foundation
struct LowWriter
```

##### Methods

###### `Align`

Fills the last byte with zeros.

```foundation
fn Align(&self) void
```

###### `Bytes`

Adds whole bytes from the start of a byte.

```foundation
fn Bytes(&self, part Octets) void
```

###### `Finish`

Fills the last byte and returns all bytes. The writer is empty then.

```foundation
fn Finish(&self) Octets
```

###### `Len`

Counts the bits.

```foundation
fn Len(self) u64
```

###### `Put`

Adds the lowest bits of a value, at most 56. The lowest one comes first.

```foundation
fn Put(&self, value u64, count u64) void
```

### Functions

#### `ReadHigh`

Starts at the first bit of some bytes, from the highest on.

```foundation
fn ReadHigh($data Octets) HighReader
```

#### `ReadLow`

Starts at the first bit of some bytes, from the lowest on.

```foundation
fn ReadLow($data Octets) LowReader
```

#### `WriteHigh`

Starts without bits, for writing from the highest on.

```foundation
fn WriteHigh() HighWriter
```

#### `WriteLow`

Starts without bits, for writing from the lowest on.

```foundation
fn WriteLow() LowWriter
```
