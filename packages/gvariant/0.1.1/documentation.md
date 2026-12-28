# Foundation API Reference

## Package `gvariant`

### Types

#### `Builder`

Builds a tuple, or an array, one child at a time.

```foundation
struct Builder
```

##### Methods

###### `Add`

Adds the next child.

```foundation
fn Add(&self, child Variant) void
```

###### `Array`

Returns an array of the children added, which must all be of the
element type.

```foundation
fn Array(self, element String) Variant
```

###### `Len`

Returns how many children were added.

```foundation
fn Len(self) u64
```

###### `Tuple`

Returns the tuple of the children added.

```foundation
fn Tuple(self) Variant
```

#### `Variant`

A GVariant value: its type and its serialized form, little-endian, as
GLib keeps it.

```foundation
struct Variant
```

##### Methods

###### `Bool`

Returns a boolean; false for any other type.

```foundation
fn Bool(self) bool
```

###### `Bytes`

Returns the serialized form.

```foundation
fn Bytes(self) own Bytes
```

###### `Child`

Returns child `index` of a container, or the empty tuple when there
is no such child.

```foundation
fn Child(self, index u64) Variant
```

###### `Copy`

Returns the same value once more.

```foundation
fn Copy(self) Variant
```

###### `Double`

Returns a number of type d; 0 for other types.

```foundation
fn Double(self) f64
```

###### `Is`

Reports whether the value is of a type.

```foundation
fn Is(self, kind String) bool
```

###### `Len`

Counts the children of a container: the elements of an array, the
members of a tuple or dictionary entry, 0 or 1 for a maybe, 1 for a
variant, 0 for a basic value.

```foundation
fn Len(self) u64
```

###### `Lookup`

Returns the element of a dictionary with a string key, or nothing.

```foundation
fn Lookup(self, key String) Result<Variant, String>
```

###### `Signed`

Returns a signed number of type n, i, h or x; 0 for other types.

```foundation
fn Signed(self) i64
```

###### `Size`

Returns the size of the serialized form.

```foundation
fn Size(self) u64
```

###### `Text`

Returns the text of a value of type s, o or g; nothing for others.

```foundation
fn Text(self) String
```

###### `Type`

Returns the type, as `a{sv}`.

```foundation
fn Type(self) String
```

###### `Unsigned`

Returns an unsigned number of type y, q, u or t; 0 for other types.

```foundation
fn Unsigned(self) u64
```

### Functions

#### `Bool`

Returns a boolean.

```foundation
fn Bool(value bool) Variant
```

#### `Byte`

Returns a byte; only the low 8 bits count.

```foundation
fn Byte(value u64) Variant
```

#### `Double`

Returns a number of type d.

```foundation
fn Double(value f64) Variant
```

#### `ElementType`

Returns the element type of an array or maybe type.

```foundation
fn ElementType(kind String) String
```

#### `Entry`

Returns a dictionary entry.

```foundation
fn Entry(key Variant, value Variant) Variant
```

#### `FromBytes`

Returns a value from its type and serialized form; an error when the
type is not one complete type.

```foundation
fn FromBytes(kind String, data Bytes) Result<Variant, String>
```

#### `Handle`

Returns a handle, an index into the descriptors sent with a message.

```foundation
fn Handle(value i32) Variant
```

#### `Int16`

Returns a signed 16 bit number.

```foundation
fn Int16(value i16) Variant
```

#### `Int32`

Returns a signed 32 bit number.

```foundation
fn Int32(value i32) Variant
```

#### `Int64`

Returns a signed 64 bit number.

```foundation
fn Int64(value i64) Variant
```

#### `Just`

Returns a maybe holding a value.

```foundation
fn Just(value Variant) Variant
```

#### `MemberTypes`

Returns the member types of a tuple or dictionary entry type, one after
the other in a list.

```foundation
fn MemberTypes(kind String) List
```

#### `NewArray`

Starts an array with no elements; Array finishes it.

```foundation
fn NewArray() Builder
```

#### `NewTuple`

Starts a tuple or an array with no children.

```foundation
fn NewTuple() Builder
```

#### `Nothing`

Returns a maybe of a type holding nothing.

```foundation
fn Nothing(element String) Variant
```

#### `ObjectPath`

Returns an object path; it is not checked.

```foundation
fn ObjectPath(value String) Variant
```

#### `ObjectPathValid`

Reports whether a text is a D-Bus object path.

```foundation
fn ObjectPathValid(value String) bool
```

#### `Parse`

Reads a value from the text format of g_variant_parse. With a type, the
text must hold a value of it; with "", the type is inferred. Errors read
as GLib writes them, with the byte range they refer to first, as
`0-3:unknown keyword`.

```foundation
fn Parse(kind String, source String) Result<Variant, String>
```

#### `Print`

Writes a value in the text format of g_variant_print. With `annotate`,
type annotations are added wherever the type could not be told from the
text alone.

```foundation
fn Print(value Variant, annotate bool) String
```

#### `Signature`

Returns a type signature; it is not checked.

```foundation
fn Signature(value String) Variant
```

#### `SignatureValid`

Reports whether a text is a D-Bus signature: definite types one after
the other, with no maybe types.

```foundation
fn SignatureValid(value String) bool
```

#### `String`

Returns a string.

```foundation
fn String(value String) Variant
```

#### `Uint16`

Returns an unsigned 16 bit number.

```foundation
fn Uint16(value u16) Variant
```

#### `Uint32`

Returns an unsigned 32 bit number.

```foundation
fn Uint32(value u32) Variant
```

#### `Uint64`

Returns an unsigned 64 bit number.

```foundation
fn Uint64(value u64) Variant
```

#### `Unit`

Returns the empty tuple `()`.

```foundation
fn Unit() Variant
```

#### `ValidType`

Reports whether a text is one complete GVariant type, as `a{sv}`.

```foundation
fn ValidType(kind String) bool
```

#### `Wrap`

Wraps a value in a variant.

```foundation
fn Wrap(value Variant) Variant
```
