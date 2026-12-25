# Foundation API Reference

## Package `ordmap`

### Types

#### `Map`

Values under keys that stay in order. Finding, adding and removing take time
with the logarithm of the size, and so does finding a position.

```foundation
struct Map<K, V>
```

##### Methods

###### `At`

Returns a copy of the value under a key.

```foundation
fn At<K, V>(self, key K, copy fn(V) V) Option<V>
```

###### `Ceiling`

Shows the first key that is not less than this one, with its value.

```foundation
fn Ceiling<K, V>(self, key K, visit fn(K, V) void) bool
```

###### `Clear`

Drops all keys and values.

```foundation
fn Clear<K, V>(&self) void
```

###### `Each`

Visits all keys in order, with their values.

```foundation
fn Each<K, V>(self, visit fn(K, V) void) void
```

###### `EachBetween`

Visits the keys from one up to another one, which is not visited itself.

```foundation
fn EachBetween<K, V>(self, from K, end K, visit fn(K, V) void) void
```

###### `EachPart`

Visits the keys from one position up to another one, which is not
visited itself.

```foundation
fn EachPart<K, V>(self, from usize, end usize, visit fn(K, V) void) void
```

###### `Edit`

Lets a function change the value under a key, and tells whether there is
one.

```foundation
fn Edit<K, V>(&self, key K, change fn(&V) void) bool
```

###### `First`

Shows the first key with its value.

```foundation
fn First<K, V>(self, visit fn(K, V) void) bool
```

###### `Floor`

Shows the last key that is not more than this one, with its value.

```foundation
fn Floor<K, V>(self, key K, visit fn(K, V) void) bool
```

###### `Has`

Tells whether a key is there.

```foundation
fn Has<K, V>(self, key K) bool
```

###### `IsEmpty`

Tells whether there are no keys.

```foundation
fn IsEmpty<K, V>(self) bool
```

###### `Last`

Shows the last key with its value.

```foundation
fn Last<K, V>(self, visit fn(K, V) void) bool
```

###### `Len`

Counts the keys.

```foundation
fn Len<K, V>(self) usize
```

###### `Rank`

Counts the keys that are less than this one, whether it is there or not.
This is the position of the key, or the one that it would get.

```foundation
fn Rank<K, V>(self, key K) usize
```

###### `Remove`

Takes a key with its value out and returns the value.

```foundation
fn Remove<K, V>(&self, key K) Option<V>
```

###### `RemoveAt`

Takes the key at a position out and returns its value.

```foundation
fn RemoveAt<K, V>(&self, position usize) Option<V>
```

###### `Set`

Puts a value under a key and returns the one that was there.

```foundation
fn Set<K, V>(&self, $key K, $value V) Option<V>
```

###### `Visit`

Shows the value under a key, and tells whether there is one.

```foundation
fn Visit<K, V>(self, key K, visit fn(V) void) bool
```

###### `VisitAt`

Shows the key and the value at a position, counted from zero, and tells
whether there are any.

```foundation
fn VisitAt<K, V>(self, position usize, visit fn(K, V) void) bool
```

### Functions

#### `New`

Makes a map whose keys a function puts in order. It returns a number below
zero when the first key is less than the second one, above zero when it is
more, and zero when they are the same.

```foundation
fn New<K, V>($compare fn(K, K) i32) Map<K, V>
```

#### `NewNumbers`

Makes a map with numbers as keys, the lowest first.

```foundation
fn NewNumbers<V>() Map<i64, V>
```

#### `NewTexts`

Makes a map with texts as keys, in the order of their characters.

```foundation
fn NewTexts<V>() Map<String, V>
```
