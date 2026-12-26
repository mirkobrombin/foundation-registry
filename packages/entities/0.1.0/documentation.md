# Foundation API Reference

## Package `entities`

### Types

#### `Match`

A reference such as `&eacute;` or `&#233;` that was found in a text.

```foundation
struct Match
```

Fields:

- `Text String`

  Holds the one or two characters that it stands for.
- `Size usize`

  Counts the bytes that it takes.
- `IsClosed bool`

  Tells whether it ends with a semicolon.

### Functions

#### `AddEncoded`

Adds a part of a text with references for some signs only. The signs may be
`&`, `<`, `>`, both quotes and the space that does not break.

```foundation
fn AddEncoded(&out Octets, data Octets, start usize, end usize, signs String) void
```

#### `CodeOf`

Returns the character that a number in a web page stands for. Browsers read
some numbers as the letters that old Windows pages meant.

```foundation
fn CodeOf(number u64) u64
```

#### `Decode`

Puts characters in place of all references of a text.

```foundation
fn Decode(value String) String
```

#### `DecodeAttribute`

Puts characters in place of all references in the value of an attribute.

```foundation
fn DecodeAttribute(value String) String
```

#### `Encode`

Makes a text safe between tags and within quoted values: `&`, `<`, `>` and
both quotes become references.

```foundation
fn Encode(value String) String
```

#### `Longest`

Finds the longest name of a character that starts at a position, which is
the one after the `&`. Some old names count without their semicolon too.

```foundation
fn Longest(data Octets, at usize) Option<Match>
```

#### `Named`

Returns the characters of a name such as `eacute`, without `&` and
semicolon.

```foundation
fn Named(name String) Option<String>
```

#### `Reference`

Reads the reference that starts at the `&` at a position, the way browsers
do. The value of an attribute has a rule of its own: there `&copy=2` is no
sign.

```foundation
fn Reference(data Octets, at usize, isAttribute bool) Option<Match>
```
