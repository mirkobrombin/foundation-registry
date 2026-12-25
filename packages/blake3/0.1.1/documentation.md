# Foundation API Reference

## Package `blake3`

### Types

#### `Hash`

The hash of data that comes in parts.

```foundation
struct Hash
```

##### Methods

###### `Sum`

Returns the hash of all parts so far, with 32 bytes. More may follow.

```foundation
fn Sum(self) Octets
```

###### `SumOf`

Returns a hash with as many bytes as asked for. A longer one starts with
the shorter ones.

```foundation
fn SumOf(self, size usize) Octets
```

###### `Write`

Adds a part of the data.

```foundation
fn Write(&self, part Octets) void
```

###### `WriteBytes`

Adds bytes of the standard library.

```foundation
fn WriteBytes(&self, part Bytes) void
```

###### `WriteText`

Adds a text.

```foundation
fn WriteText(&self, part String) void
```

### Functions

#### `New`

Starts a hash.

```foundation
fn New() Hash
```

#### `NewDerived`

Starts a hash that makes keys from another key, which is written to it. The
context is a fixed text that names the program and what the key is for, such
as `example.com 2026-01-01 session tokens`. Do not use it for passwords.

```foundation
fn NewDerived(context String) Hash
```

#### `NewKeyed`

Starts a hash that only the holder of a key can compute, to sign messages
with. Compare it with `bytes.ConstantTimeEqual`. Returns nothing unless the
key has 32 bytes.

```foundation
fn NewKeyed(key Octets) Option<Hash>
```

#### `Sum`

Returns the hash of some bytes, with 32 bytes.

```foundation
fn Sum(data Octets) Octets
```

#### `SumText`

Returns the hash of a text, with 32 bytes.

```foundation
fn SumText(value String) Octets
```
