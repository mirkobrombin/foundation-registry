# Foundation API Reference

## Package `crypto`

### Types

#### `Ed25519Key`

Holds an Ed25519 key (RFC 8032): the 32-byte seed it is made from and
its 32-byte public key.

```foundation
struct Ed25519Key
```

Fields:

- `Seed own Bytes`

  Holds the seed, the private part.
- `Public own Bytes`

  Holds the public key.

##### Methods

###### `Sign`

Signs a message and returns the 64-byte signature.

```foundation
fn Sign(self, message Bytes) Result<own Bytes, Error>
```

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

#### `X25519Key`

Holds an X25519 key (RFC 7748): the 32-byte private scalar and its
32-byte public key.

```foundation
struct X25519Key
```

Fields:

- `Private own Bytes`

  Holds the private scalar.
- `Public own Bytes`

  Holds the public key.

##### Methods

###### `Agree`

Agrees on a 32-byte secret with the holder of another public key.
A key of another size, or one of low order that gives the all-zero
secret, is `.Invalid`.

```foundation
fn Agree(self, public Bytes) Result<own Bytes, Error>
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

#### `CryptCTR`

Encrypts or decrypts any number of bytes with AES in counter mode: the
keystream is the encryption of `iv`, then of `iv` plus one as a 128-bit
big-endian number, and so on. The key has 16, 24 or 32 bytes; the IV 16.

```foundation
fn CryptCTR(key Bytes, iv Bytes, data Bytes) Result<own Bytes, Error>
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

#### `Ed25519KeyOf`

Rebuilds an Ed25519 key from its 32-byte seed.

```foundation
fn Ed25519KeyOf(seed Bytes) Result<own Ed25519Key, Error>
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

#### `HmacSha1`

Returns HMAC-SHA1 of `data` under `key` (RFC 2104), 20 bytes. SHA-1 is
broken for signatures but HMAC-SHA1 is still sound, and protocols such
as STUN and SRTP require it.

```foundation
fn HmacSha1(key Bytes, data Bytes) Result<own Bytes, Error>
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

#### `Md5`

Returns the MD5 digest of `data`, 16 bytes. Only for protocols and
devices that name it, such as modem unlock challenges; never for
signatures or passwords.

```foundation
fn Md5(data Bytes) Result<own Bytes, Error>
```

#### `NewEd25519Key`

Makes a new Ed25519 key from the random source of the system.

```foundation
fn NewEd25519Key() Result<own Ed25519Key, Error>
```

#### `NewP256Key`

Makes a new P-256 key from the random source of the system.

```foundation
fn NewP256Key() Result<own P256Key, Error>
```

#### `NewX25519Key`

Makes a new X25519 key from the random source of the system.

```foundation
fn NewX25519Key() Result<own X25519Key, Error>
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

#### `OpenGCM`

Checks and decrypts what `SealGCM` made; `.Refused` when it was changed.

```foundation
fn OpenGCM(key Bytes, nonce Bytes, sealed Bytes, extra Bytes) Result<own Bytes, Error>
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

#### `SealGCM`

Encrypts and authenticates with AES-GCM and a 12-byte nonce: AES-128
with a 16-byte key, AES-256 with a 32-byte one. Returns the ciphertext
followed by the 16-byte tag. A nonce must never be used twice with the
same key.

```foundation
fn SealGCM(key Bytes, nonce Bytes, plain Bytes, extra Bytes) Result<own Bytes, Error>
```

#### `SealX`

Seals like `Seal` with XChaCha20-Poly1305, whose 24-byte nonce can be
drawn at random.

```foundation
fn SealX(key Bytes, nonce Bytes, plain Bytes, extra Bytes) Result<own Bytes, Error>
```

#### `Sha1`

Returns the SHA-1 digest of `data`, 20 bytes. Only for protocols that
name it, such as the WebSocket handshake; never for signatures.

```foundation
fn Sha1(data Bytes) Result<own Bytes, Error>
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

#### `VerifyEd25519`

Reports whether a 64-byte signature over a message was made by the key
whose 32-byte public key is given. A key or signature of another size
never matches.

```foundation
fn VerifyEd25519(public Bytes, message Bytes, signature Bytes) bool
```

#### `VerifyP256`

Checks an ECDSA signature, r then s of 32 bytes each, over a digest.

```foundation
fn VerifyP256(point Bytes, digest Bytes, signature Bytes) bool
```

#### `X25519KeyOf`

Rebuilds an X25519 key from its 32-byte private scalar.

```foundation
fn X25519KeyOf(secret Bytes) Result<own X25519Key, Error>
```
