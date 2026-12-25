# Foundation API Reference

## Package `charset`

### Types

#### `Charset`

A way to write characters as bytes. Take one with `Find`.

```foundation
struct Charset
```

Fields:

- `Name String`

  Holds the name, such as `windows-1252`.

##### Methods

###### `Copy`

Returns another one for the same characters.

```foundation
fn Copy(self) Charset
```

#### `Decoded`

The characters that bytes stand for.

```foundation
struct Decoded
```

Fields:

- `Text String`

  Holds the characters. Bytes that stand for none became U+FFFD.
- `Faults u64`

  Counts the places where bytes stood for no character.

#### `Decoder`

Reads bytes that come in pieces, which may end within a character.

```foundation
struct Decoder
```

Fields:

- `Faults u64`

  Counts the places where bytes stood for no character.

##### Methods

###### `Add`

Reads the next bytes.

```foundation
fn Add(&self, data Octets) void
```

###### `Finish`

Tells that no more bytes come, so that an open character is a fault.

```foundation
fn Finish(&self) void
```

###### `Take`

Takes out the characters that were read so far.

```foundation
fn Take(&self) String
```

#### `Encoder`

Writes characters that come in pieces. It is faster than `Encode` for many
short texts, because it keeps its table.

```foundation
struct Encoder
```

Fields:

- `Missing u64`

  Counts the characters without bytes in this set.
- `MarksMissing bool`

  Tells to write such characters as `&#number;`. Otherwise they are left
  out.

##### Methods

###### `Add`

Writes the next characters.

```foundation
fn Add(&self, words String) void
```

###### `Finish`

Takes out all bytes. The next character starts a new text.

```foundation
fn Finish(&self) Octets
```

#### `Mark`

What a mark at the start of bytes says about them.

```foundation
struct Mark
```

Fields:

- `Charset Charset`

  Holds the set of characters.
- `Size usize`

  Holds how many bytes the mark takes.

### Functions

#### `Decode`

Reads bytes as characters. A mark at the start is a character like others;
look for it with `Sniff` before.

```foundation
fn Decode(data Octets, charset Charset) Decoded
```

#### `Encode`

Writes characters as bytes. Returns nothing when one of them has no bytes in
this set.

```foundation
fn Encode(words String, charset Charset) Option<Octets>
```

#### `EncodeForHtml`

Writes characters as bytes, and those without bytes in this set as
`&#number;`, as browsers do in forms.

```foundation
fn EncodeForHtml(words String, charset Charset) Octets
```

#### `Find`

Finds a set of characters by one of its names, as they stand in web pages
and letters. Capital letters and spaces around it do not matter. As browsers
do, it reads `latin1` and `ascii` as `windows-1252`, which has more
characters in the places that are free there.

```foundation
fn Find(label String) Option<Charset>
```

#### `NewDecoder`

Makes a reader for bytes that come in pieces.

```foundation
fn NewDecoder(charset Charset) Decoder
```

#### `NewEncoder`

Makes a writer for characters that come in pieces. For `replacement`, which
nobody should write, it writes UTF-8.

```foundation
fn NewEncoder(charset Charset) Encoder
```

#### `Sniff`

Looks for the mark that some texts start with, which tells that they are
UTF-8 or UTF-16. It is stronger than any other sign.

```foundation
fn Sniff(data Octets) Option<Mark>
```

#### `Utf8`

Returns the characters of UTF-8.

```foundation
fn Utf8() Charset
```
