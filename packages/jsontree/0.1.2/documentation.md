# Foundation API Reference

## Package `jsontree`

### Types

#### `Document`

A JSON document.

```foundation
struct Document
```

##### Methods

###### `AsBool`

Returns the boolean a value is.

```foundation
fn AsBool(self, node Node) Option<bool>
```

###### `AsFloat`

Returns the number a value is, whole ones too, or nothing when it is too
large for 64 bits.

```foundation
fn AsFloat(self, node Node) Option<f64>
```

###### `AsInteger`

Returns the integer a value is, or nothing when it does not fit in 64
bits. `Raw` returns larger ones.

```foundation
fn AsInteger(self, node Node) Option<i64>
```

###### `AsString`

Returns the string a value is, or nothing when it is another kind.

```foundation
fn AsString(self, node Node) Option<String>
```

###### `Bool`

Returns the boolean at a path, or nothing when there is none.

```foundation
fn Bool(self, path String) Option<bool>
```

###### `Each`

Visits the values of a list.

```foundation
fn Each(self, list Node, visit fn(Node) void) void
```

###### `EachField`

Visits the keys and values of a map in the order they are written.

```foundation
fn EachField(self, map Node, visit fn(String, Node) void) void
```

###### `Field`

Finds the value of a map under a key. When the key is there more than
once, the last value counts.

```foundation
fn Field(self, map Node, key String) Option<Node>
```

###### `Find`

Finds a value by its path: keys and places in lists joined by dots,
such as `servers.0.port`. For a key with a dot in it use `Pointer`.

```foundation
fn Find(self, path String) Option<Node>
```

###### `Float`

Returns the number at a path, or nothing when there is none.

```foundation
fn Float(self, path String) Option<f64>
```

###### `Integer`

Returns the integer at a path, or nothing when there is none.

```foundation
fn Integer(self, path String) Option<i64>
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

###### `Pointer`

Finds a value by a JSON pointer, such as `/servers/0/port`, after RFC
6901. The empty text is the whole document.

```foundation
fn Pointer(self, pointer String) Option<Node>
```

###### `Pretty`

Writes the document with a line for each value, for people to read.

```foundation
fn Pretty(self) String
```

###### `Raw`

Returns a value as it is written in the source, with its quotes.

```foundation
fn Raw(self, node Node) String
```

###### `Root`

Returns the value of the whole document.

```foundation
fn Root(self) Node
```

###### `Same`

Tells whether a value is the same as one of another document, or of this
one. The order of keys and the way numbers are written do not count, so
`1.0` is `1`.

```foundation
fn Same(self, node Node, other Document, value Node) bool
```

###### `String`

Returns the string at a path, or nothing when there is none.

```foundation
fn String(self, path String) Option<String>
```

###### `Text`

Writes the document without blanks.

```foundation
fn Text(self) String
```

###### `TextOf`

Writes a value without blanks.

```foundation
fn TextOf(self, node Node) String
```

#### `Node`

Names a value of a document.

```foundation
struct Node
```

##### Methods

###### `Number`

Returns a number that no other value of the document has, to remember
values by.

```foundation
fn Number(self) usize
```

#### `Writer`

Writes JSON value by value. Every value goes into the list or map that was
started last. A mistake in the order is told by `Finish`.

```foundation
struct Writer
```

##### Methods

###### `Bool`

Puts a boolean.

```foundation
fn Bool(&self, value bool) void
```

###### `End`

Ends the list or map that was started last.

```foundation
fn End(&self) void
```

###### `Finish`

Returns the text and leaves the writer empty. The error tells which call
had no place.

```foundation
fn Finish(&self) Result<String, String>
```

###### `Float`

Puts a real number, in the shortest form that reads back the same. JSON
has no infinite numbers, so those are a mistake.

```foundation
fn Float(&self, value f64) void
```

###### `Integer`

Puts an integer.

```foundation
fn Integer(&self, value i64) void
```

###### `Key`

Puts a key into a map. Its value comes next.

```foundation
fn Key(&self, name String) void
```

###### `Null`

Puts a null.

```foundation
fn Null(&self) void
```

###### `StartList`

Starts a list. What follows goes into it up to its `End`.

```foundation
fn StartList(&self) void
```

###### `StartMap`

Starts a map. What follows goes into it up to its `End`.

```foundation
fn StartMap(&self) void
```

###### `String`

Puts a string.

```foundation
fn String(&self, value String) void
```

###### `Value`

Puts a value of a document with all that it holds. Numbers stay as they
are written there.

```foundation
fn Value(&self, from Document, node Node) void
```

### Enums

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
- `Integer`

  A number without a point and without a power of ten.
- `Float`

  Any other number.
- `String`

  A string.
- `List`

  A list of values.
- `Map`

  A map of strings to values.

### Functions

#### `NewPrettyWriter`

Makes a writer for one document with a line for each value.

```foundation
fn NewPrettyWriter() Writer
```

#### `NewWriter`

Makes a writer for one document without blanks.

```foundation
fn NewWriter() Writer
```

#### `Parse`

Reads a document. The error tells the line and the column. Numbers of any
size are kept as they are written.

```foundation
fn Parse(source String) Result<Document, String>
```
