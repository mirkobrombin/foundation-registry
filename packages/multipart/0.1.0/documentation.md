# Foundation API Reference

## Package `multipart`

### Types

#### `Entry`

A part with its whole content.

```foundation
struct Entry
```

Fields:

- `Part Part`

  Holds what the head of the part tells.
- `Data Octets`

  Holds the content.

##### Methods

###### `Copy`

Returns the same part again.

```foundation
fn Copy(self) Entry
```

#### `Form`

A form that was read as a whole.

```foundation
struct Form
```

Fields:

- `Entries Vec<Entry>`

  Holds the parts in the order in which they came.

##### Methods

###### `File`

Returns the first file of a name.

```foundation
fn File(self, name String) Option<Entry>
```

###### `Files`

Returns all files of a name.

```foundation
fn Files(self, name String) Vec<Entry>
```

###### `Value`

Returns the text of the first field of a name that is no file.

```foundation
fn Value(self, name String) Option<String>
```

###### `Values`

Returns the texts of all fields of a name that are no files.

```foundation
fn Values(self, name String) Vec<String>
```

#### `Part`

What the head of a part tells.

```foundation
struct Part
```

Fields:

- `Name String`

  Holds the name of the field.
- `FileName String`

  Holds the name of the file as the sender wrote it. Never use it as a
  path, and see `SafeName`.
- `IsFile bool`

  Tells whether the part is a file.
- `Type String`

  Holds the type of the content, such as `image/png`.

##### Methods

###### `Copy`

Returns the same head again.

```foundation
fn Copy(self) Part
```

###### `Header`

Returns a line of the head by its name.

```foundation
fn Header(self, name String) Option<String>
```

###### `SafeName`

Returns the name of the file without folders and control characters.
Returns nothing when that leaves no name.

```foundation
fn SafeName(self) Option<String>
```

#### `Reader`

Reads a form that comes in pieces, without holding more of it than needed.

```foundation
struct Reader
```

Fields:

- `MostParts u64`

  Holds how many parts a form may have. It is 1000 at first.
- `MostHead usize`

  Holds how many bytes the head of a part may have. It is 16384 at first.

##### Methods

###### `IsEnded`

Tells whether the whole form was read. A form that stops before is cut
short.

```foundation
fn IsEnded(self) bool
```

###### `Next`

Returns what comes next. After a mistake the form must be given up.

```foundation
fn Next(&self) Result<Event, String>
```

###### `Write`

Gives the reader the next piece of the form.

```foundation
fn Write(&self, data Octets) void
```

#### `Writer`

Writes a form. What the functions return follows one another in the body of
the request.

```foundation
struct Writer
```

##### Methods

###### `EndFile`

Writes what stands after the content of a file.

```foundation
fn EndFile(self) Octets
```

###### `Field`

Writes a field with a text.

```foundation
fn Field(self, name String, value String) Octets
```

###### `File`

Writes a small file. An empty type stands for any bytes.

```foundation
fn File(self, name String, fileName String, kind String, data Octets) Octets
```

###### `Finish`

Ends the form.

```foundation
fn Finish(self) Octets
```

###### `StartFile`

Writes what stands before the content of a file. The content follows, and
then `EndFile`.

```foundation
fn StartFile(self, name String, fileName String, kind String) Octets
```

###### `Type`

Returns the type of the content, for the head of the request.

```foundation
fn Type(self) String
```

### Enums

#### `Event`

What comes next in a form.

```foundation
enum Event
```

Variants:

- `More`

  Tells that more of the form must be written first.
- `Part(Part)`

  Starts a part. Its content follows.
- `Data(Octets)`

  Holds the next bytes of the content of the part.
- `End`

  Ends the form.

### Functions

#### `NewReader`

Starts to read a form. It takes the type of the content, as the head of the
request has it.

```foundation
fn NewReader(kind String) Result<Reader, String>
```

#### `NewWriter`

Starts a form. The letters between the parts are random, so that no content
can hold them.

```foundation
fn NewWriter() Writer
```

#### `Parse`

Reads a whole form. For large files use `NewReader`, which does not hold them
in memory.

```foundation
fn Parse(kind String, body Octets) Result<Form, String>
```
