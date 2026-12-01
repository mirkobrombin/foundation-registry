# Foundation API Reference

## Package `recoverycode`

### Enums

#### `Error`

Tells why a code could not be made.

```foundation
enum Error
```

Variants:

- `Failed`

  The random source of the system failed.

### Functions

#### `Describe`

Says in words what went wrong.

```foundation
fn Describe(error Error) String
```

#### `New`

Makes a recovery code: 16 random bytes in Crockford base32, in groups
of five characters joined by dashes.

```foundation
fn New() Result<String, Error>
```

#### `Normalize`

Turns a typed recovery code into the bytes it stands for: letters in
upper case, spaces and dashes dropped, O read as 0 and I and L as 1, in
groups of five. A character beyond ASCII counts as the low byte of its
code point, so a code typed with a stray accent still derives a key,
only not the right one.

```foundation
fn Normalize(code String) own Bytes
```

#### `Of`

Writes bytes as a recovery code, the way `New` does. Bits left over at
the end that do not fill a character are dropped.

```foundation
fn Of(raw Bytes) String
```
