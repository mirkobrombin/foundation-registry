# Foundation API Reference

## Package `sha2`

### Types

#### `Hasher`

Makes the digest of data that comes in parts.

```foundation
struct Hasher
```

##### Methods

###### `Sum`

Returns the digest of everything added so far. More can be added after.

```foundation
fn Sum(self) own Bytes
```

###### `Write`

Adds the next part of the data.

```foundation
fn Write(&self, data Bytes) void
```

### Enums

#### `Kind`

Names a function of the SHA-2 family.

```foundation
enum Kind
```

Variants:

- `SHA224`

  SHA-224, with 28 bytes.
- `SHA256`

  SHA-256, with 32 bytes.
- `SHA384`

  SHA-384, with 48 bytes.
- `SHA512`

  SHA-512, with 64 bytes.
- `SHA512For256`

  SHA-512/256, with 32 bytes. On long data it is faster than SHA-256, and
  nobody can add to the data without knowing it.

### Functions

#### `BlockSize`

Returns the bytes that are taken at a time.

```foundation
fn BlockSize(kind Kind) u64
```

#### `Hmac`

Returns the message authentication code of RFC 2104: only who holds the
key can make it. Compare codes with `bytes.ConstantTimeEqual`.

```foundation
fn Hmac(kind Kind, key Bytes, data Bytes) own Bytes
```

#### `New`

Starts a digest.

```foundation
fn New(kind Kind) Hasher
```

#### `Size`

Returns the bytes a digest takes.

```foundation
fn Size(kind Kind) u64
```

#### `Sum`

Returns the digest of data that is all there.

```foundation
fn Sum(kind Kind, data Bytes) own Bytes
```
