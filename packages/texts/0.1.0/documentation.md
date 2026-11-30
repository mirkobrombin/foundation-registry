# Foundation API Reference

## Package `texts`

### Types

#### `Halves`

What `Cut` found around a separator.

```foundation
struct Halves
```

Fields:

- `Before String`

  Holds the text before the separator, or all of it when the
  separator is absent.
- `After String`

  Holds the text after the separator.
- `Found bool`

  Tells that the separator was there.

#### `List`

An ordered list of texts.

The texts lie one after the other in a single text, a NUL byte before
each, beside a table of where each one ends. Any of them is reached
without walking the ones before it, and a name is looked for with one
search of the text.

```foundation
struct List
```

##### Methods

###### `Append`

Adds a name at the end.

```foundation
fn Append(&self, $value String) void
```

###### `At`

Returns a copy of the name at index, or nothing past the end.

```foundation
fn At(self, index i32) String
```

###### `Contains`

Reports whether the list holds value.

```foundation
fn Contains(self, value String) bool
```

###### `Find`

Returns the position of value, or -1 when it is absent.

```foundation
fn Find(self, value String) i32
```

###### `FindFrom`

Returns the first position at or after `from` that holds value, or
-1 when none does.

```foundation
fn FindFrom(self, value String, from i32) i32
```

###### `Len`

Counts the names.

```foundation
fn Len(self) i32
```

###### `Sorted`

Returns the names in byte order.

```foundation
fn Sorted(self) List
```

###### `Without`

Returns the list without every occurrence of value.

```foundation
fn Without(self, value String) List
```

###### `WithoutAt`

Returns the list without the name at a position.

```foundation
fn WithoutAt(self, position i32) List
```

### Functions

#### `Blank`

Reports whether a byte is ASCII white space.

```foundation
fn Blank(code u64) bool
```

#### `ByteAt`

Returns the byte at an index of a text, or zero past its end.

```foundation
fn ByteAt(value String, index u64) u64
```

#### `Cut`

Cuts a text at the first occurrence of a separator.

```foundation
fn Cut(value String, separator String) Halves
```

#### `Fields`

Returns the words of a text, split at any run of white space.

```foundation
fn Fields(value String) List
```

#### `Join`

Joins the texts of a list with a separator between them.

```foundation
fn Join(list List, separator String) String
```

#### `Lines`

Returns the lines of a text, without their line feeds. A text that
ends with a line feed has no empty last line.

```foundation
fn Lines(value String) List
```

#### `Lower`

Lowers the ASCII letters of a text.

```foundation
fn Lower(value String) String
```

#### `NewList`

Creates an empty list.

```foundation
fn NewList() List
```

#### `PadLeft`

Adds spaces before a text until it is at least a width in bytes.

```foundation
fn PadLeft(value String, width u64) String
```

#### `PadRight`

Adds spaces after a text until it is at least a width in bytes.

```foundation
fn PadRight(value String, width u64) String
```

#### `Replace`

Replaces every occurrence of one text inside another.

```foundation
fn Replace(value String, old String, fresh String) String
```

#### `Slice`

Returns the part of a text between two byte offsets, or nothing when
they do not name a part of it.

```foundation
fn Slice(value String, start u64, end u64) String
```

#### `Split`

Splits a text at every occurrence of one byte, keeping the empty
parts.

```foundation
fn Split(value String, separator u64) List
```

#### `Trim`

Drops ASCII white space from both ends of a text.

```foundation
fn Trim(value String) String
```
