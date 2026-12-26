# Foundation API Reference

## Package `glob`

### Types

#### `Pattern`

A pattern for paths, ready to match any number of them.

A question mark stands for one character and a star for any number of them,
but never for a stroke. Two stars that are a whole part of the path stand
for any number of folders. Brackets stand for one character out of a set
such as `[a-z_]`, or out of all others with `[!a-z_]`. Braces hold parts to
choose from, such as `{jpg,png}`. A backslash takes the special meaning
from what follows.

```foundation
struct Pattern
```

Fields:

- `Source String`

  Holds the pattern as it was written.

##### Methods

###### `Copy`

Returns the same pattern again.

```foundation
fn Copy(self) Pattern
```

###### `Matches`

Tells whether the pattern stands for a whole path. The time is bounded
by the length of the path times that of the pattern.

```foundation
fn Matches(self, path String) bool
```

#### `Set`

Several patterns that choose paths together.

```foundation
struct Set
```

##### Methods

###### `Add`

Adds a pattern. One that starts with an exclamation mark takes paths out
that those before it let in. The error tells what is wrong with it.

```foundation
fn Add(&self, pattern String) Result<void, String>
```

###### `Matches`

Tells whether the last pattern that stands for the path lets it in.

```foundation
fn Matches(self, path String) bool
```

### Functions

#### `Escape`

Puts backslashes before all that has a special meaning, so that the pattern
stands for the text itself.

```foundation
fn Escape(value String) String
```

#### `Files`

Returns the files below a folder whose paths match, in order. The paths
start at the folder and use strokes on every system. Folders that cannot
hold a match are not read. Links count as files and are not followed. The
error names a folder that cannot be read.

```foundation
fn Files(folder String, pattern Pattern) Result<Vec<String>, String>
```

#### `Folders`

Returns the folders below a folder whose paths match, in order, as `Files`
does.

```foundation
fn Folders(folder String, pattern Pattern) Result<Vec<String>, String>
```

#### `Matches`

Tells whether a pattern stands for a path. Use `Parse` for one that is
needed more than once. A pattern with a mistake stands for nothing.

```foundation
fn Matches(pattern String, path String) bool
```

#### `NewSet`

Returns a set that lets nothing in.

```foundation
fn NewSet() Set
```

#### `Parse`

Reads a pattern. The error tells what is wrong with it.

```foundation
fn Parse(pattern String) Result<Pattern, String>
```
