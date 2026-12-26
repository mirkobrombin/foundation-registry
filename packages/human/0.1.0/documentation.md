# Foundation API Reference

## Package `human`

### Enums

#### `Error`

Tells why a text cannot be read.

```foundation
enum Error
```

Variants:

- `Empty`

  There is nothing in the text.
- `Number`

  Something else stands where a number has to be.
- `Unit`

  A number has no unit, or one that nobody knows.
- `TooLarge`

  The value does not fit.

### Functions

#### `About`

Tells roughly how long a duration is, such as `2 hours`. It leaves the sign
away.

```foundation
fn About(value Duration) String
```

#### `Counted`

Writes a number with the word for one or for many: `1 file`, `3 files`.

```foundation
fn Counted(count u64, one String, many String) String
```

#### `DecimalSize`

Writes a number of bytes in steps of 1000, such as `1.6 GB`, as disks and
networks are sold.

```foundation
fn DecimalSize(count u64) String
```

#### `Duration`

Writes a duration without losing anything, such as `1d 2h 30m` or
`1s 250ms`. `ReadDuration` reads it back.

```foundation
fn Duration(value Duration) String
```

#### `Grouped`

Writes a number with a mark between each three digits: `1,234,567`.

```foundation
fn Grouped(value u64, mark String) String
```

#### `Listed`

Joins words as in a sentence: `a`, `a and b`, `a, b and c`. The last two are
joined with the word that is given, such as `and` or `or`.

```foundation
fn Listed(words [String], last String) String
```

#### `Ordinal`

Writes the place in an order: `1st`, `2nd`, `3rd`, `11th`.

```foundation
fn Ordinal(value u64) String
```

#### `ReadDuration`

Reads a duration such as `1h 30m`, `2 days`, `1.5 hours` or `-250ms`. Its
parts may stand in any order and are added up.

```foundation
fn ReadDuration(value String) Result<Duration, Error>
```

#### `ReadSize`

Reads a number of bytes such as `512`, `10 MB` or `1.5 GiB`. The units with
an `i` count in steps of 1024 and the others in steps of 1000. Capitals make
no difference.

```foundation
fn ReadSize(value String) Result<u64, Error>
```

#### `Reason`

Describes an error in words.

```foundation
fn Reason(from Error) String
```

#### `Short`

Shortens a large number to one like `1.2K`, `3.4M` or `5B`.

```foundation
fn Short(count u64) String
```

#### `Since`

Tells how far a moment is from another one, usually from now: `2 hours ago`,
`in 3 days` or `just now`.

```foundation
fn Since(moment Instant, now Instant) String
```

#### `Size`

Writes a number of bytes in steps of 1024, such as `1.5 GiB`.

```foundation
fn Size(count u64) String
```
