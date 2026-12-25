# Foundation API Reference

## Package `sha1`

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

### Functions

#### `Hmac`

Returns the message authentication code of RFC 2104: only who holds the
key can make it. Compare codes with `bytes.ConstantTimeEqual`.

```foundation
fn Hmac(key Bytes, data Bytes) own Bytes
```

#### `New`

Starts a digest.

```foundation
fn New() Hasher
```

#### `Sum`

Returns the digest of data that is all there.

```foundation
fn Sum(data Bytes) own Bytes
```
