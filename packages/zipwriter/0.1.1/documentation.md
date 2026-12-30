# Foundation API Reference

## Package `zipwriter`

### Types

#### `Archive`

An archive that is being made. Entries go to its end one after the other, so
it can be sent or stored while it grows.

```foundation
struct Archive
```

##### Methods

###### `Add`

Adds a file. The parts of its name have slashes between them. Data that
does not get smaller is stored as it is.

```foundation
fn Add(&self, name String, data Octets, options Options) Result<void, Error>
```

###### `AddFolder`

Adds a folder. Files need none, so this is for empty ones, and for the
rights of a folder.

```foundation
fn AddFolder(&self, name String, options Options) Result<void, Error>
```

###### `AddLink`

Adds a link that leads to another file, for programs on Unix.

```foundation
fn AddLink(&self, name String, target String, options Options) Result<void, Error>
```

###### `Finish`

Ends the archive and returns it, or what is left of it after `Take`.
Nothing can be added any more.

```foundation
fn Finish(&self) Octets
```

###### `Take`

Takes away what is ready, so that a large archive does not fill the
memory. What `Finish` returns belongs behind all of it.

```foundation
fn Take(&self) Octets
```

#### `Options`

How an entry is written.

```foundation
struct Options
```

Fields:

- `Level i32`

  Tells how hard to compress, from 1 to 9. With zero the data is stored as
  it is.
- `Mode u64`

  Holds who may do what on Unix, such as 420 for 644 in octal digits.
- `Time u64`

  Holds when the file was changed, in seconds since 1970. Archives cannot
  tell of times before 1980.
- `Comment String`

  Holds a note for people.

### Enums

#### `Error`

Tells why an archive could not be made.

```foundation
enum Error
```

Variants:

- `BadName(name String)`

  The name is empty, has more than 65535 bytes, begins with a slash, or
  has `..`, a backslash or a zero in it. Readers refuse such names, or put
  the file where it does not belong.
- `Twice(name String)`

  There is an entry with this name already.
- `Failed`

  The data could not be compressed.
- `Finished`

  The archive was finished before.

### Functions

#### `New`

Begins an archive with nothing in it.

```foundation
fn New() Archive
```

#### `Reason`

Returns an error in words.

```foundation
fn Reason(error Error) String
```

#### `Usual`

Returns the usual options: compressed, readable by all, and with the oldest
time that an archive can tell of. The same files make the same archive so.

```foundation
fn Usual() Options
```
