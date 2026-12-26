# Foundation API Reference

## Package `hpack`

### Types

#### `Decoder`

Reads the header blocks of one direction of a connection. All of them must
go through it, in their order.

```foundation
struct Decoder
```

##### Methods

###### `Allow`

Sets the size of the table that the other side is allowed from now on.
The other side answers in its next block, as far as it has to.

```foundation
fn Allow(&self, size usize) void
```

###### `Read`

Reads a whole block. The limit bounds the names and values together,
with 32 bytes more for each field, as HTTP counts them. After an error,
which tells the reason, the connection cannot go on.

```foundation
fn Read(&self, block Octets, limit usize) Result<Vec<Field>, String>
```

#### `Encoder`

Writes the header blocks of one direction of a connection. They must be
sent in the order in which they were written.

```foundation
struct Encoder
```

##### Methods

###### `Resize`

Sets the size of the table. The other side must allow it, and hears of
it in the next block.

```foundation
fn Resize(&self, size usize) void
```

###### `Write`

Writes a header.

```foundation
fn Write(&self, fields Vec<Field>) Octets
```

#### `Field`

A header field.

```foundation
struct Field
```

Fields:

- `Name Octets`

  Holds the name, which is in small letters in HTTP/2.
- `Value Octets`

  Holds the value.
- `IsSecret bool`

  Tells that the value must not be kept by anybody on the way, as for
  passwords.

##### Methods

###### `Copy`

Returns another one with the same contents.

```foundation
fn Copy(self) Field
```

### Functions

#### `NewDecoder`

Makes a decoder. The number is the size of the table that the other side
was allowed, which is 4096 as long as nothing else was said.

```foundation
fn NewDecoder(size usize) Decoder
```

#### `NewEncoder`

Makes an encoder with a table of 4096 bytes, as every side has room for.

```foundation
fn NewEncoder() Encoder
```

#### `Text`

Makes a field out of texts.

```foundation
fn Text(name String, value String) Field
```
