# Foundation API Reference

## Package `basex`

### Enums

#### `Alphabet`

Names a way to write bytes as letters.

```foundation
enum Alphabet
```

Variants:

- `Base16`

  Digits and `a` to `f`. Both cases are read.
- `Base32`

  `A` to `Z` and `2` to `7`, filled up with `=`. Both cases are read.
- `Base32Hex`

  `0` to `9` and `A` to `V`, filled up with `=`, which keeps the order of
  the bytes. Both cases are read.
- `Crockford`

  The letters of Douglas Crockford, without `I`, `L`, `O` and `U`. They
  are read as the digits they look like, and dashes are skipped.
- `Base58`

  The letters of Bitcoin, without `0`, `I`, `O` and `l`. This takes time
  with the square of the size, so it suits keys, not files.
- `Base64`

  `A` to `Z`, `a` to `z`, digits, `+` and `/`, filled up with `=`.
- `Base64URL`

  As `Base64`, with `-` and `_`, and not filled up. This suits addresses
  and file names.
- `Ascii85`

  The 85 letters of Adobe, with `z` for four zeros.
- `Z85`

  The 85 letters of ZeroMQ. The size must be a multiple of four.

### Functions

#### `Decode`

Reads letters back into bytes. Returns nothing when there is another
letter, a size that cannot be, or a last letter with bits that belong to no
byte, so that no two texts give the same bytes. What fills a text up may be
missing, but not be there in part.

```foundation
fn Decode(value String, alphabet Alphabet) Option<Octets>
```

#### `Encode`

Writes bytes as letters. Only `Z85` can refuse them, by returning an empty
text when their size is no multiple of four.

```foundation
fn Encode(data Octets, alphabet Alphabet) String
```
