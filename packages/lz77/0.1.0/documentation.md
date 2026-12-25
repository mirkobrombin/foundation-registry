# Foundation API Reference

## Package `lz77`

### Types

#### `Effort`

How much to look for.

```foundation
struct Effort
```

Fields:

- `Reach usize`

  How far back a repeat may start.
- `Tries i32`

  How many places are tried for each repeat. With one there is no list of
  places, which is much faster.
- `IsLazy bool`

  Whether a longer repeat that starts up to two bytes later is taken
  instead.

#### `Finder`

Finds bytes that were there before. It remembers each place by its four
first bytes.

```foundation
struct Finder
```

##### Methods

###### `Find`

Finds the longest repeat of four bytes or more that starts at a place
and goes no further than `end`, and remembers the place. There must be
four bytes after it.

```foundation
fn Find(&self, data Octets, at usize, end usize) Repeat
```

###### `Note`

Remembers a place, which must have four bytes after it.

```foundation
fn Note(&self, data Octets, at usize) void
```

#### `Parser`

Divides data into loose bytes and repeats.

```foundation
struct Parser
```

##### Methods

###### `Learn`

Remembers bytes without returning anything, such as those of a
dictionary. `end` is the end of the data.

```foundation
fn Learn(&self, data Octets, from usize, to usize, end usize) void
```

###### `Parse`

Goes over the bytes from one place to another. Bytes before them that
the parser has seen, by this or by `Learn`, may be repeated. The
distance of the last repeat is preferred, for most formats write it in
few bits.

```foundation
fn Parse(&self, data Octets, from usize, end usize) Steps
```

#### `Repeat`

Bytes that stand again some distance later.

```foundation
struct Repeat
```

Fields:

- `Size usize`

  How many bytes there are, or zero when nothing was found.
- `Distance usize`

  How far back they are.

#### `Steps`

Data as loose bytes and repeats in turn.

```foundation
struct Steps
```

Fields:

- `Loose Words`

  Holds how many loose bytes stand before each repeat.
- `Sizes Words`

  Holds how many bytes each repeat has.
- `Distances Words`

  Holds how far back each repeat is.
- `Rest usize`

  Counts the loose bytes after the last repeat.

##### Methods

###### `Len`

Counts the repeats.

```foundation
fn Len(self) usize
```

### Functions

#### `New`

Makes an empty finder for data of some size.

```foundation
fn New(effort Effort, size usize) Finder
```

#### `NewParser`

Makes a parser for data of some size. `last` is a distance that takes almost
no bits at the start, or zero.

```foundation
fn NewParser(effort Effort, size usize, last usize) Parser
```
