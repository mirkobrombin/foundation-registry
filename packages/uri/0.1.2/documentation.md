# Foundation API Reference

## Package `uri`

### Types

#### `Query`

The parameters of a query, as forms write them. A name can be there more than
once.

```foundation
struct Query
```

##### Methods

###### `Add`

Adds a parameter at the end.

```foundation
fn Add(&self, name String, value String) void
```

###### `At`

Returns the first value of a name.

```foundation
fn At(self, name String) Option<String>
```

###### `Each`

Visits the parameters in their order.

```foundation
fn Each(self, visit fn(String, String) void) void
```

###### `Len`

Counts the parameters.

```foundation
fn Len(self) usize
```

###### `Remove`

Takes all values of a name out.

```foundation
fn Remove(&self, name String) void
```

###### `Set`

Puts one value in place of all those of a name.

```foundation
fn Set(&self, name String, value String) void
```

###### `Text`

Writes the parameters, with a plus sign for each blank.

```foundation
fn Text(self) String
```

#### `Uri`

A uniform resource identifier after RFC 3986, whole or relative. Its parts
stand as they are written, with their escapes.

```foundation
struct Uri
```

Fields:

- `Scheme String`

  Holds what is before the first colon, such as `https`, or an empty text.
- `Authority Option<String>`

  Holds what is between two slashes and the path, such as
  `me@example.com:80`. There is none in `mailto:me@example.com`.
- `Path String`

  Holds the path, which may be empty.
- `Query Option<String>`

  Holds what is after the question mark. An empty query is not the same as
  none.
- `Fragment Option<String>`

  Holds what is after the number sign.

##### Methods

###### `Copy`

Returns the same identifier again.

```foundation
fn Copy(self) Uri
```

###### `Equal`

Tells whether both lead to the same, after `Normal`.

```foundation
fn Equal(self, other Uri) bool
```

###### `Host`

Returns the name or the number of the host in small letters, without the
brackets around numbers of IPv6. An address without a host gives an
empty text.

```foundation
fn Host(self) String
```

###### `IsWhole`

Tells whether the identifier has a scheme, so that it stands for itself.

```foundation
fn IsWhole(self) bool
```

###### `Name`

Returns the name before the `@`, which ends at the first `:`, without
escapes. It may hold a `:` that has an escape.

```foundation
fn Name(self) String
```

###### `Normal`

Returns the one way to write the identifier: small letters where the
case does not count, no escapes that are not needed, no dots in the path
and no port that is usual. Two that are the same after this lead to the
same.

```foundation
fn Normal(self) Uri
```

###### `Password`

Returns the password before the `@`, without escapes, or an empty text.

```foundation
fn Password(self) String
```

###### `Port`

Returns the port, or the usual one of the scheme, or nothing when
neither is known.

```foundation
fn Port(self) Option<u64>
```

###### `Resolve`

Finds what another identifier means on a page with this one, as a link
of the page. This one must be whole.

```foundation
fn Resolve(self, link Uri) Uri
```

###### `Text`

Writes the identifier.

```foundation
fn Text(self) String
```

###### `User`

Returns what is before the `@`, without escapes, or an empty text. It is
often a name, and must not hold a password.

```foundation
fn User(self) String
```

### Enums

#### `Part`

Names a part of an identifier, which decides which signs need an escape.

```foundation
enum Part
```

Variants:

- `Segment`

  One part between the slashes of a path.
- `Path`

  A path with its slashes.
- `Parameter`

  The name or the value of a parameter in a query.
- `Fragment`

  A fragment.

### Functions

#### `Decode`

Returns a text without its escapes, or nothing when an escape is cut short or
the bytes are not UTF-8. Plus signs stay: only queries of forms use them for
blanks.

```foundation
fn Decode(value String) Option<String>
```

#### `DecodeBytes`

Returns the bytes that a text stands for, or nothing when an escape is cut
short.

```foundation
fn DecodeBytes(value String) Option<Octets>
```

#### `Encode`

Writes a text so that it can stand in a part of an identifier. Percent signs
get an escape too, so do not do this twice.

```foundation
fn Encode(value String, part Part) String
```

#### `NewQuery`

Makes parameters without any.

```foundation
fn NewQuery() Query
```

#### `Parse`

Reads an identifier, whole or relative. Signs beyond ASCII get their escapes
on the way, except in the host, where they are refused. The error tells the
byte.

```foundation
fn Parse(value String) Result<Uri, String>
```

#### `ParseQuery`

Reads the parameters of a query, where plus signs are blanks. Escapes that
are not right stay as they are.

```foundation
fn ParseQuery(value String) Query
```
