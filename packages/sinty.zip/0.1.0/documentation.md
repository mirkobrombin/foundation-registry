# Foundation API Reference

## Package `sinty.zip`

### Types

#### `Reader`

/ Reads the files of a ZIP archive kept in memory.

```foundation
struct Reader
```

##### Methods

###### `Find`

/ Returns the exact name of a file, whatever the case of the wanted one.

```foundation
fn Find(self, name String) Option<String>
```

###### `Has`

/ Reports whether a file has exactly this name.

```foundation
fn Has(self, name String) bool
```

###### `IsEncrypted`

/ Reports whether a file needs a password.

```foundation
fn IsEncrypted(self, name String) bool
```

###### `Names`

/ Returns the names in the order of the directory.

```foundation
fn Names(self) List
```

###### `Read`

/ Returns the bytes of a file, or nothing when the archive does not have it.

```foundation
fn Read(self, name String) Result<Option<Octets>, ZipError>
```

###### `ReadText`

/ Returns the text of a file, or nothing when the archive does not have it.

```foundation
fn ReadText(self, name String) Result<Option<String>, ZipError>
```

#### `Writer`

/ Builds a ZIP archive in memory.

```foundation
struct Writer
```

##### Methods

###### `Add`

/ Adds a file.

```foundation
fn Add(&self, name String, content Octets, compress bool) Result<void, ZipError>
```

###### `AddText`

/ Adds a text file.

```foundation
fn AddText(&self, name String, content String, compress bool) Result<void, ZipError>
```

###### `Finish`

/ Writes the directory and returns the archive; the writer is empty after it.

```foundation
fn Finish(&self) Octets
```

#### `ZipError`

/ A failure to read or write an archive.

```foundation
struct ZipError
```

Fields:

- `Kind ErrorKind`
- `Message String`

### Enums

#### `ErrorKind`

/ Tells what went wrong with an archive.

```foundation
enum ErrorKind
```

Variants:

- `Format`
- `Unsupported`
- `Data`

### Functions

#### `Crc32`

/ Returns the CRC-32 checksum of bytes.

```foundation
fn Crc32(data Octets) i64
```

#### `Deflate`

/ Compresses bytes into a bare deflate stream.

```foundation
fn Deflate(data Octets, level i32) Result<Octets, ZipError>
```

#### `Inflate`

/ Decompresses a bare deflate stream; what follows its end is ignored.

```foundation
fn Inflate(data Octets) Result<Octets, ZipError>
```

#### `IsZip`

/ Reports whether bytes start like a ZIP archive.

```foundation
fn IsZip(data Octets) bool
```

#### `NewReader`

/ Reads the directory of an archive.

```foundation
fn NewReader($data Octets) Result<Reader, ZipError>
```

#### `NewWriter`

/ Makes an empty archive whose files carry the first day a ZIP date can tell.

```foundation
fn NewWriter() Writer
```

#### `NewWriterAt`

/ Makes an empty archive whose files carry a local date and time.

```foundation
fn NewWriterAt(year i32, month i32, day i32, hour i32, minute i32, second i32) Writer
```

#### `ReaderOf`

/ Reads the directory of an archive from immutable bytes.

```foundation
fn ReaderOf(data Bytes) Result<Reader, ZipError>
```
