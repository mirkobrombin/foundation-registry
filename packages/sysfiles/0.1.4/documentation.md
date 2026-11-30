# Foundation API Reference

## Package `sysfiles`

### Types

#### `Settings`

The settings of a file of `NAME=value` lines, such as `os-release`,
`locale.conf` or `machine-info`, in the order they were read or set.

```foundation
struct Settings
```

##### Methods

###### `Get`

Returns the value of a setting, or nothing when it is not there.
The last one set under a name wins.

```foundation
fn Get(self, name String) String
```

###### `Has`

Reports whether a setting has this name.

```foundation
fn Has(self, name String) bool
```

###### `Len`

Counts the settings.

```foundation
fn Len(self) i32
```

###### `NameAt`

Returns the name of the setting at a position.

```foundation
fn NameAt(self, position i32) String
```

###### `Set`

Gives a setting a value, in place of any it had.

```foundation
fn Set(&self, name String, value String) void
```

###### `SortedNames`

Lists the names of the settings, sorted.

```foundation
fn SortedNames(self) List
```

###### `Unset`

Drops a setting.

```foundation
fn Unset(&self, name String) void
```

### Functions

#### `Base`

Returns the last component of a path.

```foundation
fn Base(path String) String
```

#### `Children`

Lists the entries of a directory, sorted, or nothing when it cannot be
read.

```foundation
fn Children(directory String) List
```

#### `ChildrenWith`

Lists the entries of a directory whose name starts with a prefix,
sorted.

```foundation
fn ChildrenWith(directory String, prefix String) List
```

#### `Directories`

Lists the directories inside a directory, sorted, in one pass over
it; nothing when it cannot be read. Symbolic links are not followed.

```foundation
fn Directories(directory String) List
```

#### `Exists`

Reports whether a path leads to something, through any links.

```foundation
fn Exists(path String) bool
```

#### `FirstLine`

Returns the first line of a file with the white space around it
dropped, or nothing when the file cannot be read.

```foundation
fn FirstLine(path String) String
```

#### `GroupID`

Returns the number of a group from its name, or the number itself
when the name is one; -1 for a group nobody knows.

```foundation
fn GroupID(name String) i64
```

#### `MakeDirectories`

Creates a directory and the ones above it that are missing.

```foundation
fn MakeDirectories(path String) bool
```

#### `NoSettings`

Creates an empty set of settings.

```foundation
fn NoSettings() Settings
```

#### `Parent`

Returns the directory a path lies in.

```foundation
fn Parent(path String) String
```

#### `ParseSettings`

Reads the settings of a text: one `NAME=value` a line, with blank
lines and lines that start with `#` passed over. `plain` keeps a
backslash inside double quotes as it is.

```foundation
fn ParseSettings(content String, plain bool) Settings
```

#### `ProgramName`

Returns the name the program was started with, the first word of its
command line as Go's `os.Args[0]` holds it, or nothing when the kernel
does not tell.

```foundation
fn ProgramName() String
```

#### `Put`

Puts a value into a file in one write, emptying the file first and
creating it when it is missing. That is how a setting of the kernel
under `/sys` or `/proc` is changed; for a file other programs read
while it changes, use `WriteAtomic`.

```foundation
fn Put(path String, value String) Result<void, String>
```

#### `ReadPlainSettings`

Reads the settings of a file whose double-quoted values keep their
backslashes.

```foundation
fn ReadPlainSettings(path String) Settings
```

#### `ReadSettings`

Reads the settings of a file; a file that cannot be read has none.

```foundation
fn ReadSettings(path String) Settings
```

#### `Remove`

Removes a file. A file that is not there is not an error.

```foundation
fn Remove(path String) Result<void, String>
```

#### `ShellQuoted`

Puts a value between double quotes, with a backslash before what a
shell would read specially: quotes, backslashes, dollars and backticks.

```foundation
fn ShellQuoted(value String) String
```

#### `Trimmed`

Returns what a small file holds with the white space around it
dropped, or nothing when the file cannot be read. It suits the files
the kernel serves under `/sys` and `/proc`.

```foundation
fn Trimmed(path String) String
```

#### `Unquoted`

Drops the quotes around a value. Inside double quotes a backslash
keeps the character after it; inside single quotes nothing is special.

```foundation
fn Unquoted(value String) String
```

#### `UserID`

Returns the number of a user from its name, or the number itself when
the name is one; -1 for a user nobody knows.

```foundation
fn UserID(name String) i64
```

#### `WriteAtomic`

Writes a file so that a reader sees either the old content or the new:
a file beside it, flushed to disk, then renamed over it. The
directories above it are created when missing.

```foundation
fn WriteAtomic(path String, content String, mode u32) Result<void, String>
```
