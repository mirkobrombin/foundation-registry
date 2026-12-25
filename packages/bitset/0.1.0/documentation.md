# Foundation API Reference

## Package `bitset`

### Types

#### `Bitmap`

A compressed set of 32-bit numbers, a Roaring bitmap. Numbers that lie
close together take one bit each, the others sixteen.

```foundation
struct Bitmap
```

##### Methods

###### `Add`

Puts a number in the set, and tells whether it is new there.

```foundation
fn Add(&self, value u32) bool
```

###### `Copy`

Returns a copy of the set.

```foundation
fn Copy(self) Bitmap
```

###### `Each`

Shows every number in the set, the smallest first.

```foundation
fn Each(self, visit fn(u32) void) void
```

###### `Has`

Reports whether a number is in the set.

```foundation
fn Has(self, value u32) bool
```

###### `Intersect`

Returns the numbers that are in both sets.

```foundation
fn Intersect(self, other Bitmap) Bitmap
```

###### `IsEmpty`

Reports whether the set has no numbers.

```foundation
fn IsEmpty(self) bool
```

###### `Len`

Counts the numbers in the set.

```foundation
fn Len(self) usize
```

###### `Remove`

Takes a number out, and tells whether it was there.

```foundation
fn Remove(&self, value u32) bool
```

###### `Subtract`

Returns the numbers that are in this set and not in the other.

```foundation
fn Subtract(self, other Bitmap) Bitmap
```

###### `Union`

Returns the numbers that are in either set.

```foundation
fn Union(self, other Bitmap) Bitmap
```

#### `Set`

A set of small numbers, one bit for each number up to the largest.

```foundation
struct Set
```

##### Methods

###### `Add`

Puts a number in the set.

```foundation
fn Add(&self, value usize) void
```

###### `Copy`

Returns a copy of the set.

```foundation
fn Copy(self) Set
```

###### `Each`

Shows every number in the set, the smallest first.

```foundation
fn Each(self, visit fn(usize) void) void
```

###### `Equal`

Reports whether two sets have the same numbers.

```foundation
fn Equal(self, other Set) bool
```

###### `Has`

Reports whether a number is in the set.

```foundation
fn Has(self, value usize) bool
```

###### `Intersect`

Keeps only the numbers that another set has too.

```foundation
fn Intersect(&self, other Set) void
```

###### `IsEmpty`

Reports whether the set has no numbers.

```foundation
fn IsEmpty(self) bool
```

###### `Len`

Counts the numbers in the set.

```foundation
fn Len(self) usize
```

###### `Next`

Returns the first number in the set at or after a number.

```foundation
fn Next(self, from usize) Option<usize>
```

###### `Remove`

Takes a number out of the set.

```foundation
fn Remove(&self, value usize) void
```

###### `Subtract`

Takes out the numbers of another set.

```foundation
fn Subtract(&self, other Set) void
```

###### `Union`

Adds the numbers of another set.

```foundation
fn Union(&self, other Set) void
```

### Functions

#### `Decode`

Reads a set in the portable format, run containers included.

```foundation
fn Decode(data Bytes) Result<Bitmap, String>
```

#### `Encode`

Writes the set in the portable format that every Roaring library reads,
without run containers.

```foundation
fn Encode(set Bitmap) own Bytes
```

#### `NewBitmap`

Makes an empty bitmap.

```foundation
fn NewBitmap() Bitmap
```

#### `NewSet`

Makes an empty set.

```foundation
fn NewSet() Set
```
