# Foundation API Reference

## Package `tar`

### Types

#### `Header`

One entry of an archive, with the fields of Go's tar.Header that a
file on Linux fills.

```foundation
struct Header
```

Fields:

- `Name String`

  Names the entry; a directory ends in a slash.
- `Linkname String`

  Holds the target of a link.
- `Kind u64`

  Holds the type flag byte: RegularKind, DirectoryKind and the rest.
- `Mode i64`

  Holds the permission and set-id bits.
- `Size i64`

  Counts the bytes of content.
- `User i64`

  Holds the user id of the owner.
- `Group i64`

  Holds the group id.
- `UserName String`

  Names the owner.
- `GroupName String`

  Names the group.
- `ModifiedSeconds i64`

  Holds the seconds of the last change since 1970 UTC.
- `ModifiedNanoseconds i64`

  Holds the nanoseconds within that second.
- `DeviceMajor i64`

  Holds the major number of a device.
- `DeviceMinor i64`

  Holds the minor number of a device.

#### `Reader`

Reads an archive entry by entry, as Go's tar.Reader does.

```foundation
struct Reader
```

Fields:

- `Remaining i64`

  Counts the content bytes of the current entry not read yet.
- `Pad i64`

  Counts the padding after the current entry.
- `Ended bool`

  Tells that the archive has ended.
- `Failed bool`

  Tells that an error stopped the reader.
- `Failure Error`

  Holds that error.

##### Methods

###### `Next`

Moves to the next entry and gives its header, or None at the end
of the archive. Content not read is skipped.

```foundation
fn Next(&self, &source Source) Result<Option<Header>, Error>
```

###### `Read`

Reads at most count bytes of the current entry's content; an empty
result means it has all been read.

```foundation
fn Read(&self, &source Source, count u64) Result<own Bytes, Error>
```

#### `Writer`

Keeps track of an archive being written, as Go's tar.Writer does, and
hands back the bytes to put out.

```foundation
struct Writer
```

Fields:

- `Remaining i64`

  Counts the bytes of content still owed to the current entry.
- `Pad i64`

  Counts the zero bytes that close the current entry.

##### Methods

###### `Accept`

Takes note of content written to the current entry; content beyond
its size is refused.

```foundation
fn Accept(&self, count u64) Result<void, Error>
```

###### `Close`

Gives the bytes that end the archive: the last padding and two
zero blocks.

```foundation
fn Close(&self) Result<own Bytes, Error>
```

###### `Next`

Gives the bytes that close the previous entry and open the next.

```foundation
fn Next(&self, header Header) Result<own Bytes, Error>
```

### Enums

#### `Error`

Tells why an archive could not be read or written.

```foundation
enum Error
```

Variants:

- `Header`

  A header is malformed.
- `FieldTooLong`

  A header field or a special file is too long.
- `UnexpectedEnd`

  The archive ends inside an entry.
- `TooLong`

  More content was given than the header announced.
- `Missed(count i64)`

  The previous entry was not written whole.
- `Encode(reason String)`

  A header cannot be encoded, and why, in Go's words.
- `Source(reason String)`

  The source or sink failed, and why.

### Contracts

#### `Source`

Gives the bytes of an archive to a Reader, at most count at a time; an
empty result means the archive has ended.

```foundation
contract Source
```

Methods:

##### `Read`

Reads at most count bytes.

```foundation
fn Read(&self, count u64) Result<own Bytes, String>
```

### Functions

#### `BlockKind`

Marks a block device.

```foundation
fn BlockKind() u64
```

#### `CharacterKind`

Marks a character device.

```foundation
fn CharacterKind() u64
```

#### `Describe`

Says what went wrong in the words of Go's archive/tar.

```foundation
fn Describe(error Error) String
```

#### `DirectoryKind`

Marks a directory.

```foundation
fn DirectoryKind() u64
```

#### `Empty`

Makes a header with every number zero and every text empty.

```foundation
fn Empty() Header
```

#### `Encode`

Writes the header blocks of an entry as Go's Writer.WriteHeader does
with no format asked for: the time rounded to the second, USTAR when it
can hold the header, else PAX, else GNU.

```foundation
fn Encode(header Header) Result<own Bytes, Error>
```

#### `FifoKind`

Marks a named pipe.

```foundation
fn FifoKind() u64
```

#### `GlobalKind`

Marks a PAX header that applies to every later entry.

```foundation
fn GlobalKind() u64
```

#### `LinkKind`

Marks a hard link.

```foundation
fn LinkKind() u64
```

#### `NewReader`

Starts reading an archive.

```foundation
fn NewReader() Reader
```

#### `NewWriter`

Starts writing an archive.

```foundation
fn NewWriter() Writer
```

#### `RegularKind`

Marks a regular file.

```foundation
fn RegularKind() u64
```

#### `SymbolicLinkKind`

Marks a symbolic link.

```foundation
fn SymbolicLinkKind() u64
```
