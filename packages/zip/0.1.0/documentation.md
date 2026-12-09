# Foundation API Reference

## Package `zip`

### Types

#### `File`

An entry of the central directory.

```foundation
struct File
```

Fields:

- `Name String`

  The path inside the archive, with forward slashes; folders end in one.
- `Method u64`

  How the content is compressed: Store or Deflate.
- `Flags u64`

  The general purpose flags.
- `Crc u64`

  The CRC-32 of the uncompressed content.
- `CompressedSize u64`

  The bytes the content takes in the archive.
- `Size u64`

  The bytes of the content once uncompressed.
- `Mode u64`

  The Unix type and permission bits, as st_mode holds them; see ModeOf.

##### Methods

###### `IsDirectory`

Tells whether the entry is a folder.

```foundation
fn IsDirectory(self) bool
```

###### `IsLink`

Tells whether the entry is a symbolic link, whose content is its
target.

```foundation
fn IsLink(self) bool
```

#### `Reader`

Walks the central directory of an archive held in memory.

```foundation
struct Reader
```

Fields:

- `Comment String`

  The comment of the archive.
- `Count u64`

  How many entries the directory holds.

##### Methods

###### `Next`

Gives the next entry of the directory, or None after the last.

```foundation
fn Next(&self) Result<Option<own File>, Error>
```

###### `Open`

Reads the content of an entry, uncompressed and checked against its
CRC-32.

```foundation
fn Open(self, file File) Result<own Bytes, Error>
```

### Enums

#### `Error`

Why an archive or an entry could not be read.

```foundation
enum Error
```

Variants:

- `Format`

  The bytes are not a zip archive, or its directory is damaged.
- `Algorithm`

  The entry is compressed with a method other than store or deflate.
- `Checksum`

  The content does not match the CRC-32 the directory records.
- `Encrypted`

  The entry is encrypted.
- `Memory`

  A buffer could not be made.

### Functions

#### `Deflate`

The method that compresses an entry with deflate.

```foundation
fn Deflate() u64
```

#### `Describe`

Says in words what went wrong; Format, Algorithm and Checksum read as the
errors of Go's archive/zip.

```foundation
fn Describe(error Error) String
```

#### `ModeOf`

The Unix mode of an entry, from the system that made it and its
external attributes, as Go's archive/zip reads them: Unix and macOS
archives carry st_mode in the high half, FAT, NTFS and VFAT ones get
0o777 for folders and 0o666 for files, less the write bits when read-only,
and a name ending in a slash is always a folder.

```foundation
fn ModeOf(made u64, external u64, name String) u64
```

#### `NewReader`

Opens an archive: finds the end of the central directory, the ZIP64 one
when the archive has it, and checks that the directory lies inside.

```foundation
fn NewReader($data own Bytes) Result<own Reader, Error>
```

#### `Store`

The method that stores an entry as it is.

```foundation
fn Store() u64
```
