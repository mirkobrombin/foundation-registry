# Foundation API Reference

## Package `gofiles`

### Types

#### `Temporary`

A file made by CreateTemporary: where it is and its open descriptor.

```foundation
struct Temporary
```

Fields:

- `Path String`

  Holds the path of the file.
- `Descriptor i32`

  Holds the descriptor, open to read and write.

### Functions

#### `CreateTemporary`

Makes a new file with mode 0600 in a directory, named with a prefix and
a random number, open to read and write, as Go's os.CreateTemp does
with a pattern without `*`. A failure is worded as Go words it.

```foundation
fn CreateTemporary(directory String, prefix String) Result<Temporary, String>
```

#### `EnvironmentWith`

Returns the environment of this program with one more entry at its
end, as Go's append(os.Environ(), entry) does, in the form
`linux.Program.Environment` takes.

```foundation
fn EnvironmentWith(entry String) String
```

#### `EnvironmentWithout`

Returns the environment of this program without the variables named,
separated by spaces, in the form `linux.Program.Environment` takes.

```foundation
fn EnvironmentWithout(names String) String
```

#### `MakeAll`

Makes a directory and its missing parents with a mode, as Go's
os.MkdirAll does, and words a failure as it does.

```foundation
fn MakeAll(path String, mode u32) Result<void, String>
```

#### `MakeTemporaryDirectory`

Makes a new directory with mode 0700 inside a parent, named with a
prefix and a random number, as Go's os.MkdirTemp does with a pattern
without `*`, and returns its path. A failure is worded as Go words it.

```foundation
fn MakeTemporaryDirectory(parent String, prefix String) Result<String, String>
```

#### `PathFailure`

Words a failed operation on a path as Go's *os.PathError does:
`open /etc/x: permission denied`.

```foundation
fn PathFailure(operation String, path String, error Error) String
```

#### `ReadNames`

Lists the names in a directory sorted, as Go's os.ReadDir does, or
nothing when it cannot be read.

```foundation
fn ReadNames(directory String) Option<List>
```

#### `SortedNames`

Lists the names in a directory sorted, as Go's os.ReadDir does; an
empty list when it cannot be read.

```foundation
fn SortedNames(directory String) List
```

#### `WriteAll`

Writes all of a content to a descriptor, as Go's (*os.File).Write
does, naming the file `name` when it fails.

```foundation
fn WriteAll(descriptor i32, name String, content Bytes) Result<void, String>
```

#### `WriteFileMode`

Writes a file anew with a mode for a new file, as Go's os.WriteFile
does.

```foundation
fn WriteFileMode(path String, data Bytes, mode u32) Result<void, String>
```

#### `WriteReplacing`

Replaces a file the safe way, as Go's os.CreateTemp, Write, Sync,
Close and Rename do: a new file in a directory, named with a prefix
and a random number, mode 0600, synced, renamed over the path, then
the directory synced. The new file is removed when anything fails.

```foundation
fn WriteReplacing(directory String, prefix String, path String, content Bytes) Result<void, String>
```
