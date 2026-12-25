# Foundation API Reference

## Package `csv`

### Types

#### `Header`

Finds the fields of a record by the names in the first one.

```foundation
struct Header
```

##### Methods

###### `Field`

Returns the field of a record under a name, or nothing when the name
is unknown or the record is too short.

```foundation
fn Field(self, record Vec<String>, name String) Option<String>
```

###### `Len`

Counts the names.

```foundation
fn Len(self) usize
```

#### `Options`

Chooses how documents are written.

```foundation
struct Options
```

Fields:

- `Separator u64 = 44`

  Holds the byte between fields, an ASCII one.
- `Comment u64 = 0`

  Holds the byte that starts a line to skip, zero for none.
- `TrimLeading bool = false`

  Drops blanks before a field.
- `AnyCount bool = false`

  Lets records have any number of fields.

#### `Problem`

Tells what is wrong with a document and where.

```foundation
struct Problem
```

Fields:

- `Kind Kind`

  Holds what is wrong.
- `Line u64`

  Holds the line, counted from one. A record with the wrong number of
  fields is placed at its first line.
- `Column u64`

  Holds the byte within the line, counted from one.

##### Methods

###### `Text`

Returns the problem as a sentence for people.

```foundation
fn Text(self) String
```

#### `Reader`

Reads records from a document that arrives in parts.

Lines end with a line feed, with or without a carriage return before it.
Empty lines are skipped. Inside a quoted field a line end reads as one line
feed.

```foundation
struct Reader
```

##### Methods

###### `End`

Tells the reader that the document is over.

```foundation
fn End(&self) void
```

###### `Feed`

Gives the reader the next part of the document.

```foundation
fn Feed(&self, part String) void
```

###### `Next`

Returns the next record that is complete, nothing when the reader
needs more of the document, or what is wrong with it.

```foundation
fn Next(&self) Result<Option<Vec<String>>, Problem>
```

### Enums

#### `Kind`

Names what is wrong with a document.

```foundation
enum Kind
```

Variants:

- `BareQuote`

  A quote stands inside a field that is not quoted.
- `OpenQuote`

  A quoted field goes on after its closing quote, or never closes.
- `FieldCount`

  A record has another number of fields than the first one.

### Functions

#### `Line`

Writes one record, line end included. Fields are quoted only where they
have to be. A record of a single empty field is written as two quotes,
because an empty line holds no record.

```foundation
fn Line(record Vec<String>, options Options) String
```

#### `NewHeader`

Reads the names from a record. When a name repeats, the last field with it
is the one found.

```foundation
fn NewHeader(record Vec<String>) Header
```

#### `NewReader`

Starts reading a document written with commas.

```foundation
fn NewReader() Reader
```

#### `NewReaderWith`

Starts reading a document written as the options say.

```foundation
fn NewReaderWith(options Options) Reader
```

#### `Parse`

Reads every record of a document written as the options say.

```foundation
fn Parse(value String, options Options) Result<Vec<Vec<String>>, Problem>
```
