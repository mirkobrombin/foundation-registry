# Foundation API Reference

## Package `sha3`

### Types

#### `Hasher`

Makes the digest of data that comes in parts.

```foundation
struct Hasher
```

##### Methods

###### `Stream`

Ends the data, and returns the bytes that come out of it. The hasher
stays as it is.

```foundation
fn Stream(self) Stream
```

###### `Sum`

Returns the digest of everything added so far. More can be added after.

```foundation
fn Sum(self) Octets
```

###### `Write`

Adds the next part of the data.

```foundation
fn Write(&self, data Octets) void
```

###### `WriteText`

Adds a text.

```foundation
fn WriteText(&self, data String) void
```

#### `Stream`

The bytes that come out of a function. They never end, but only those of a
SHAKE have a meaning beyond the size of the digest.

```foundation
struct Stream
```

##### Methods

###### `Read`

Returns the next bytes.

```foundation
fn Read(&self, count usize) Octets
```

### Enums

#### `Kind`

Names a function of the SHA-3 family.

```foundation
enum Kind
```

Variants:

- `SHA224`

  SHA3-224, with 28 bytes.
- `SHA256`

  SHA3-256, with 32 bytes.
- `SHA384`

  SHA3-384, with 48 bytes.
- `SHA512`

  SHA3-512, with 64 bytes.
- `Shake128`

  SHAKE128, with as many bytes as are asked for.
- `Shake256`

  SHAKE256, with as many bytes as are asked for.
- `Keccak256`

  Keccak with 32 bytes, as it was before the standard. Ethereum uses it.

### Functions

#### `BlockSize`

Returns the bytes that are taken at a time.

```foundation
fn BlockSize(kind Kind) usize
```

#### `New`

Starts a digest.

```foundation
fn New(kind Kind) Hasher
```

#### `Size`

Returns the bytes of a digest, or how many a SHAKE needs to be as strong as
it can be.

```foundation
fn Size(kind Kind) usize
```

#### `Sum`

Returns the digest of data that is all there.

```foundation
fn Sum(kind Kind, data Octets) Octets
```
