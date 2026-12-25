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

#### `NewLowDecoder`

Makes a decoder from the bits of the code of each symbol, for codes whose
first bit is the lowest of what is read. Lengths that need more codes than
there are give nothing. Lengths that leave codes free are taken: ask
`IsFull` when a format forbids them.

```foundation
fn NewLowDecoder(lengths Words) Option<Decoder>
```

#### `Reversed`

Turns the bits of a code around, for formats that write its first bit as the
lowest one, such as Deflate and Brotli.

```foundation
fn Reversed(code u64, length u64) u64
```
