# Foundation API Reference

## Package `texts`

### Types

#### `CText`

/ A NUL-terminated copy of a String for native calls, released when dropped.

```foundation
struct CText
```

##### Methods

###### `Pointer`

/ The text, or null for an absent value.
/
/ SAFETY: the pointer is valid only while this CText is alive.

```foundation
fn Pointer(self) *const u8
```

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

###### `Copy`

Returns a copy of the list.

```foundation
fn Copy(self) List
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

###### `Is`

Reports whether the name at index is a text, without copying it.
Nothing is at an index past the end.

```foundation
fn Is(self, index i32, value String) bool
```

###### `Len`

Counts the names.

```foundation
fn Len(self) i32
```

###### `Set`

Puts a name in place of the one at index; an index past the end
changes nothing.

```foundation
fn Set(&self, index i32, $value String) void
```

###### `Sorted`

Returns the names in byte order.

```foundation
fn Sorted(self) List
```

###### `WithAt`

Returns the list with a name put at a position, the names from there
on moved one place later. A position past the end adds it at the end.

```foundation
fn WithAt(self, position i32, $value String) List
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

#### `Rune`

One character of a text.

```foundation
struct Rune
```

Fields:

- `Code u64`

  Holds the code point; 65533, the replacement character, when the
  bytes there are not valid UTF-8.
- `Width u64`

  Counts the bytes it takes in the text; 1 when they are not valid.
- `Valid bool`

  Tells that the bytes were valid UTF-8.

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

#### `CleanPath`

Returns the shortest path that names the same place, by the rules of
Go's path.Clean: runs of slashes become one, `.` parts go, a `..` part
takes the part before it away, and a trailing slash goes. An empty path
becomes `.`.

```foundation
fn CleanPath(path String) String
```

#### `Cut`

Cuts a text at the first occurrence of a separator.

```foundation
fn Cut(value String, separator String) Halves
```

#### `EscapeURLPath`

Escapes a path for the path of a URL, as Go writes url.URL.Path: every
byte but letters, digits and `-_.~$&+,/:;=@` becomes `%` and two
upper-case hex digits.

```foundation
fn EscapeURLPath(path String) String
```

#### `Fields`

Returns the words of a text, split at any run of white space.

```foundation
fn Fields(value String) List
```

#### `FormatUnsigned`

Writes a number in a base from 2 to 36 with lower-case letters and no
leading zeros, as Go's strconv.FormatUint does.

```foundation
fn FormatUnsigned(value u64, base u64) String
```

#### `FromCode`

Returns the text that holds one character, given its code point, or
nothing for a number that is not one.

```foundation
fn FromCode(code u64) String
```

#### `FromHex`

Reads hexadecimal digits, either case, two for each byte. The error
reads as Go's encoding/hex writes it.

```foundation
fn FromHex(value String) Result<own Bytes, String>
```

#### `Hex`

Writes bytes as lowercase hexadecimal, two digits each.

```foundation
fn Hex(data Bytes) String
```

#### `InRanges`

Reports whether a code point lies in one of the ranges of a table: a
text of twelve hexadecimal digits for each range, six for its first code
point and six for its last, the ranges in rising order.

```foundation
fn InRanges(table String, code u64) bool
```

#### `IsAlphanumeric`

Reports whether a code point is a letter or a number under Unicode 17.0,
as GLib's `g_unichar_isalnum` decides.

```foundation
fn IsAlphanumeric(code u64) bool
```

#### `IsControl`

Reports whether a code point is a control character.

```foundation
fn IsControl(code u64) bool
```

#### `IsDigit`

Reports whether a code point is a decimal digit of any script.

```foundation
fn IsDigit(code u64) bool
```

#### `IsLetter`

Reports whether a code point is a letter of any script.

```foundation
fn IsLetter(code u64) bool
```

#### `IsLocalPath`

Tells whether a path stays beneath the directory it is read from, as
Go's filepath.IsLocal does on Unix: it is not empty, not absolute, and
once cleaned it does not start with `..`.

```foundation
fn IsLocalPath(path String) bool
```

#### `IsNumber`

Reports whether a code point is a number of any kind: a decimal digit,
a letter that counts such as a Roman numeral, or another numeric sign
such as a fraction.

```foundation
fn IsNumber(code u64) bool
```

#### `IsPrintable`

Reports whether a code point prints: Unicode 17.0 assigns it and it is
not a control, a format character or a surrogate, as GLib's
`g_unichar_isprint` decides. Spaces and private use characters print.

```foundation
fn IsPrintable(code u64) bool
```

#### `IsSpace`

Reports whether a code point is white space in any script.

```foundation
fn IsSpace(code u64) bool
```

#### `JSONText`

Writes a text as a JSON string, with `<`, `>` and `&` escaped so that
it can be put inside a web page as it is.

```foundation
fn JSONText(value String) String
```

#### `Join`

Joins the texts of a list with a separator between them.

```foundation
fn Join(list List, separator String) String
```

#### `JoinPath`

Joins parts of a path with slashes and cleans the result, as Go's
filepath.Join does; parts that are empty are left out, and nothing
comes back when all are.

```foundation
fn JoinPath(parts List) String
```

#### `Lines`

Returns the lines of a text, without their line feeds. A text that
ends with a line feed has no empty last line.

```foundation
fn Lines(value String) List
```

#### `Lossy`

Makes text of bytes, writing the replacement character U+FFFD for each
run of bytes that are not UTF-8, as Go's strings.ToValidUTF8 does.

```foundation
fn Lossy(data Bytes) String
```

#### `Lower`

Lowers the ASCII letters of a text.

```foundation
fn Lower(value String) String
```

#### `MadeValid`

Makes text of bytes, writing the replacement character U+FFFD for each
byte that does not belong to a UTF-8 sequence, as GLib's
`g_utf8_make_valid` does.

```foundation
fn MadeValid(data Bytes) String
```

#### `NewCText`

/ Copies value into native storage, followed by a NUL byte.

```foundation
fn NewCText(value String) CText
```

#### `NewCTextOrNull`

/ Copies value like NewCText, but an empty value becomes a null pointer.

```foundation
fn NewCTextOrNull(value String) CText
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

#### `ParseUnsigned`

Reads an unsigned number in a base from 2 to 36 that fits in a size in
bits, as Go's strconv.ParseUint does with a base other than 0, and
words a failure as it does: the first digit that does not fit makes the
value out of range, before any later byte is looked at.

```foundation
fn ParseUnsigned(value String, base u64, bits u64) Result<u64, String>
```

#### `Quoted`

Writes a text between double quotes, with quotes, backslashes and
everything that does not show escaped, the way messages show a value
they refuse.

```foundation
fn Quoted(value String) String
```

#### `QuotedRune`

Writes the character at a byte offset of a text between single quotes,
escaped the same way.

```foundation
fn QuotedRune(value String, offset u64) String
```

#### `Replace`

Replaces every occurrence of one text inside another.

```foundation
fn Replace(value String, old String, fresh String) String
```

#### `RuneAt`

Reads the character that starts at a byte offset of a text.

```foundation
fn RuneAt(value String, offset u64) Rune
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

#### `TextFromMalloc`

/ Copies a native string the caller owns and releases it with free.
/
/ SAFETY: the pointer must be null or a malloc string whose ownership the caller transfers.

```foundation
fn TextFromMalloc(pointer *u8) String
```

#### `TextFromPointer`

/ Copies a NUL-terminated native string; null and invalid UTF-8 give "".
/
/ SAFETY: the pointer must be null or a valid NUL-terminated string.

```foundation
fn TextFromPointer(pointer *const u8) String
```

#### `Trim`

Drops ASCII white space from both ends of a text.

```foundation
fn Trim(value String) String
```

#### `TrimSpace`

Drops white space from both ends of a text, any that `IsSpace` names,
as Go's strings.TrimSpace does.

```foundation
fn TrimSpace(value String) String
```

#### `UnescapeURLPath`

Undoes the escapes in the path of a URL, as Go's url.PathUnescape
does: a `%` not followed by two hex digits is an error, and `+` stays.
A result that is not UTF-8 is an error too.

```foundation
fn UnescapeURLPath(escaped String) Result<String, String>
```
