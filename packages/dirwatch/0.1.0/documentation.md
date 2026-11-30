# Foundation API Reference

## Package `dirwatch`

### Types

#### `Watch`

Follows the files of a directory for a program that waits on many
things in one loop. It tells when to look at them again: when one of
the named files is written, replaced or removed, when the kernel lost
track of what happened, and when the directory itself goes away or
comes back. A directory that is missing is waited for.

Give `Descriptor` to the loop's poller and call `Readable` when it is
ready; wait at most `Deadline` and call `Due` when it passes. The
descriptor changes when the directory goes away or comes back, so read
it again after each call.

```foundation
struct Watch
```

##### Methods

###### `Close`

Stops following the directory.

```foundation
fn Close(&self) void
```

###### `Deadline`

Returns how many milliseconds the loop may wait before calling
`Due`, or -1 when it may wait without limit.

```foundation
fn Deadline(self) i64
```

###### `Descriptor`

Returns the descriptor to wait on, or -1 while there is none.

```foundation
fn Descriptor(self) i32
```

###### `Due`

Tries again after the directory could not be followed. Reports
whether to look at the files.

```foundation
fn Due(&self) bool
```

###### `Readable`

Reads what the descriptor holds. Reports whether to look at the
files.

```foundation
fn Readable(&self) bool
```

###### `Start`

Starts following the directory. Reports whether to look at the
files: always once the directory is followed, since a change may
have come before.

```foundation
fn Start(&self) bool
```

### Functions

#### `Directory`

Prepares to follow every file of a directory. Call `Start` to begin.

```foundation
fn Directory(directory String) own Watch
```

#### `Files`

Prepares to follow some files of a directory, named with a space
between them. Call `Start` to begin.

```foundation
fn Files(directory String, names String) own Watch
```
