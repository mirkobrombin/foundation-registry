# Foundation API Reference

## Package `lz4`

### Functions

#### `Compress`

Compresses bytes as a frame, as the `lz4` program writes files: with the
size and a checksum of the data.

```foundation
fn Compress(data Octets) Octets
```

#### `CompressBlock`

Compresses bytes as one block, without anything that tells their size or
finds damage. Use `Compress` for files.

```foundation
fn CompressBlock(data Octets) Octets
```

#### `Decompress`

Reads the frames of a file, one after the other, which give `limit` bytes at
most. Damage is told from the checksums. Frames that belong to other
programs are skipped.

```foundation
fn Decompress(data Octets, limit usize) Result<Octets, String>
```

#### `DecompressBlock`

Reads one block, which gives `limit` bytes at most.

```foundation
fn DecompressBlock(data Octets, limit usize) Result<Octets, String>
```

#### `DecompressBlockWith`

Reads one block that also repeats bytes that came before it, such as a
dictionary.

```foundation
fn DecompressBlockWith(data Octets, before Octets, limit usize) Result<Octets, String>
```
