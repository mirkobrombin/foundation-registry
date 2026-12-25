# Foundation API Reference

## Package `yaml`

### Types

#### `Document`

A YAML document. A value with an anchor is there once, however many aliases
lead to it, so a small text cannot fill the memory.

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

Returns the number a value is, whole ones too.

```foundation
fn AsFloat(self, node Node) Option<f64>
```

###### `AsInteger`

Returns the integer a value is.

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

Visits the keys and values of a map in the order they are written. A
key can be any value.

```foundation
fn EachField(self, map Node, visit fn(Node, Node) void) void
```

###### `Field`

Finds the value of a map under a key, as `Written` returns it.

```foundation
fn Field(self, map Node, key String) Option<Node>
```

###### `Find`

Finds a value by its path: keys and places in lists joined by dots,
such as `servers.0.port`. For a key with a dot in it use `Field`.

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

###### `Root`

Returns the value of the whole document.

```foundation
fn Root(self) Node
```

###### `String`

Returns the string at a path, or nothing when there is none.

```foundation
fn String(self, path String) Option<String>
```

###### `Tag`

Returns the tag a value is written with, in full, or an empty text.

```foundation
fn Tag(self, node Node) String
```

###### `Text`

Writes the document as YAML, one value on a line. Comments are not kept.
What aliases lead to is written once, with aliases for the others.

```foundation
fn Text(self) String
```

###### `Written`

Returns the text of any scalar as it is written, without its quotes.
This keeps a version such as `1.10` whole.

```foundation
fn Written(self, node Node) String
```

#### `Node`

Names a value of a document.

```foundation
struct Node
```

#### `Writer`

Writes YAML value by value. Every value goes into the list or map that was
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

Puts a real number, in the shortest form that reads back the same.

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

Puts a string, in quotes only where it needs them. One of several lines
is written line by line.

```foundation
fn String(&self, value String) void
```

### Enums

#### `Kind`

Tells what a value is.

```foundation
enum Kind
```

Variants:

- `Null`

  Nothing: `null`, `~` or an empty value.
- `Bool`

  True or false.
- `Integer`

  A whole number of 64 bits with a sign.
- `Float`

  A real number.
- `String`

  A string.
- `List`

  A list of values.
- `Map`

  A map of keys to values.

### Functions

#### `NewWriter`

Makes a writer for one document.

```foundation
fn NewWriter() Writer
```

#### `Parse`

Reads a text with one document. An empty text gives a null.

```foundation
fn Parse(source String) Result<Document, String>
```

#### `ParseAll`

Reads every document of a text. The error tells the line and column.

```foundation
fn ParseAll(source String) Result<Vec<Document>, String>
```
