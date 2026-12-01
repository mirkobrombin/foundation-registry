# Foundation API Reference

## Package `gojson`

### Types

#### `Decoder`

Reads a JSON document that Go's encoding/json takes, and decodes its
values with the conversions and the messages of json.Unmarshal.

A type error does not stop decoding: like Go, the decoder keeps the
first one, and Finish reports it after the whole value was read.

```foundation
struct Decoder
```

##### Methods

###### `Bool`

Decodes a value into a Go bool.

```foundation
fn Bool(&self, value Value, target Target) Option<bool>
```

###### `Bytes`

Decodes a value into a Go []byte: base64 text, or an array of
numbers. Nothing comes back for `null`, which makes the slice nil,
or for an error, which is kept.

```foundation
fn Bytes(&self, value Value, target Target) Option<own Bytes>
```

###### `Finish`

Returns the first error kept, if any.

```foundation
fn Finish(self) Result<void, String>
```

###### `Int`

Decodes a value into a Go signed integer of a number of bits.

```foundation
fn Int(&self, value Value, target Target, bits u64) Option<i64>
```

###### `IsNull`

Reports whether a value is `null`.

```foundation
fn IsNull(self, value Value) bool
```

###### `Items`

Starts walking the elements of an array.

```foundation
fn Items(self, value Value) Items
```

###### `Kind`

Tells what a value is.

```foundation
fn Kind(self, value Value) Kind
```

###### `List`

Starts walking an array decoded into a Go slice; nothing comes back
for `null`, which makes the slice nil, or for a type error, which
leaves it as it is. Tell the two apart with IsNull.

```foundation
fn List(&self, value Value, target Target) Option<Items>
```

###### `Members`

Starts walking the members of an object.

```foundation
fn Members(self, value Value) Members
```

###### `Object`

Starts walking an object decoded into a Go struct; nothing comes
back for `null` or for a type error.

```foundation
fn Object(&self, value Value, target Target) Option<Members>
```

###### `Raw`

Returns a value as written in the document.

```foundation
fn Raw(self, value Value) own Bytes
```

###### `Root`

Returns the value the whole document holds.

```foundation
fn Root(self) Value
```

###### `Save`

Keeps the first error met while decoding.

```foundation
fn Save(&self, message String) void
```

###### `Text`

Decodes a value into a Go string. Nothing comes back for `null`,
which leaves the field as it is, or for a type error, which is kept.

```foundation
fn Text(&self, value Value, target Target) Option<String>
```

###### `Time`

Decodes a value into a Go time.Time as Time.UnmarshalJSON does,
from the bytes between the quotes, escapes untouched. Nothing comes
back for `null`. The error stops decoding, as in Go.

```foundation
fn Time(self, value Value) Result<Option<Time>, String>
```

###### `Uint`

Decodes a value into a Go unsigned integer of a number of bits.

```foundation
fn Uint(&self, value Value, target Target, bits u64) Option<u64>
```

###### `Unquote`

Returns a string value decoded as Go decodes it: escapes replaced,
and every byte that is not part of valid UTF-8, or an escaped
surrogate without its pair, made U+FFFD.

```foundation
fn Unquote(self, value Value) String
```

#### `Items`

Walks the elements of an array in order.

```foundation
struct Items
```

Fields:

- `Value Value`

  Holds the element Next stopped at.

##### Methods

###### `Next`

Moves to the next element; false after the last one.

```foundation
fn Next(&self, decoder Decoder) bool
```

#### `Members`

Walks the members of an object in the order they are written.

```foundation
struct Members
```

Fields:

- `Key String`

  Holds the name of the member Next stopped at, decoded.
- `Value Value`

  Holds the value of that member.

##### Methods

###### `Next`

Moves to the next member; false after the last one.

```foundation
fn Next(&self, decoder Decoder) bool
```

#### `Target`

Names what a value is decoded into, for the message of a type error,
as Go's encoding/json names it: the struct the field belongs to, the
path of JSON names from the top, and the Go type of the field.

```foundation
struct Target
```

Fields:

- `Struct String`

  Holds the name of the struct type, as `header`, or nothing for a
  value decoded at the top.
- `Field String`

  Holds the JSON names from the top down to the field, joined with
  dots; array elements add nothing.
- `Type String`

  Holds the Go type as Go writes it, as `int`, `[]uint8` or
  `main.header`.

#### `Time`

A moment as Go's time.Time writes it to JSON: seconds since 1970 UTC,
nanoseconds within that second, and the offset east of UTC, in
seconds, of the zone it is written in.

```foundation
struct Time
```

Fields:

- `Seconds i64`

  Counts seconds since 1970-01-01T00:00:00Z.
- `Nanoseconds i64`

  Counts nanoseconds within the second, from 0 to 999999999.
- `Offset i64`

  Holds how many seconds the zone is ahead of UTC.

##### Methods

###### `IsZero`

Reports whether this is Go's zero time, 0001-01-01T00:00:00Z.

```foundation
fn IsZero(self) bool
```

#### `Value`

Marks where a value lies in the document of a Decoder.

```foundation
struct Value
```

#### `Writer`

Writes a JSON document as Go's json.Marshal writes one: no spaces,
strings with `<`, `>` and `&` escaped, []byte as base64 and times as
RFC 3339. Fields come in the order they are written.

A value that cannot be written, a time past year 9999 for one, fails
the whole document with Go's message, given by Compact.

```foundation
struct Writer
```

##### Methods

###### `Bool`

Writes `true` or `false`.

```foundation
fn Bool(&self, value bool) void
```

###### `Bytes`

Writes bytes as Go writes a []byte that is not nil: base64 text.

```foundation
fn Bytes(&self, data Bytes) void
```

###### `Close`

Closes the object opened last.

```foundation
fn Close(&self) void
```

###### `CloseList`

Closes the array opened last.

```foundation
fn CloseList(&self) void
```

###### `Compact`

Returns the document as json.Marshal writes it.

```foundation
fn Compact(self) Result<String, String>
```

###### `Indented`

Returns the document as json.MarshalIndent writes it: each member
and element on a line of its own, after the prefix and one indent
for each level, and empty objects and arrays kept as `{}` and `[]`.

```foundation
fn Indented(self, prefix String, indent String) Result<String, String>
```

###### `Int`

Writes a signed integer.

```foundation
fn Int(&self, value i64) void
```

###### `Key`

Writes the name of the next member of an object.

```foundation
fn Key(&self, name String) void
```

###### `Null`

Writes `null`, as Go writes a nil slice or pointer.

```foundation
fn Null(&self) void
```

###### `Open`

Opens an object.

```foundation
fn Open(&self) void
```

###### `OpenList`

Opens an array.

```foundation
fn OpenList(&self) void
```

###### `Raw`

Writes a value already in JSON, as it is.

```foundation
fn Raw(&self, value String) void
```

###### `Text`

Writes a string.

```foundation
fn Text(&self, value String) void
```

###### `Time`

Writes a time as Time.MarshalJSON does.

```foundation
fn Time(&self, moment Time) void
```

###### `Uint`

Writes an unsigned integer.

```foundation
fn Uint(&self, value u64) void
```

### Enums

#### `Kind`

Tells what a JSON value is.

```foundation
enum Kind
```

Variants:

- `Null`

  The literal `null`.
- `Bool`

  `true` or `false`.
- `Number`

  A number, kept as written.
- `Text`

  A string.
- `List`

  An array.
- `Object`

  An object.

### Functions

#### `DecodeBase64`

Decodes base64 text with the standard alphabet and padding as Go's
base64.StdEncoding.Decode does: line ends are skipped and the bits
after the last byte are not checked. The error reads as Go's.

```foundation
fn DecodeBase64(value String) Result<own Bytes, String>
```

#### `EncodeBase64`

Encodes bytes as base64 with the standard alphabet and padding, as
Go's base64.StdEncoding does.

```foundation
fn EncodeBase64(data Bytes) Result<String, String>
```

#### `Field`

Names a field of a struct as the target of a value.

```foundation
fn Field(structName String, path String, goType String) Target
```

#### `FormatTime`

Writes a time as RFC 3339 with nanoseconds, the way Time.MarshalJSON
writes it, without the quotes. Years before 0 or after 9999 are
refused with Go's message.

```foundation
fn FormatTime(moment Time) Result<String, String>
```

#### `Indent`

Lays out a document without spaces as json.Indent does.

```foundation
fn Indent(compact String, prefix String, indent String) String
```

#### `Named`

Reports whether an object member's name selects a struct field the way
Go matches them: letters compared without case, the Kelvin sign taken
for K and the long s for S, as Go's case folding does. The field name
must be ASCII.

```foundation
fn Named(key String, name String) bool
```

#### `NewDecoder`

Checks a document as json.Unmarshal does before it decodes anything,
and makes a Decoder for it. The error reads as Go's.

```foundation
fn NewDecoder(data Bytes) Result<own Decoder, String>
```

#### `NewTextDecoder`

Makes a Decoder for a document held as text.

```foundation
fn NewTextDecoder(document String) Result<own Decoder, String>
```

#### `NewWriter`

Starts an empty document.

```foundation
fn NewWriter() Writer
```

#### `ParseTime`

Reads a time as Time.UnmarshalJSON reads the bytes between the quotes:
strict RFC 3339, with Go's messages.

```foundation
fn ParseTime(value Bytes) Result<Time, String>
```

#### `Top`

Names the value a whole document is decoded into.

```foundation
fn Top(goType String) Target
```

#### `UnixTime`

Makes a time in UTC.

```foundation
fn UnixTime(seconds i64, nanoseconds i64) Time
```

#### `ZeroTime`

Returns Go's zero time.

```foundation
fn ZeroTime() Time
```
