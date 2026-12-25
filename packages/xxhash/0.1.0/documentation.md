# Foundation API Reference

## Package `xxhash`

### Types

#### `Hash32`

A hash of 32 bits over data that comes in parts.

```foundation
struct Hash32
```

##### Methods

###### `Sum`

Returns the hash of all parts so far. More may follow.

```foundation
fn Sum(self) u64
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

#### `Hash64`

A hash of 64 bits over data that comes in parts.

```foundation
struct Hash64
```

##### Methods

###### `Sum`

Returns the hash of all parts so far. More may follow.

```foundation
fn Sum(self) u64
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

#### `New32`

Starts a hash of 32 bits. Only the lowest 32 bits of the seed count.

```foundation
fn New32(seed u64) Hash32
```

#### `New64`

Starts a hash of 64 bits.

```foundation
fn New64(seed u64) Hash64
```

#### `Sum32`

Returns the hash of 32 bits of some bytes, XXH32.

```foundation
fn Sum32(data Octets, seed u64) u64
```

#### `Sum64`

Returns the hash of 64 bits of some bytes, XXH64.

```foundation
fn Sum64(data Octets, seed u64) u64
```
