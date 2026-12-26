# Foundation API Reference

## Package `octets`

### Types

#### `Octets`

Bytes in a single block of memory that grows at its end. A byte is given
and returned as a number from 0 to 255.

```foundation
struct Octets
```

##### Methods

###### `Add`

Adds other bytes at the end.

```foundation
fn Add(&self, part Octets) void
```

###### `AddBytes`

Adds bytes of the standard library.

```foundation
fn AddBytes(&self, part Bytes) void
```

###### `AddPart`

Adds the bytes of another block from a position up to another one. A
range that is not inside it panics.

```foundation
fn AddPart(&self, from Octets, start usize, end usize) void
```

###### `AddText`

Adds the bytes of a text.

```foundation
fn AddText(&self, part String) void
```

###### `Alike`

Counts how many bytes in a row are the same at two positions, `most` at
most. Stops at the end of the bytes.

```foundation
fn Alike(self, first usize, second usize, most usize) usize
```

###### `At`

Returns the byte at a position. A position past the end panics, as an
array index does.

```foundation
fn At(self, index usize) u64
```

###### `Big`

Returns the number of `size` bytes, eight at most, at a position, the
highest byte first. Bytes past the end panic.

```foundation
fn Big(self, index usize, size usize) u64
```

###### `Bytes`

Returns the bytes as the standard library holds them.

```foundation
fn Bytes(self) own Bytes
```

###### `Clear`

Drops every byte and keeps the memory for new ones.

```foundation
fn Clear(&self) void
```

###### `Compare`

Returns -1, 0 or 1 when these bytes come before, with or after others.

```foundation
fn Compare(self, other Octets) i32
```

###### `Copy`

Returns a copy of the bytes.

```foundation
fn Copy(self) Octets
```

###### `Equal`

Reports whether two blocks hold the same bytes. How long it takes tells
where they differ, so do not compare secrets with it.

```foundation
fn Equal(self, other Octets) bool
```

###### `Find`

Finds a byte at a position or after it.

```foundation
fn Find(self, value u64, from usize) Option<usize>
```

###### `FindPart`

Finds several bytes in a row at a position or after it.

```foundation
fn FindPart(self, part Octets, from usize) Option<usize>
```

###### `Hex`

Returns the bytes as pairs of hexadecimal digits.

```foundation
fn Hex(self) String
```

###### `Holds`

Reports whether other bytes stand at a position.

```foundation
fn Holds(self, part Octets, index usize) bool
```

###### `IsEmpty`

Reports whether there are no bytes.

```foundation
fn IsEmpty(self) bool
```

###### `Len`

Counts the bytes.

```foundation
fn Len(self) usize
```

###### `Little`

Returns the number of `size` bytes, eight at most, at a position, the
lowest byte first. Bytes past the end panic.

```foundation
fn Little(self, index usize, size usize) u64
```

###### `Part`

Returns a copy of the bytes from a position up to another one. A range
that is not inside them panics.

```foundation
fn Part(self, start usize, end usize) Octets
```

###### `Push`

Adds a byte at the end. Only the lowest eight bits of the value count.

```foundation
fn Push(&self, value u64) void
```

###### `PushBig`

Adds a number of `size` bytes, the highest byte first.

```foundation
fn PushBig(&self, value u64, size usize) void
```

###### `PushCode`

Adds a character in UTF-8. A code point that no text can hold becomes
U+FFFD.

```foundation
fn PushCode(&self, code u64) void
```

###### `PushLittle`

Adds a number of `size` bytes, the lowest byte first.

```foundation
fn PushLittle(&self, value u64, size usize) void
```

###### `PushVarint`

Adds a number in as few groups of seven bits as it needs, the lowest
first, as protocol buffers write it.

```foundation
fn PushVarint(&self, value u64) void
```

###### `Repeat`

Adds `size` bytes that start `distance` before the end, which may be
bytes that this call adds. This is how compressed data repeats itself. A
distance of zero or past the start panics.

```foundation
fn Repeat(&self, distance usize, size usize) void
```

###### `Resize`

Makes the length `count`, dropping bytes from the end or adding `fill`
there.

```foundation
fn Resize(&self, count usize, fill u64) void
```

###### `Set`

Writes the byte at a position. A position past the end panics. Only
the lowest eight bits of the value count.

```foundation
fn Set(&self, index usize, value u64) void
```

###### `SetBig`

Writes a number over `size` bytes at a position, the highest first.

```foundation
fn SetBig(&self, index usize, value u64, size usize) void
```

###### `SetLittle`

Writes a number over `size` bytes at a position, the lowest first.

```foundation
fn SetLittle(&self, index usize, value u64, size usize) void
```

###### `Text`

Returns the bytes as a text, or nothing when they are not UTF-8.

```foundation
fn Text(self) Option<String>
```

#### `Reader`

Reads bytes from the start to the end. What reaches past the end gives
nothing and moves nothing, so data that is cut short cannot do harm.

```foundation
struct Reader
```

##### Methods

###### `Big`

Reads a number of `size` bytes, eight at most, the highest first.

```foundation
fn Big(&self, size usize) Option<u64>
```

###### `Byte`

Reads a byte.

```foundation
fn Byte(&self) Option<u64>
```

###### `Left`

Counts the bytes that are left.

```foundation
fn Left(self) usize
```

###### `Little`

Reads a number of `size` bytes, eight at most, the lowest first.

```foundation
fn Little(&self, size usize) Option<u64>
```

###### `Peek`

Returns the next byte and stays before it.

```foundation
fn Peek(self) Option<u64>
```

###### `Position`

Returns the position of the next byte.

```foundation
fn Position(self) usize
```

###### `Skip`

Goes over the next bytes, and tells whether there were as many.

```foundation
fn Skip(&self, size usize) bool
```

###### `Take`

Reads the next bytes.

```foundation
fn Take(&self, size usize) Option<Octets>
```

###### `Text`

Reads the next bytes as a text. Bytes that are not UTF-8 give nothing.

```foundation
fn Text(&self, size usize) Option<String>
```

###### `Varint`

Reads a number in groups of seven bits, the lowest first. More than
64 bits give nothing.

```foundation
fn Varint(&self) Option<u64>
```

### Functions

#### `FromBytes`

Makes a block with a copy of bytes of the standard library.

```foundation
fn FromBytes(value Bytes) Octets
```

#### `FromHex`

Reads pairs of hexadecimal digits, in either case. Returns nothing when
there is anything else.

```foundation
fn FromHex(value String) Option<Octets>
```

#### `FromText`

Makes a block with the bytes of a text.

```foundation
fn FromText(value String) Octets
```

#### `Narrowed`

Returns the bits of the narrower real number with the same value as one of
64 bits, or nothing when there is none.

```foundation
fn Narrowed(bits u64, exponent u64, fraction u64) Option<u64>
```

#### `New`

Makes an empty block.

```foundation
fn New() Octets
```

#### `Read`

Makes a reader of some bytes.

```foundation
fn Read($data Octets) Reader
```

#### `Signed`

Returns the signed number that has the same 64 bits, in two's complement.

```foundation
fn Signed(value u64) i64
```

#### `Single`

Returns the bits of the 32-bit real number nearest to one of 64 bits. The
even one counts when two are as near, and what is too large is infinite.

```foundation
fn Single(bits u64) u64
```

#### `UnZigZag`

Maps a number back to the one that `ZigZag` was given.

```foundation
fn UnZigZag(value u64) i64
```

#### `Unsigned`

Returns the 64 bits of a signed number, in two's complement.

```foundation
fn Unsigned(value i64) u64
```

#### `Widened`

Returns the bits of a 64-bit real number with the value of a narrower one,
which has `exponent` bits for its exponent and `fraction` for its fraction:
8 and 23 for 32 bits, 5 and 10 for 16 bits.

```foundation
fn Widened(bits u64, exponent u64, fraction u64) u64
```

#### `ZigZag`

Maps a signed number to one without a sign, so that numbers near zero
stay small: 0, -1, 1, -2 become 0, 1, 2, 3.

```foundation
fn ZigZag(value i64) u64
```
