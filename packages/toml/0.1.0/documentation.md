# Foundation API Reference

## Package `toml`

### Types

#### `Document`

A TOML document. It keeps the text it was read from, so that a change
leaves everything else as it was written, comments and blank lines too.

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

Returns the float a value is.

```foundation
fn AsFloat(self, node Node) Option<f64>
```

###### `AsInteger`

Returns the integer a value is.

```foundation
fn AsInteger(self, node Node) Option<i64>
```

###### `AsLocal`

Returns the date and time without offset a value is. A date alone has
the time zero, and a time alone the first of January 1970: `Kind`
tells them apart.

```foundation
fn AsLocal(self, node Node) Option<Local>
```

###### `AsStamp`

Returns the date and time with offset a value is.

```foundation
fn AsStamp(self, node Node) Option<Stamp>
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

Visits the values of a table or an array in the order they are written.

```foundation
fn Each(self, node Node, visit fn(Node) void) void
```

###### `Field`

Finds the value of a table under a key, taken as it is.

```foundation
fn Field(self, table Node, key String) Option<Node>
```

###### `Find`

Finds a value by its path: keys joined by dots, quoted where TOML wants
them quoted. A number picks a value of an array, counted from zero.

```foundation
fn Find(self, path String) Option<Node>
```

###### `Float`

Returns the float at a path, or nothing when there is none.

```foundation
fn Float(self, path String) Option<f64>
```

###### `Integer`

Returns the integer at a path, or nothing when there is none.

```foundation
fn Integer(self, path String) Option<i64>
```

###### `Item`

Finds a value of an array by its place, counted from zero.

```foundation
fn Item(self, array Node, place usize) Option<Node>
```

###### `Key`

Returns the key of a value in its table, empty in an array.

```foundation
fn Key(self, node Node) String
```

###### `Kind`

Tells what a value is.

```foundation
fn Kind(self, node Node) Kind
```

###### `Len`

Counts the values of a table or an array.

```foundation
fn Len(self, node Node) usize
```

###### `Remove`

Removes the value at a path with its line, or a table with all it
holds. Tells whether there was one.

```foundation
fn Remove(&self, path String) Result<bool, String>
```

###### `Root`

Returns the table of the whole document.

```foundation
fn Root(self) Node
```

###### `Set`

Gives the value at a path another text, written as TOML writes it:
`8080`, `[1, 2]` or `{ port = 1 }`. A value that is not there yet joins
its table, and a table that is not there yet joins the document. When
the result would not be TOML, the document stays as it was.

```foundation
fn Set(&self, path String, written String) Result<void, String>
```

###### `SetBool`

Gives the value at a path a boolean.

```foundation
fn SetBool(&self, path String, value bool) Result<void, String>
```

###### `SetInteger`

Gives the value at a path an integer.

```foundation
fn SetInteger(&self, path String, value i64) Result<void, String>
```

###### `SetString`

Gives the value at a path a string.

```foundation
fn SetString(&self, path String, value String) Result<void, String>
```

###### `String`

Returns the string at a path, or nothing when there is none.

```foundation
fn String(self, path String) Option<String>
```

###### `Text`

Returns the document as text.

```foundation
fn Text(self) String
```

#### `Local`

A date and time that no zone is known for.

```foundation
struct Local
```

Fields:

- `Date Date`

  Holds the date.
- `Clock Clock`

  Holds the time of day.

#### `Node`

Names a value of a document. It is good until the document changes.

```foundation
struct Node
```

### Enums

#### `Kind`

Tells what a value is.

```foundation
enum Kind
```

Variants:

- `Table`

  A table, inline or not.
- `Array`

  An array, of tables or of any values.
- `String`

  A string.
- `Integer`

  A whole number of 64 bits with a sign.
- `Float`

  A real number.
- `Bool`

  True or false.
- `Stamp`

  A date and time with its distance from UTC.
- `DateTime`

  A date and time without one.
- `Date`

  A date alone.
- `Time`

  A time of day alone.

### Functions

#### `New`

Makes an empty document.

```foundation
fn New() Document
```

#### `Parse`

Reads a TOML 1.1 document, which every 1.0 document is too. The error
tells the line and column.

```foundation
fn Parse(source String) Result<Document, String>
```

#### `Quote`

Returns a text as a TOML string in quotes.

```foundation
fn Quote(value String) String
```
