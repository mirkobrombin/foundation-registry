# Foundation API Reference

## Package `filetype`

### Functions

#### `Extension`

Returns the usual extension of a type, such as `jpg` for `image/jpeg`.

```foundation
fn Extension(kind String) Option<String>
```

#### `Extensions`

Returns the extensions of a type, the usual one first.

```foundation
fn Extensions(kind String) Vec<String>
```

#### `Guess`

Returns the best guess from both the name and the first bytes. The bytes
win, unless they only tell the wrapping of a kind that the name knows, as
with archives. The answer is `text/plain` for other text, and
`application/octet-stream` when nothing is known. Do not trust it for files
from others that a browser shows.

```foundation
fn Guess(name String, data Octets) String
```

#### `Header`

Returns what to send as `Content-Type`: the type, and for text also that it
is UTF-8.

```foundation
fn Header(kind String) String
```

#### `IsDense`

Tells whether files of a type get much smaller when they are packed, so
that a server should do it.

```foundation
fn IsDense(kind String) bool
```

#### `IsText`

Tells whether bytes look like text: they have no others than those of
letters, tabs and ends of lines, or start with a mark of UTF-16.

```foundation
fn IsText(data Octets) bool
```

#### `OfData`

Returns the type of a file by its first bytes. 4096 of them are enough for
nearly all kinds. It gives nothing for text without a mark and for what it
does not know.

```foundation
fn OfData(data Octets) Option<String>
```

#### `OfExtension`

Returns the type of an extension without its point, such as `png`.

```foundation
fn OfExtension(extension String) Option<String>
```

#### `OfName`

Returns the type of a file by the last part of its name, such as
`image/png`. It gives nothing for names that are not known.

```foundation
fn OfName(name String) Option<String>
```
