# Foundation API Reference

## Package `huffman`

### Types

#### `Decoder`

Finds symbols by their codes. Codes of up to 9 bits take one look into a
table.

```foundation
struct Decoder
```

##### Methods

###### `Find`

Finds the symbol that the next bits begin with, given `Longest` of them.
Returns the symbol times 256 plus the bits of its code. The lowest byte
is zero when no code is like that.

```foundation
fn Find(self, bits u64) u64
```

###### `Longest`

Returns the bits of the longest code, which is how many bits `Find`
needs.

```foundation
fn Longest(self) u64
```

#### `DecoderSet`

Holds many codes together, for formats that change between them all the
time, such as Brotli and JPEG. They are numbered in the order they came.

```foundation
struct DecoderSet
```

##### Methods

###### `Add`

Adds a code from the bits of each symbol. Returns whether there are
enough codes for them, and adds nothing if not.

```foundation
fn Add(&self, lengths Words) bool
```

###### `AddLone`

Adds a code of one symbol that takes no bits at all.

```foundation
fn AddLone(&self, symbol u64) void
```

###### `Find`

Finds a symbol in one of the codes, as `Decoder.Find` does. With codes
whose first bit is the lowest there may be more bits than needed.

```foundation
fn Find(self, index usize, bits u64) u64
```

###### `Len`

Counts the codes.

```foundation
fn Len(self) usize
```

###### `Longest`

Returns the bits of the longest code of one of the codes.

```foundation
fn Longest(self, index usize) u64
```

### Functions

#### `Codes`

Returns the canonical code of each symbol from the bits of all: shorter
codes come first, and codes of the same length in the order of their
symbols. The first bit of a code is its highest.

```foundation
fn Codes(lengths Words) Words
```

#### `IsFull`

Tells whether the lengths leave no code free, as most formats want.

```foundation
fn IsFull(lengths Words) bool
```

#### `Lengths`

Finds how many bits the code of each symbol takes so that all symbols
together take the fewest. `counts` tells how often each one is seen, and no
code gets more bits than `most`. A symbol that is never seen gets none. A
symbol that is alone gets one bit, though half of the codes are free then.
Nothing is returned when there are too many symbols for so few bits.

```foundation
fn Lengths(counts Words, most u64) Option<Words>
```

#### `NewHighDecoder`

Makes a decoder for codes whose first bit is the highest of what is read.

```foundation
fn NewHighDecoder(lengths Words) Option<Decoder>
```

#### `NewHighDecoders`

Starts a set for codes whose first bit is the highest of what is read.

```foundation
fn NewHighDecoders() DecoderSet
```

#### `NewLowDecoder`

Makes a decoder from the bits of the code of each symbol, for codes whose
first bit is the lowest of what is read. Lengths that need more codes than
there are give nothing. Lengths that leave codes free are taken: ask
`IsFull` when a format forbids them.

```foundation
fn NewLowDecoder(lengths Words) Option<Decoder>
```

#### `NewLowDecoders`

Starts a set for codes whose first bit is the lowest of what is read.

```foundation
fn NewLowDecoders() DecoderSet
```

#### `Reversed`

Turns the bits of a code around, for formats that write its first bit as the
lowest one, such as Deflate and Brotli.

```foundation
fn Reversed(code u64, length u64) u64
```
