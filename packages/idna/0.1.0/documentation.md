# Foundation API Reference

## Package `idna`

### Enums

#### `Fault`

Tells what is wrong with a name.

```foundation
enum Fault
```

Variants:

- `Code`

  What stands after `xn--` cannot be read, or needs no such writing.
- `Hyphens`

  Hyphens stand at the start, at the end or at the third and the fourth
  place of a part.
- `Mark`

  A part starts with a mark that belongs to a letter before it.
- `Character(code u64)`

  Names must not have this character.
- `Joiner`

  A character that is not seen stands where it changes nothing.
- `Direction`

  Letters written to the left and to the right are mixed in a way that
  shows them in another order.
- `Length`

  A part is empty or has more than 63 bytes, or the name more than 253.

#### `Purpose`

Tells what a name is for.

```foundation
enum Purpose
```

Variants:

- `Lookup`

  The name is looked up. Underlines, hyphens at all places and a point at
  the end are fine, as real names have them.
- `Registration`

  The name is to be registered, for which all rules count.

### Functions

#### `Decode`

Reads what `Encode` writes. It gives nothing when that cannot be, and for
more than 1000 signs, which no name has.

```foundation
fn Decode(value String) Option<String>
```

#### `Encode`

Writes a text with letters, digits and hyphens alone, as RFC 3492 tells.
This is what stands after `xn--` in a name.

```foundation
fn Encode(value String) String
```

#### `Reason`

Returns a fault in words.

```foundation
fn Reason(fault Fault) String
```

#### `ToASCII`

Returns a name as the net knows it, such as `xn--mnchen-3ya.de` for
`München.de`.

```foundation
fn ToASCII(name String, purpose Purpose) Result<String, Fault>
```

#### `ToUnicode`

Returns a name as people read it, such as `münchen.de`. A name that looks
like another one is no fault: show the form of `ToASCII` when that matters.

```foundation
fn ToUnicode(name String, purpose Purpose) Result<String, Fault>
```
