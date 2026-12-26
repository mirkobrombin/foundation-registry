# Foundation API Reference

## Package `snappy`

### Functions

#### `Compress`

Compresses data as a file or a stream, with a checksum for each piece.

```foundation
fn Compress(data Octets) Octets
```

#### `CompressBlock`

Compresses data as one bare block, as databases and network protocols use
them.

```foundation
fn CompressBlock(data Octets) Octets
```

#### `CompressJava`

Compresses data the way of the Java library, which Kafka and Cassandra use:
blocks with their sizes and no checksums.

```foundation
fn CompressJava(data Octets) Octets
```

#### `Decompress`

Reads what `Compress` writes, also several streams in a row. The limit
bounds the bytes that it may give. The error tells what is wrong.

```foundation
fn Decompress(data Octets, limit usize) Result<Octets, String>
```

#### `DecompressBlock`

Reads one bare block. The limit bounds the bytes that it may give. The error
tells what is wrong with it.

```foundation
fn DecompressBlock(data Octets, limit usize) Result<Octets, String>
```

#### `DecompressJava`

Reads what `CompressJava` writes, and also a bare block, as other programs
put one in its place.

```foundation
fn DecompressJava(data Octets, limit usize) Result<Octets, String>
```
