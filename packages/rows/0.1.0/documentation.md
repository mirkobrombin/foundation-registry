# Foundation API Reference

## Package `rows`

### Types

#### `Column`

Tells what stands in a column.

```foundation
struct Column
```

Fields:

- `Name String`

  Holds the name.
- `Type String`

  Holds the type as the database calls it, or an empty text.

##### Methods

###### `Copy`

Returns another one with the same contents.

```foundation
fn Copy(self) Column
```

#### `Table`

Rows with the same columns, such as the answer to a question. Rows and
columns count from zero. A method that takes the name of a column panics
when there is no such one, for that is a mistake in the program.

```foundation
struct Table
```

##### Methods

###### `Add`

Adds a whole row. Panics when it does not fit the columns.

```foundation
fn Add(&self, row Values) void
```

###### `Append`

Moves the rows of another table with as many columns to the end of this
one.

```foundation
fn Append(&self, $other Table) void
```

###### `At`

Returns the value at a row and the place of a column. Panics when there
is none.

```foundation
fn At(self, row usize, place usize) Value
```

###### `Bool`

Returns a yes or a no, or nothing when it is `Null` or another value.

```foundation
fn Bool(self, row usize, name String) Option<bool>
```

###### `Column`

Returns the column at a place. Panics when there is none.

```foundation
fn Column(self, place usize) Column
```

###### `Copy`

Returns another table with the same contents.

```foundation
fn Copy(self) Table
```

###### `Data`

Returns bytes, or nothing when it is `Null` or another value.

```foundation
fn Data(self, row usize, name String) Option<Octets>
```

###### `Empty`

Returns a table with the same columns and no rows.

```foundation
fn Empty(self) Table
```

###### `Integer`

Returns a whole number, or nothing when it is `Null` or another value.

```foundation
fn Integer(self, row usize, name String) Option<i64>
```

###### `Len`

Returns how many rows there are.

```foundation
fn Len(self) usize
```

###### `Place`

Returns the place of a column, the first one with this name.

```foundation
fn Place(self, name String) Option<usize>
```

###### `Push`

Adds the next value, from left to right and then to the next row.

```foundation
fn Push(&self, $value Value) void
```

###### `Real`

Returns a number, or nothing when it is `Null` or another value.

```foundation
fn Real(self, row usize, name String) Option<f64>
```

###### `Row`

Returns a whole row.

```foundation
fn Row(self, row usize) Values
```

###### `Text`

Returns a value as text, or nothing when it is `Null`.

```foundation
fn Text(self, row usize, name String) Option<String>
```

###### `Value`

Returns the value at a row and a column.

```foundation
fn Value(self, row usize, name String) Value
```

###### `Width`

Returns how many columns there are.

```foundation
fn Width(self) usize
```

#### `Values`

Values in a row, such as those that a statement asks for. Each method
returns a longer row, so that they can stand in a chain:
`Of().Text(name).Integer(age)`.

```foundation
struct Values
```

##### Methods

###### `At`

Returns the value at a place, or `Null` when there is none.

```foundation
fn At(self, index usize) Value
```

###### `Bool`

Returns the row with a yes or a no added.

```foundation
fn Bool(self, value bool) Values
```

###### `Copy`

Returns another one with the same contents.

```foundation
fn Copy(self) Values
```

###### `Data`

Returns the row with bytes added.

```foundation
fn Data(self, value Octets) Values
```

###### `Each`

Looks at each one in turn.

```foundation
fn Each(self, visit fn(usize, Value) void) void
```

###### `Integer`

Returns the row with a whole number added.

```foundation
fn Integer(self, value i64) Values
```

###### `Len`

Returns how many there are.

```foundation
fn Len(self) usize
```

###### `Null`

Returns the row with nothing added, which still takes a place.

```foundation
fn Null(self) Values
```

###### `Push`

Adds a value here, for rows that are made in a loop.

```foundation
fn Push(&self, $value Value) void
```

###### `Real`

Returns the row with a number added that may have a fraction.

```foundation
fn Real(self, value f64) Values
```

###### `Text`

Returns the row with a text added.

```foundation
fn Text(self, value String) Values
```

###### `Value`

Returns the row with a value added.

```foundation
fn Value(self, value Value) Values
```

### Enums

#### `Value`

Holds what stands in one field of a table.

```foundation
enum Value
```

Variants:

- `Null`

  Holds nothing, which is not the same as an empty text.
- `Bool(value bool)`

  Holds a yes or a no.
- `Integer(value i64)`

  Holds a whole number.
- `Real(value f64)`

  Holds a number with a binary fraction.
- `Text(value String)`

  Holds a text. Databases also give their other types so, such as times
  and exact decimal numbers.
- `Data(value Octets)`

  Holds bytes.

### Functions

#### `Named`

Makes a table without rows from the names of its columns.

```foundation
fn Named(names [String]) Table
```

#### `NewTable`

Makes a table without rows.

```foundation
fn NewTable($columns Vec<Column>) Table
```

#### `Of`

Starts a row without values.

```foundation
fn Of() Values
```
