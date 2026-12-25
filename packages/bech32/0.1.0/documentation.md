# Foundation API Reference

## Package `bech32`

### Types

#### `Decoded`

What a text holds.

```foundation
struct Decoded
```

Fields:

- `Prefix String`

  Holds the part before the last `1`, in small letters.
- `Fives Octets`

  Holds the data, one number from 0 to 31 in each byte.
- `Form Form`

  Holds the form of the text.

##### Methods

###### `Bytes`

Returns the data as whole bytes, or nothing when bits are left over.

```foundation
fn Bytes(self) Option<Octets>
```

### Enums

#### `Form`

Tells the two forms apart, which differ only in their check.

```foundation
enum Form
```

Variants:

- `Bech32`

  The first form, of BIP 173.
- `Bech32m`

  The later form, of BIP 350, which finds letters that are missing.

### Functions

#### `Decode`

Reads a text of at most 90 characters, as addresses are. In longer ones the
check does not find every mistake.

```foundation
fn Decode(value String) Result<Decoded, String>
```

#### `DecodeLong`

Reads a text of any length.

```foundation
fn DecodeLong(value String) Result<Decoded, String>
```

#### `Encode`

Writes bytes with a prefix in small letters, such as `age`.

```foundation
fn Encode(prefix String, data Octets, form Form) Result<String, String>
```

#### `EncodeFives`

Writes numbers from 0 to 31 with a prefix. Addresses of Bitcoin start with
a number of their own before the bytes.

```foundation
fn EncodeFives(prefix String, fives Octets, form Form) Result<String, String>
```

#### `ToBytes`

Joins numbers from 0 to 31 to bytes. Returns nothing when a whole number is
left over, or when the bits left over are not zero.

```foundation
fn ToBytes(fives Octets) Option<Octets>
```

#### `ToFives`

Splits bytes into numbers from 0 to 31, and fills the last one with zeros.

```foundation
fn ToFives(data Octets) Octets
```
