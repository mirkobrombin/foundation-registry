# Foundation API Reference

## Package `blake2`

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

#### `Settings`

What makes a digest differ from others of the same data.

```foundation
struct Settings
```

Fields:

- `Size usize`

  Holds the bytes of the digest.
- `Key Octets`

  Holds a secret, so that only its holders can make the digest, or nothing.
  It has at most as many bytes as the longest digest.
- `Salt Octets`

  Holds random bytes, or nothing: 16 for BLAKE2b and 8 for BLAKE2s.
- `Person Octets`

  Holds a mark of the program, or nothing, as long as the salt.

### Enums

#### `Kind`

Names a function of the BLAKE2 family.

```foundation
enum Kind
```

Variants:

- `B`

  BLAKE2b, with up to 64 bytes. It is made for machines of 64 bits.
- `S`

  BLAKE2s, with up to 32 bytes. It is made for small machines.

### Functions

#### `MaxSize`

Returns the most bytes that a digest can have.

```foundation
fn MaxSize(kind Kind) usize
```

#### `New`

Starts a plain digest of the longest size.

```foundation
fn New(kind Kind) Hasher
```

#### `NewWith`

Starts a digest with settings.

```foundation
fn NewWith(kind Kind, settings Settings) Result<Hasher, String>
```

#### `Plain`

Returns the settings of a plain digest with some bytes.

```foundation
fn Plain(size usize) Settings
```

#### `Sum`

Returns the digest of data that is all there, with the longest size.

```foundation
fn Sum(kind Kind, data Octets) Octets
```
