# Foundation API Reference

## Package `sftp`

### Types

#### `Client`

A session with the files of a server. One connection can have several.

```foundation
struct Client
```

Fields:

- `Handle Handle`

  Works with files.

##### Methods

###### `Close`

Ends the session. It waits until all clones of the handle and all files
are gone. The connection stays.

```foundation
fn Close($self) Task<void>
```

#### `Entry`

A file in a folder.

```foundation
struct Entry
```

Fields:

- `Name String`

  Holds the name without the folder.
- `Facts Facts`

  Holds what the server knows about it. A link is not followed.

##### Methods

###### `Copy`

Returns the same again.

```foundation
fn Copy(self) Entry
```

#### `Facts`

What a server knows about a file. What it does not tell is zero.

```foundation
struct Facts
```

Fields:

- `Size u64`

  Counts the bytes.
- `Mode u64`

  Holds the kind of the file and who may do what, as Unix has them.
- `Owner u64`

  Holds the number of the user whose it is.
- `Group u64`

  Holds the number of its group.
- `Accessed u64`

  Tells when it was read last, in seconds since 1970.
- `Changed u64`

  Tells when it was changed last, in seconds since 1970.

##### Methods

###### `Copy`

Returns the same again.

```foundation
fn Copy(self) Facts
```

###### `IsFile`

Tells whether this is a plain file.

```foundation
fn IsFile(self) bool
```

###### `IsFolder`

Tells whether this is a folder.

```foundation
fn IsFolder(self) bool
```

###### `IsLink`

Tells whether this is a link to another file.

```foundation
fn IsLink(self) bool
```

###### `Rights`

Returns who may do what, such as 420 for 644 in octal digits.

```foundation
fn Rights(self) u64
```

#### `File`

An open file. Any number of tasks can read and write parts of it at the same
time. It is closed when it and all its clones are gone, but only `Close`
tells whether all went well.

```foundation
struct File
```

##### Methods

###### `Clone`

Returns another way to the same open file.

```foundation
fn Clone(self) own File
```

###### `Close`

Closes the file, also for all clones. Some servers tell only here that
something could not be written.

```foundation
fn Close($self) Task<Result<void, Error>>
```

###### `Facts`

Returns what is known about the file.

```foundation
fn Facts(self) Task<Result<Facts, Error>>
```

###### `ReadAt`

Reads a part of any size. It has fewer bytes only when the file ends.

```foundation
fn ReadAt(self, at u64, size usize) Task<Result<Octets, Error>>
```

###### `Resize`

Cuts the file, or puts zeros at its end, until it has this size.

```foundation
fn Resize(self, size u64) Task<Result<void, Error>>
```

###### `Sync`

Waits until the server has the file on its disk. Servers other than
OpenSSH may not know how.

```foundation
fn Sync(self) Task<Result<void, Error>>
```

###### `WriteAt`

Writes a part of any size.

```foundation
fn WriteAt(self, at u64, $data Octets) Task<Result<void, Error>>
```

#### `Handle`

Works with the files of a server, for any number of tasks at the same time.
Give each task a clone of it. Names without a slash in front are looked for
in the folder of the user.

```foundation
struct Handle
```

##### Methods

###### `Clone`

Returns another handle to the same session.

```foundation
fn Clone(self) Handle
```

###### `Download`

Copies a file from the server to this side, and returns its size. It is
never held as a whole.

```foundation
fn Download(self, path String, here String) Task<Result<u64, Error>>
```

###### `Facts`

Returns what is known about a file, or about what a link leads to.

```foundation
fn Facts(self, path String) Task<Result<Facts, Error>>
```

###### `Link`

Makes a link that leads to a target.

```foundation
fn Link(self, target String, path String) Task<Result<void, Error>>
```

###### `LinkFacts`

Does the same, but a link is not followed.

```foundation
fn LinkFacts(self, path String) Task<Result<Facts, Error>>
```

###### `List`

Returns the files in a folder, in no order. A name that is not UTF-8 has
other signs in it, so that the file cannot be reached.

```foundation
fn List(self, path String) Task<Result<Vec<Entry>, Error>>
```

###### `MakeFolder`

Makes a folder. It must not exist, and the one around it must.

```foundation
fn MakeFolder(self, path String) Task<Result<void, Error>>
```

###### `Open`

Opens a file to read or write parts of it.

```foundation
fn Open(self, path String, way Way) Task<Result<own File, Error>>
```

###### `Read`

Returns what a file holds. When it has more bytes than the limit, this
fails.

```foundation
fn Read(self, path String, limit usize) Task<Result<Octets, Error>>
```

###### `Remove`

Removes a file or a link, but no folder.

```foundation
fn Remove(self, path String) Task<Result<void, Error>>
```

###### `RemoveFolder`

Removes a folder with nothing in it.

```foundation
fn RemoveFolder(self, path String) Task<Result<void, Error>>
```

###### `Rename`

Gives a file another name. Nothing should have that name yet: OpenSSH
refuses then, and some others replace it.

```foundation
fn Rename(self, from String, to String) Task<Result<void, Error>>
```

###### `Replace`

Gives a file another name, and replaces what has that name in one step.
Servers other than OpenSSH may not know how.

```foundation
fn Replace(self, from String, to String) Task<Result<void, Error>>
```

###### `SetRights`

Sets who may do what, such as 384 for 600 in octal digits.

```foundation
fn SetRights(self, path String, rights u64) Task<Result<void, Error>>
```

###### `SetTimes`

Sets when a file was read and changed last, in seconds since 1970.

```foundation
fn SetTimes(self, path String, accessed u64, changed u64) Task<Result<void, Error>>
```

###### `Target`

Returns where a link leads to.

```foundation
fn Target(self, path String) Task<Result<String, Error>>
```

###### `Upload`

Copies a file from this side to the server, and returns its size.

```foundation
fn Upload(self, here String, path String) Task<Result<u64, Error>>
```

###### `Whole`

Returns the whole name of a file from the root on, without links. For
`.` this is the folder of the user.

```foundation
fn Whole(self, path String) Task<Result<String, Error>>
```

###### `Write`

Writes a file, and replaces what it had. Others may see a half of it, and
it stays when this fails. To avoid that, write to another name and use
`Replace`.

```foundation
fn Write(self, path String, $data Octets) Task<Result<void, Error>>
```

### Enums

#### `Error`

Tells why something did not work.

```foundation
enum Error
```

Variants:

- `Missing`

  There is no such file or folder.
- `Denied`

  The user may not do this.
- `Failed(reason String)`

  The server did not do it, for the reason given. Many servers only say
  that it failed, as when a folder is not empty or a file exists.
- `Unknown`

  The server does not know how to do this.
- `TooLarge`

  The file is larger than allowed.
- `Here(reason String)`

  The file on this side could not be read or written, for the reason given.
- `Damaged`

  The server does not speak SFTP as it should.
- `Lost(reason String)`

  The session is over, for the reason given.

#### `Way`

Tells what a file is opened for.

```foundation
enum Way
```

Variants:

- `Read`

  It is read, and must exist.
- `Write`

  It is written. It is made when it does not exist, and what it holds
  stays.
- `Replace`

  It is written and has nothing in it at first. It is made when it does not
  exist.
- `Create`

  It is written, and must not exist yet.
- `Append`

  All that is written comes at its end, wherever it should go. It is made
  when it does not exist.
- `Both`

  It is read and written, and must exist.

### Functions

#### `Open`

Begins a session on a connection.

```foundation
fn Open(connection Handle) Task<Result<own Client, Error>>
```

#### `Reason`

Returns an error in words.

```foundation
fn Reason(error Error) String
```
