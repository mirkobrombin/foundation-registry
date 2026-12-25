# Foundation API Reference

## Package `cbor`

### Types

#### `Document`

A CBOR value that was read, with the bytes it was read from.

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

###### `AsSimple`

Returns the number of a simple value without a meaning here.

```foundation
fn AsSimple(self, node Node) Option<u64>
```

###### `AsText`

Returns the text a value holds.

```foundation
fn AsText(self, node Node) Option<String>
```

###### `AsUnsigned`

Returns the whole number a value is, or nothing when it is another kind
or below zero.

```foundation
fn AsUnsigned(self, node Node) Option<u64>
```

###### `Canonical`

Returns the value in the deterministic form of RFC 8949, for signatures
and comparisons.

```foundation
fn Canonical(self) Octets
```

###### `Content`

Returns the value that a tag stands before.

```foundation
fn Content(self, node Node) Option<Node>
```

###### `Copy`

Writes a value into a writer.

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

Finds the value of a map under a whole number, as security keys use
them.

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

###### `Tag`

Returns the number of a tag.

```foundation
fn Tag(self, node Node) Option<u64>
```

#### `Node`

Names a value of a document.

```foundation
struct Node
```

#### `Writer`

Writes CBOR value by value. Every value goes into the list or map that was
started last, and in a map keys and values take turns. The bytes are always
in the deterministic form of RFC 8949: numbers as short as they can be and
maps in the order of their keys. A mistake in the order of the calls is
told by `Finish`.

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

###### `Finish`

Returns the bytes. The error tells which call had no place.

```foundation
fn Finish(&self) Result<Octets, String>
```

###### `Float`

Puts a real number, in the shortest of the three forms that keeps its
value.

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

Puts a value that is CBOR already, as it is.

```foundation
fn Raw(&self, value Octets) void
```

###### `Simple`

Puts one of the simple values that have no meaning here. Those from 20
to 31 are not among them.

```foundation
fn Simple(&self, value u64) void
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

###### `Tag`

Puts a tag before the next value, which it gives a meaning.

```foundation
fn Tag(&self, number u64) void
```

###### `Text`

Puts a text.

```foundation
fn Text(&self, value String) void
```

###### `Undefined`

Puts the value that stands for one that is not defined.

```foundation
fn Undefined(&self) void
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
- `Tag`

  A value with a tag that gives it a meaning.
- `Float`

  A real number.
- `Bool`

  True or false.
- `Null`

  Nothing.
- `Undefined`

  A value that is not defined.
- `Simple`

  A simple value without a meaning here.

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
