# Foundation API Reference

## Package `msgpack`

### Types

#### `Document`

A MessagePack value that was read, with the bytes it was read from.

```foundation
struct Document
```

##### Methods

###### `AsBool`

Returns the boolean a value is.

```foundation
fn AsBool(self, node Node) Option<bool>
```

###### `AsBytes`

Returns the bytes a value holds.

```foundation
fn AsBytes(self, node Node) Option<Octets>
```

###### `AsExtension`

Returns the type and the bytes of an extension.

```foundation
fn AsExtension(self, node Node) Option<Extension>
```

###### `AsFloat`

Returns the real number a value is.

```foundation
fn AsFloat(self, node Node) Option<f64>
```

###### `AsInteger`

Returns the whole number a value is, or nothing when it is another kind
or outside 64 bits with a sign.

```foundation
fn AsInteger(self, node Node) Option<i64>
```

###### `AsText`

Returns the text a value holds.

```foundation
fn AsText(self, node Node) Option<String>
```

###### `AsTime`

Returns the moment a value is, which is an extension with the type -1.

```foundation
fn AsTime(self, node Node) Option<Stamp>
```

###### `AsUnsigned`

Returns the whole number a value is, or nothing when it is another kind
or below zero.

```foundation
fn AsUnsigned(self, node Node) Option<u64>
```

###### `Copy`

Writes a value into a writer, as short as it can be.

```foundation
fn Copy(self, node Node, &into Writer) void
```

###### `Each`

Visits the values of a list.

```foundation
fn Each(self, list Node, visit fn(Node) void) void
```

###### `EachField`

Visits the keys and values of a map in the order they are written.

```foundation
fn EachField(self, map Node, visit fn(Node, Node) void) void
```

###### `Field`

Finds the value of a map under a text.

```foundation
fn Field(self, map Node, key String) Option<Node>
```

###### `FieldAt`

Finds the value of a map under a whole number.

```foundation
fn FieldAt(self, map Node, key i64) Option<Node>
```

###### `Item`

Finds a value of a list by its place, counted from zero.

```foundation
fn Item(self, list Node, place usize) Option<Node>
```

###### `Kind`

Tells what a value is.

```foundation
fn Kind(self, node Node) Kind
```

###### `Len`

Counts the values of a list or a map.

```foundation
fn Len(self, node Node) usize
```

###### `Raw`

Returns the bytes a value is written with.

```foundation
fn Raw(self, node Node) Octets
```

###### `Root`

Returns the outermost value.

```foundation
fn Root(self) Node
```

###### `Size`

Counts the bytes of the value.

```foundation
fn Size(self) usize
```

#### `Extension`

Bytes with a number that tells what they mean. Programs are free to use the
types from 0 to 127.

```foundation
struct Extension
```

Fields:

- `Type i64`

  Holds the number, from -128 to 127.
- `Data Octets`

  Holds the bytes.

#### `Node`

Names a value of a document.

```foundation
struct Node
```

#### `Writer`

Writes MessagePack value by value. Every value goes into the list or map
that was started last, and in a map keys and values take turns. Everything
is as short as it can be. A mistake in the order of the calls is told by
`Finish`.

```foundation
struct Writer
```

##### Methods

###### `Bool`

Puts a boolean.

```foundation
fn Bool(&self, value bool) void
```

###### `Bytes`

Puts bytes.

```foundation
fn Bytes(&self, value Octets) void
```

###### `End`

Ends the list or map that was started last.

```foundation
fn End(&self) void
```

###### `Extension`

Puts bytes with a number from -128 to 127 that tells what they mean.
Those below zero belong to MessagePack itself.

```foundation
fn Extension(&self, type i64, data Octets) void
```

###### `Finish`

Returns the bytes. The error tells which call had no place.

```foundation
fn Finish(&self) Result<Octets, String>
```

###### `Float`

Puts a real number, in 32 bits when they keep its value.

```foundation
fn Float(&self, value f64) void
```

###### `Integer`

Puts a whole number.

```foundation
fn Integer(&self, value i64) void
```

###### `Null`

Puts a null.

```foundation
fn Null(&self) void
```

###### `Raw`

Puts a value that is MessagePack already, as it is.

```foundation
fn Raw(&self, value Octets) void
```

###### `StartList`

Starts a list. What follows goes into it up to its `End`.

```foundation
fn StartList(&self) void
```

###### `StartMap`

Starts a map. Its keys can be any values.

```foundation
fn StartMap(&self) void
```

###### `Text`

Puts a text.

```foundation
fn Text(&self, value String) void
```

###### `Time`

Puts a moment, as an extension with the type -1.

```foundation
fn Time(&self, value Stamp) void
```

###### `Unsigned`

Puts a whole number that is not below zero.

```foundation
fn Unsigned(&self, value u64) void
```

### Enums

#### `Kind`

Tells what a value is.

```foundation
enum Kind
```

Variants:

- `Integer`

  A whole number.
- `Bytes`

  Bytes.
- `Text`

  A text.
- `List`

  A list of values.
- `Map`

  A map of keys to values.
- `Extension`

  Bytes with a number that tells what they mean.
- `Float`

  A real number.
- `Bool`

  True or false.
- `Null`

  Nothing.

### Functions

#### `NewWriter`

Makes a writer for one value.

```foundation
fn NewWriter() Writer
```

#### `Parse`

Reads bytes that hold one value. An error tells at which byte it is. A key
that is there twice in a map is an error too.

```foundation
fn Parse(data Octets) Result<Document, String>
```

#### `ParseFirst`

Reads the value that some bytes start with. `Size` tells where the rest
starts.

```foundation
fn ParseFirst(data Octets) Result<Document, String>
```
