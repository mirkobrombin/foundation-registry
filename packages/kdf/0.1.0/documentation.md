# Foundation API Reference

## Package `kdf`

### Enums

#### `Digest`

Names the digest that keys are made with.

```foundation
enum Digest
```

Variants:

- `SHA1`

  SHA-1, for old files and protocols only.
- `SHA256`

  SHA-256.
- `SHA384`

  SHA-384.
- `SHA512`

  SHA-512.

### Functions

#### `Expand`

Makes a key of any size for one use from the result of `Extract`. `info`
tells what the key is for. This is the second step of HKDF. It gives at
most 255 times the bytes of the digest, and panics when asked for more.

```foundation
fn Expand(digest Digest, key Octets, info Octets, size usize) Octets
```

#### `Extract`

Gathers what is secret in some material, such as the result of a key
exchange, into one key. This is the first step of HKDF, RFC 5869. The salt
may be empty.

```foundation
fn Extract(digest Digest, salt Octets, material Octets) Octets
```

#### `FromPassword`

Makes a key from a password with PBKDF2 of RFC 8018. More rounds make it
slower to guess the password. To store passwords take the package
`password` instead, whose methods also need memory.

```foundation
fn FromPassword(digest Digest, password Octets, salt Octets, rounds u64, size usize) Octets
```

#### `FromSecret`

Makes a key for one use from secret material, with both steps of HKDF.

```foundation
fn FromSecret(digest Digest, material Octets, salt Octets, info Octets, size usize) Octets
```

#### `Hmac`

Returns the message authentication code of some data under a key.

```foundation
fn Hmac(digest Digest, key Octets, data Octets) Octets
```

#### `Size`

Returns the bytes a digest gives.

```foundation
fn Size(digest Digest) usize
```

#### `Sum`

Returns the digest of some data.

```foundation
fn Sum(digest Digest, data Octets) Octets
```
