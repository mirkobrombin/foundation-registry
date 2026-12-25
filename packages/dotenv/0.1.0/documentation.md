# Foundation API Reference

## Package `dotenv`

### Types

#### `Values`

The settings of a file, in the order they are written.

```foundation
struct Values
```

##### Methods

###### `Each`

Visits every name with its value.

```foundation
fn Each(self, visit fn(String, String) void) void
```

###### `Get`

Returns the value of a name, or nothing when it is not set.

```foundation
fn Get(self, name String) Option<String>
```

###### `Len`

Counts the settings.

```foundation
fn Len(self) usize
```

###### `Or`

Returns the value of a name, or another one when it is not set.

```foundation
fn Or(self, name String, other String) String
```

###### `Set`

Sets a value, in place of an old one or after all others.

```foundation
fn Set(&self, name String, value String) void
```

###### `Text`

Returns the settings as a file that reads back the same.

```foundation
fn Text(self) String
```

### Functions

#### `Load`

Reads the settings of a file of at most a megabyte.

```foundation
fn Load(path String) Result<Values, String>
```

#### `New`

Makes settings without any value.

```foundation
fn New() Values
```

#### `Parse`

Reads the settings of a text. The error tells the line.

```foundation
fn Parse(source String) Result<Values, String>
```

#### `ParseWith`

Reads the settings of a text, and asks a function for the names that values
refer to and that the text does not set before, such as those of the
environment.

```foundation
fn ParseWith(source String, outside fn(String) Option<String>) Result<Values, String>
```

#### `Quote`

Returns a value as a file must hold it. Plain ones stay as they are.

```foundation
fn Quote(value String) String
```
