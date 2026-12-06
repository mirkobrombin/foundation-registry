# Foundation API Reference

## Package `protobuf`

### Types

#### `Field`

One field of a message. `Value` holds a varint or a fixed number;
`Data` holds the bytes of a length-delimited field.

```foundation
struct Field
```

Fields:

- `Number u64`

  Holds the field number.
- `Wire Wire`

  Holds how the field was written.
- `Value u64`

  Holds the number, or the length of the bytes.
- `Data own Bytes`

  Holds the bytes of a length-delimited field, empty otherwise.

##### Methods

###### `Integer`

Returns the value as int32 and int64 fields write it.

```foundation
fn Integer(self) i64
```

###### `Text`

Returns the bytes as text, empty when they are not UTF-8.

```foundation
fn Text(self) String
```

###### `ZigZag`

Returns the value as sint32 and sint64 fields write it.

```foundation
fn ZigZag(self) i64
```

#### `Reader`

Reads the fields of one message in order.

```foundation
struct Reader
```

##### Methods

###### `Next`

Returns the next field, nothing at the end of the message, or why
the message is malformed.

```foundation
fn Next(&self) Result<Option<own Field>, String>
```

#### `Writer`

Writes the fields of one message in the order they are given.

```foundation
struct Writer
```

##### Methods

###### `Bool`

Writes a bool as one varint byte.

```foundation
fn Bool(&self, field u64, value bool) void
```

###### `Bytes`

Writes bytes, a string or an embedded message.

```foundation
fn Bytes(&self, field u64, data Bytes) void
```

###### `Finish`

Returns the message written so far.

```foundation
fn Finish(&self) own Bytes
```

###### `Fixed32`

Writes four bytes, as fixed32 and float fields do.

```foundation
fn Fixed32(&self, field u64, value u64) void
```

###### `Fixed64`

Writes eight bytes, as fixed64 and double fields do.

```foundation
fn Fixed64(&self, field u64, value u64) void
```

###### `Integer`

Writes a signed integer as int32 and int64 fields do: a negative
value takes ten bytes.

```foundation
fn Integer(&self, field u64, value i64) void
```

###### `Text`

Writes a string.

```foundation
fn Text(&self, field u64, value String) void
```

###### `Unsigned`

Writes an unsigned integer as uint32, uint64 and enum fields do.

```foundation
fn Unsigned(&self, field u64, value u64) void
```

###### `ZigZag`

Writes a signed integer as sint32 and sint64 fields do.

```foundation
fn ZigZag(&self, field u64, value i64) void
```

### Enums

#### `Wire`

Names the wire type of a field.

```foundation
enum Wire
```

Variants:

- `Varint`

  An integer of up to ten bytes, seven bits each.
- `Fixed64`

  Eight bytes, least significant first.
- `Bytes`

  A length, then that many bytes.
- `Fixed32`

  Four bytes, least significant first.

### Functions

#### `MaxField`

Returns the highest field number protobuf allows.

```foundation
fn MaxField() u64
```

#### `MaxMessage`

Returns the largest message protobuf allows, in bytes.

```foundation
fn MaxMessage() u64
```

#### `NewReader`

Reads a copy of `data`, so the reader outlives it.

```foundation
fn NewReader(data Bytes) own Reader
```

#### `NewWriter`

Starts an empty message.

```foundation
fn NewWriter() own Writer
```
