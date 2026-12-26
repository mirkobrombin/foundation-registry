# Foundation API Reference

## Package `vec`

### Types

#### `Floats`

Numbers with a fraction in order, one after the other in a single block
of memory.

```foundation
struct Floats
```

##### Methods

###### `At`

Returns the number at a position. A position past the end panics, as
an array index does.

```foundation
fn At(self, index usize) f64
```

###### `Copy`

Returns a copy of the numbers.

```foundation
fn Copy(self) Floats
```

###### `IsEmpty`

Reports whether there are no numbers.

```foundation
fn IsEmpty(self) bool
```

###### `Len`

Counts the numbers.

```foundation
fn Len(self) usize
```

###### `Pop`

Takes the last number out.

```foundation
fn Pop(&self) Option<f64>
```

###### `Push`

Adds a number at the end.

```foundation
fn Push(&self, value f64) void
```

###### `Resize`

Makes the length `count`, dropping numbers from the end or adding
`fill` there.

```foundation
fn Resize(&self, count usize, fill f64) void
```

###### `Set`

Writes the number at a position. A position past the end panics.

```foundation
fn Set(&self, index usize, value f64) void
```

#### `Map`

Values found by a text, kept in the order their keys were first set.

```foundation
struct Map<V>
```

##### Methods

###### `At`

Returns the value of a key as `copy` copies it.

```foundation
fn At<V>(self, key String, copy fn(V) V) Option<V>
```

###### `Clear`

Drops every key.

```foundation
fn Clear<V>(&self) void
```

###### `Each`

Shows every key with its value, in order.

```foundation
fn Each<V>(self, visit fn(String, V) void) void
```

###### `Edit`

Lets a function change the value of a key, and tells whether there
is one.

```foundation
fn Edit<V>(&self, key String, change fn(&V) void) bool
```

###### `Has`

Reports whether a key has a value.

```foundation
fn Has<V>(self, key String) bool
```

###### `IsEmpty`

Reports whether there are no keys.

```foundation
fn IsEmpty<V>(self) bool
```

###### `Len`

Counts the keys.

```foundation
fn Len<V>(self) usize
```

###### `Remove`

Takes a key and its value out.

```foundation
fn Remove<V>(&self, key String) Option<V>
```

###### `Set`

Gives a key a value and returns the one it had.

```foundation
fn Set<V>(&self, $key String, $value V) Option<V>
```

###### `Visit`

Shows the value of a key, and tells whether there is one.

```foundation
fn Visit<V>(self, key String, visit fn(V) void) bool
```

#### `Rows`

Numbers in rows of the same width, one after another in memory. This is a
cheap way to keep what changes all the time, such as the links of a tree.

```foundation
struct Rows
```

##### Methods

###### `Add`

Adds a row of zeros and returns its position.

```foundation
fn Add(&self) usize
```

###### `At`

Returns the number in a column of a row. A place past the end panics.

```foundation
fn At(self, row usize, column usize) u64
```

###### `Copy`

Returns the same rows in memory of their own.

```foundation
fn Copy(self) Rows
```

###### `IsEmpty`

Reports whether there are no rows.

```foundation
fn IsEmpty(self) bool
```

###### `Len`

Counts the rows.

```foundation
fn Len(self) usize
```

###### `Set`

Changes the number in a column of a row. A place past the end panics.

```foundation
fn Set(&self, row usize, column usize, value u64) void
```

###### `Truncate`

Keeps only the first rows.

```foundation
fn Truncate(&self, count usize) void
```

#### `Text`

A text that grows at its end. Adding to it does not copy what is there, as
adding to a `String` does, so it suits long texts made of many parts.

```foundation
struct Text
```

##### Methods

###### `Add`

Adds a part at the end.

```foundation
fn Add(&self, part String) void
```

###### `Len`

Counts the bytes.

```foundation
fn Len(self) u64
```

###### `Take`

Returns the text and starts over with an empty one.

```foundation
fn Take(&self) String
```

#### `Vec`

Values in order, each reached by its position.

They lie in blocks of sixteen under a tree, so growing never moves a
value and a position is found in as many steps as the length has groups
of four bits.

```foundation
struct Vec<T>
```

##### Methods

###### `At`

Returns the value at a position as `copy` copies it.

```foundation
fn At<T>(self, index usize, copy fn(T) T) Option<T>
```

###### `Clear`

Drops every value.

```foundation
fn Clear<T>(&self) void
```

###### `Each`

Shows every value in order, with its position.

```foundation
fn Each<T>(self, visit fn(usize, T) void) void
```

###### `Edit`

Lets a function change the value at a position, and tells whether
there is one.

```foundation
fn Edit<T>(&self, index usize, change fn(&T) void) bool
```

###### `Insert`

Puts a value before the one at a position, or at the end when the
position is past it. The values from there on move one place.

```foundation
fn Insert<T>(&self, index usize, $value T) void
```

###### `IsEmpty`

Reports whether there are no values.

```foundation
fn IsEmpty<T>(self) bool
```

###### `Len`

Counts the values.

```foundation
fn Len<T>(self) usize
```

###### `Pop`

Takes the last value out.

```foundation
fn Pop<T>(&self) Option<T>
```

###### `Push`

Adds a value at the end.

```foundation
fn Push<T>(&self, $value T) void
```

###### `Put`

Puts a value in place of the one at a position and returns that one.
Nothing is stored at a position past the end.

```foundation
fn Put<T>(&self, index usize, $value T) Option<T>
```

###### `Remove`

Takes the value at a position out. The values after it move one
place back.

```foundation
fn Remove<T>(&self, index usize) Option<T>
```

###### `Sort`

Puts the values in the order a comparison gives: negative when the
first value comes before the second. Equal values keep their order.

```foundation
fn Sort<T>(&self, order fn(T, T) i32) void
```

###### `Swap`

Exchanges the values at two positions.

```foundation
fn Swap<T>(&self, left usize, right usize) void
```

###### `Truncate`

Drops the values from a position on.

```foundation
fn Truncate<T>(&self, count usize) void
```

###### `Visit`

Shows the value at a position, and tells whether there is one.

```foundation
fn Visit<T>(self, index usize, visit fn(T) void) bool
```

#### `Words`

Numbers in order, one after the other in a single block of memory.

```foundation
struct Words
```

##### Methods

###### `At`

Returns the number at a position. A position past the end panics, as
an array index does.

```foundation
fn At(self, index usize) u64
```

###### `Copy`

Returns a copy of the numbers.

```foundation
fn Copy(self) Words
```

###### `IsEmpty`

Reports whether there are no numbers.

```foundation
fn IsEmpty(self) bool
```

###### `Len`

Counts the numbers.

```foundation
fn Len(self) usize
```

###### `Pop`

Takes the last number out.

```foundation
fn Pop(&self) Option<u64>
```

###### `Push`

Adds a number at the end.

```foundation
fn Push(&self, value u64) void
```

###### `Resize`

Makes the length `count`, dropping numbers from the end or adding
`fill` there.

```foundation
fn Resize(&self, count usize, fill u64) void
```

###### `Set`

Writes the number at a position. A position past the end panics.

```foundation
fn Set(&self, index usize, value u64) void
```

### Functions

#### `New`

Makes an empty vector.

```foundation
fn New<T>() Vec<T>
```

#### `NewFloats`

Makes an empty list of numbers with a fraction.

```foundation
fn NewFloats() Floats
```

#### `NewMap`

Makes an empty map.

```foundation
fn NewMap<V>() Map<V>
```

#### `NewRows`

Makes a table without rows. Each row will have as many numbers as `width`
tells, which has to be one at least.

```foundation
fn NewRows(width usize) Rows
```

#### `NewText`

Makes an empty text.

```foundation
fn NewText() Text
```

#### `NewWords`

Makes an empty list of numbers.

```foundation
fn NewWords() Words
```
