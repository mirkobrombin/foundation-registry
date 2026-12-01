# Foundation API Reference

## Package `crypto`

### Types

#### `P256Key`

Holds a key of the NIST P-256 curve: the private scalar, 32 big-endian
bytes, and its public point, 65 bytes in uncompressed form.

```foundation
struct P256Key
```

Fields:

- `Scalar own Bytes`

  Holds the private scalar.
- `Point own Bytes`

  Holds the public point: the byte 4, then x, then y.

##### Methods

###### `Agree`

Agrees on a secret with the holder of another public point (ECDH)
and returns the x coordinate of the shared point.

```foundation
fn Agree(self, point Bytes) Result<own Bytes, Error>
```

###### `Coordinates`

Returns the x and then the y coordinate of the public point, 64
bytes without the leading form byte.

```foundation
fn Coordinates(self) Result<own Bytes, Error>
```

###### `Sign`

Signs a digest with ECDSA and returns r then s, 32 bytes each. A
digest longer than 32 bytes counts by its leftmost 32.

```foundation
fn Sign(self, digest Bytes) Result<own Bytes, Error>
```

### Enums

#### `Error`

Tells why an operation failed.

```foundation
enum Error
```

Variants:

- `Invalid`

  An input has the wrong size or shape.
- `Refused`

  Authentication failed: the data or the tag was changed, or the key
  is not the one it was sealed with.
- `Failed`

  The library could not do the operation.

### Functions

#### `Argon2id`

Derives `size` bytes from a secret with Argon2id (RFC 9106): `passes`
over `memory` KiB in `lanes` lanes. The salt needs at least 8 bytes.

```foundation
fn Argon2id(secret Bytes, salt Bytes, passes u32, memory u32, lanes u32, size u64) Result<own Bytes, Error>
```

#### `DecryptCBC`

Decrypts what `EncryptCBC` made.

```foundation
fn DecryptCBC(key Bytes, iv Bytes, data Bytes) Result<own Bytes, Error>
```

#### `Describe`

Says in words what went wrong.

```foundation
fn Describe(error Error) String
```

#### `EncryptCBC`

Encrypts whole 16-byte blocks with AES in CBC mode, without padding.
The key has 16, 24 or 32 bytes; the IV 16.

```foundation
fn EncryptCBC(key Bytes, iv Bytes, plain Bytes) Result<own Bytes, Error>
```

#### `Hkdf`

Derives `size` bytes from a secret with HKDF over SHA-256 (RFC 5869).
An empty salt stands for 32 zero bytes. At most 8160 bytes can be
derived.

```foundation
fn Hkdf(secret Bytes, salt Bytes, info Bytes, size u64) Result<own Bytes, Error>
```

#### `KeySize`

Holds the sizes of ChaCha20-Poly1305: the key, the nonces and the tag.

```foundation
fn KeySize() u64
```

#### `MarshalP256Key`

Writes a P-256 key as an EC private key of RFC 5915 (SEC 1), the form
Go's x509.MarshalECPrivateKey writes: version 1, the scalar, the curve
and the public point.

```foundation
fn MarshalP256Key(key P256Key) Result<own Bytes, Error>
```

#### `NewP256Key`

Makes a new P-256 key from the random source of the system.

```foundation
fn NewP256Key() Result<own P256Key, Error>
```

#### `NonceSize`

Returns the size of the nonce of `Seal` and `Open`.

```foundation
fn NonceSize() u64
```

#### `NonceSizeX`

Returns the size of the nonce of `SealX` and `OpenX`.

```foundation
fn NonceSizeX() u64
```

#### `Open`

Checks and decrypts what `Seal` made; `.Refused` when it was changed.

```foundation
fn Open(key Bytes, nonce Bytes, sealed Bytes, extra Bytes) Result<own Bytes, Error>
```

#### `OpenX`

Opens what `SealX` made.

```foundation
fn OpenX(key Bytes, nonce Bytes, sealed Bytes, extra Bytes) Result<own Bytes, Error>
```

#### `Overhead`

Returns how many bytes sealing adds: the authentication tag.

```foundation
fn Overhead() u64
```

#### `P256KeyOf`

Rebuilds a P-256 key from its private scalar, refusing zero and values
not below the order of the curve.

```foundation
fn P256KeyOf(scalar Bytes) Result<own P256Key, Error>
```

#### `ParseP256Key`

Reads a P-256 key written as an EC private key of RFC 5915, as Go's
x509.ParseECPrivateKey does: the public point written in it is not
trusted but computed again, and bytes after the key are ignored. The
error reads as Go's, without the detail of an ASN.1 error.

```foundation
fn ParseP256Key(encoded Bytes) Result<own P256Key, String>
```

#### `Random`

Returns bytes from the random source of the operating system.

```foundation
fn Random(size u64) Result<own Bytes, Error>
```

#### `Seal`

Encrypts and authenticates with ChaCha20-Poly1305 (RFC 8439): returns
the ciphertext followed by the tag. `extra` is authenticated but not
encrypted. A nonce must never be used twice with the same key.

```foundation
fn Seal(key Bytes, nonce Bytes, plain Bytes, extra Bytes) Result<own Bytes, Error>
```

#### `SealX`

Seals like `Seal` with XChaCha20-Poly1305, whose 24-byte nonce can be
drawn at random.

```foundation
fn SealX(key Bytes, nonce Bytes, plain Bytes, extra Bytes) Result<own Bytes, Error>
```

#### `SignatureDER`

Writes an ECDSA signature given as r then s, 32 bytes each, in the
ASN.1 form of RFC 3279: a SEQUENCE of two INTEGERs.

```foundation
fn SignatureDER(signature Bytes) Result<own Bytes, Error>
```

#### `SignatureParts`

Reads an ECDSA signature in the form `SignatureDER` writes back into r
then s, 32 bytes each.

```foundation
fn SignatureParts(encoded Bytes) Result<own Bytes, Error>
```

#### `ValidP256Point`

Reports whether bytes are an uncompressed point of P-256: the byte 4,
then x and y, on the curve.

```foundation
fn ValidP256Point(point Bytes) bool
```

#### `VerifyP256`

Checks an ECDSA signature, r then s of 32 bytes each, over a digest.

```foundation
fn VerifyP256(point Bytes, digest Bytes, signature Bytes) bool
```
