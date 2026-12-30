# Foundation API Reference

## Package `avro`

### Types

#### `Decoder`

Reads values that were written with a schema.

```foundation
struct Decoder
```

Fields:

- `Values Values`

  Holds the last value that was read.

##### Methods

###### `Read`

Reads a value, which replaces the last one. The bytes must hold nothing
else. The error tells at which byte it is.

```foundation
fn Read(&self, data Octets) Result<Node, String>
```

#### `Encoder`

Writes values as a schema wants them, step by step: `StartMap`, `Key` and
`End` for records and maps, `StartList` and `End` for lists, and a method for
each plain value. The fields of a record may come in any order, and those
that are missing take what the schema has for them. A value for a union takes
the type that suits it best, unless `Choose` names another one. What is wrong
is told at the end, by `Finish`.

Each list, map or record that is open is a row of `open`: its type, where it
starts, how many values it has, where its places are in `spans` and the
field that comes next, counted from one. Records have the start, counted from
one, and the end of each field there.

```foundation
struct Encoder
```

##### Methods

###### `Bool`

Writes true or false.

```foundation
fn Bool(&self, value bool) void
```

###### `Bytes`

Writes bytes. Where the schema tells their count, it has to be right.

```foundation
fn Bytes(&self, value Octets) void
```

###### `Choose`

Names the type of a union for the next value, such as `string` or
`org.example.User`.

```foundation
fn Choose(&self, name String) void
```

###### `Decimal`

Writes an exact number, where the schema has bytes that mean one. It must
not have more places nor digits than the schema allows.

```foundation
fn Decimal(&self, value Decimal) void
```

###### `End`

Ends the list, map or record that was started last.

```foundation
fn End(&self) void
```

###### `Finish`

Returns the bytes of the value and leaves the encoder ready for the next
one. The error tells what was wrong first.

```foundation
fn Finish(&self) Result<Octets, String>
```

###### `Float`

Writes a real number.

```foundation
fn Float(&self, value f64) void
```

###### `Integer`

Writes a whole number. It becomes a real one when the schema wants that.

```foundation
fn Integer(&self, value i64) void
```

###### `Key`

Names the field of a record or the value of a map that comes next.

```foundation
fn Key(&self, name String) void
```

###### `Null`

Writes nothing, where the schema has `null`.

```foundation
fn Null(&self) void
```

###### `StartList`

Starts a list. What comes until `End` belongs to it.

```foundation
fn StartList(&self) void
```

###### `StartMap`

Starts a record or a map. Until `End`, each value needs a `Key` before.

```foundation
fn StartMap(&self) void
```

###### `Text`

Writes a text, or a symbol where the schema has a list of them.

```foundation
fn Text(&self, value String) void
```

###### `Value`

Writes a value that was read, with all that it has inside.

```foundation
fn Value(&self, from Values, node Node) void
```

#### `File`

Reads a file of values, one after another. The file has its schema with it.

```foundation
struct File
```

Fields:

- `Values Values`

  Holds the value that was read last.
- `Limit usize`

  Holds how many bytes a block of values may have, 256 MB when nobody says
  otherwise.

##### Methods

###### `Next`

Reads the next value and tells whether there was one. It is in `Values`
until the next call.

```foundation
fn Next(&self) Result<bool, String>
```

###### `Note`

Returns what the file has under a name besides its values, or nothing.

```foundation
fn Note(self, name String) Option<Octets>
```

###### `Schema`

Returns the schema that the values were written with.

```foundation
fn Schema(self) Schema
```

#### `FileWriter`

Writes a file of values, one after another. Write each with `Values` and call
`Next` after it.

```foundation
struct FileWriter
```

Fields:

- `Values Encoder`

  Writes the next value.
- `Block usize`

  Holds how many bytes a block of values gets before the next one begins,
  64 KB when nobody says otherwise.

##### Methods

###### `Finish`

Ends the file and returns the bytes that were not taken yet.

```foundation
fn Finish(&self) Result<Octets, String>
```

###### `Next`

Ends a value. When something is wrong with it, it is left out and the
error tells why.

```foundation
fn Next(&self) Result<void, String>
```

###### `SetNote`

Adds a note about the file. This is only possible before the first
`Take`. Names that start with `avro.` belong to the format.

```foundation
fn SetNote(&self, name String, value Octets) void
```

###### `Take`

Returns the bytes that are ready and forgets them, to write large files
piece by piece.

```foundation
fn Take(&self) Octets
```

#### `Message`

A value with the number of its schema.

```foundation
struct Message
```

Fields:

- `Schema u64`

  Holds the number that stands for the schema.
- `Content Octets`

  Holds the value.

#### `Node`

Names a value among those that were read.

```foundation
struct Node
```

#### `Schema`

Tells what values look like. Without it nobody can read them.

Each type is a row of `types`: the number of its kind, its name, the first of
its kids and their count, its size, its meaning, the precision and the scale
of a decimal number, the first of its other names and their count, and the
symbol that stands for unknown ones. Texts are counted from one, so that zero
is none. The kids of a record are rows of `fields`: the name, the type,
whether there is a value for when it is missing, where that starts and ends
in `defaults`, the first of the other names and their count.

```foundation
struct Schema
```

##### Methods

###### `Canonical`

Returns the schema in the one form that all programs agree on, without
what does not matter for reading.

```foundation
fn Canonical(self) String
```

###### `Copy`

Returns the same schema again.

```foundation
fn Copy(self) Schema
```

###### `Fingerprint`

Returns a number that stands for the schema: the one with 64 bits that
the standard defines.

```foundation
fn Fingerprint(self) u64
```

###### `FromJSON`

Writes a value in JSON as the schema wants it. Fields that are missing
take what the schema has for them, and a value for a union takes the
first type that fits. Bytes are texts whose signs stand for one each.

```foundation
fn FromJSON(self, source String) Result<Octets, String>
```

###### `Kind`

Tells what the values are.

```foundation
fn Kind(self) Kind
```

###### `Name`

Returns the whole name of a record, a list of words or fixed bytes, such
as `org.example.User`, and else the word for its kind.

```foundation
fn Name(self) String
```

###### `Source`

Returns the schema as it was written.

```foundation
fn Source(self) String
```

#### `Values`

Holds a value that was read, with all that it has inside. Reading the next
one replaces it.

Each value is a row of `nodes`: its type and two numbers. They are the bits
of a number, the start and the end of a text, or the first of the kids and
their count.

```foundation
struct Values
```

##### Methods

###### `AsBool`

Returns true or false.

```foundation
fn AsBool(self, node Node) Option<bool>
```

###### `AsBytes`

Returns the bytes of a value of that kind or of a text.

```foundation
fn AsBytes(self, node Node) Option<Octets>
```

###### `AsDecimal`

Returns an exact number with the places that the schema gives it.

```foundation
fn AsDecimal(self, node Node) Option<Decimal>
```

###### `AsFloat`

Returns a real number, or a whole one as a real one.

```foundation
fn AsFloat(self, node Node) Option<f64>
```

###### `AsInteger`

Returns a whole number.

```foundation
fn AsInteger(self, node Node) Option<i64>
```

###### `AsText`

Returns a text, or the word that a symbol is. There is none when the
bytes are not UTF-8.

```foundation
fn AsText(self, node Node) Option<String>
```

###### `Each`

Visits the values of a list, a map or a record.

```foundation
fn Each(self, node Node, visit fn(Node) void) void
```

###### `Field`

Finds a field of a record or a value of a map.

```foundation
fn Field(self, node Node, name String) Option<Node>
```

###### `IsNull`

Tells whether there is nothing, as unions with `null` have it.

```foundation
fn IsNull(self, node Node) bool
```

###### `Item`

Returns a value of a list or a map, or a field of a record, by its place,
counted from zero.

```foundation
fn Item(self, node Node, place usize) Option<Node>
```

###### `JSON`

Returns a value as JSON. Bytes are texts whose signs stand for one each,
and so are the numbers that JSON does not know.

```foundation
fn JSON(self, node Node) Result<String, String>
```

###### `Kind`

Tells what a value is.

```foundation
fn Kind(self, node Node) Kind
```

###### `Len`

Counts the values of a list, a map or a record.

```foundation
fn Len(self, node Node) usize
```

###### `Meaning`

Returns what a value means beside what it is, such as `timestamp-millis`
or `uuid`, or nothing.

```foundation
fn Meaning(self, node Node) String
```

###### `Name`

Returns the whole name of the record, the list of words or the fixed
bytes that a value is, and else the word for its kind.

```foundation
fn Name(self, node Node) String
```

###### `NameAt`

Returns the name of a field of a record or of a value of a map by its
place, or nothing when there is none.

```foundation
fn NameAt(self, node Node, place usize) String
```

###### `Root`

Returns the outermost value.

```foundation
fn Root(self) Node
```

### Enums

#### `Codec`

Tells how the values in a file are made small.

```foundation
enum Codec
```

Variants:

- `Plain`

  Not at all.
- `Deflate`

  With Deflate, which every program knows.
- `Snappy`

  With Snappy, which is fast.
- `Zstandard`

  With Zstandard, which is small and fast.

#### `Kind`

Tells what a value is.

```foundation
enum Kind
```

Variants:

- `Null`

  Nothing.
- `Bool`

  True or false.
- `Int`

  A whole number of 32 bits.
- `Long`

  A whole number of 64 bits.
- `Float`

  A real number of 32 bits.
- `Double`

  A real number of 64 bits.
- `Bytes`

  Some bytes.
- `Text`

  A text.
- `Fixed`

  Bytes whose count the schema tells.
- `Symbol`

  One of the words that the schema lists.
- `List`

  Values of the same kind, one after another.
- `Map`

  Values of the same kind under names.
- `Record`

  The fields that the schema lists.
- `Union`

  One of some kinds. Only schemas have it: a value is what it is.

### Functions

#### `Gap`

Tells why some of what one schema writes cannot be read with another one, or
nothing when all of it can. A program can check with it that a new schema
still suits old data.

```foundation
fn Gap(written Schema, wanted Schema) String
```

#### `Label`

Puts the number that a schema registry gave to the schema before a value, as
messages in Kafka have it.

```foundation
fn Label(number u32, value Octets) Octets
```

#### `NewDecoder`

Makes a decoder for what was written with a schema.

```foundation
fn NewDecoder(schema Schema) Decoder
```

#### `NewDecoderAs`

Makes a decoder that turns what was written with one schema into what another
one wants. Fields that are not wanted are left out, those that were not
written get the value that the wanted schema has for them, and numbers become
wider. Values that cannot be turned are errors when they come. `Gap` tells
before whether there may be any.

```foundation
fn NewDecoderAs(written Schema, wanted Schema) Decoder
```

#### `NewEncoder`

Makes an encoder for a schema.

```foundation
fn NewEncoder(schema Schema) Encoder
```

#### `NewFile`

Begins a file of values that a schema describes.

```foundation
fn NewFile(schema Schema, codec Codec) FileWriter
```

#### `Open`

Opens a file of values.

```foundation
fn Open($data Octets) Result<File, String>
```

#### `OpenAs`

Opens a file of values and reads them as another schema wants them, in the
way of `NewDecoderAs`.

```foundation
fn OpenAs($data Octets, wanted Schema) Result<File, String>
```

#### `Parse`

Reads a schema, which is JSON or the word of a plain kind, such as `long`.
The error tells what is wrong with it.

```foundation
fn Parse(source String) Result<Schema, String>
```

#### `Seal`

Puts the fingerprint of its schema before a value, as the standard wants it
for single values.

```foundation
fn Seal(schema Schema, value Octets) Octets
```

#### `Unlabel`

Reads what `Label` returns, and returns nothing when it is something else.

```foundation
fn Unlabel(data Octets) Option<Message>
```

#### `Unseal`

Reads what `Seal` returns, and returns nothing when it is something else.

```foundation
fn Unseal(data Octets) Option<Message>
```
