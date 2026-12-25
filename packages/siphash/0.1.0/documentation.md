# Foundation API Reference

## Package `siphash`

### Types

#### `Key`

A secret of 16 bytes. Draw a new one when the program starts.

```foundation
struct Key
```

Fields:

- `First u64`

  Holds the first eight bytes, the lowest first.
- `Second u64`

  Holds the last eight bytes.

### Functions

#### `KeyOf`

Reads a key from its 16 bytes.

```foundation
fn KeyOf(value Octets) Option<Key>
```

#### `Sum`

Returns the 8 bytes of SipHash-2-4, the usual one, as a number.

```foundation
fn Sum(key Key, data Octets) u64
```

#### `SumFast`

Returns SipHash-1-3, which is faster and strong enough for tables in memory.

```foundation
fn SumFast(key Key, data Octets) u64
```

#### `SumText`

Returns SipHash-2-4 of a text.

```foundation
fn SumText(key Key, data String) u64
```

#### `SumWide`

Returns the 16 bytes of the wide form of SipHash-2-4, for codes that should
never meet by chance.

```foundation
fn SumWide(key Key, data Octets) Octets
```
