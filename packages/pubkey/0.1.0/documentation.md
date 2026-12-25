# Foundation API Reference

## Package `pubkey`

### Types

#### `Numbers`

The numbers of a public key of RSA, without zeros at the start.

```foundation
struct Numbers
```

Fields:

- `Modulus Octets`

  Holds the modulus.
- `Exponent Octets`

  Holds the exponent, which is mostly 65537.

#### `Point`

The place of a public key on its curve. Both parts are as long as the curve
asks for.

```foundation
struct Point
```

Fields:

- `X Octets`

  Holds the first coordinate.
- `Y Octets`

  Holds the second coordinate. Ed25519 has none.

#### `PrivateKey`

A whole key. Keep it secret.

```foundation
struct PrivateKey
```

##### Methods

###### `Agree`

Agrees on a secret with the holder of another key of the same curve, with
ECDH. Derive keys from it, and do not use it as one.

```foundation
fn Agree(self, other PublicKey) Result<Octets, String>
```

###### `Copy`

Returns the same key again.

```foundation
fn Copy(self) PrivateKey
```

###### `DER`

Returns the key as a `PrivateKeyInfo` in DER, which is PKCS #8.

```foundation
fn DER(self) Octets
```

###### `Decrypt`

Decrypts what `Encrypt` made, with the same hash and label.

```foundation
fn Decrypt(self, hash Hash, data Octets, label Octets) Result<Octets, String>
```

###### `Kind`

Returns the kind of the key.

```foundation
fn Kind(self) Kind
```

###### `LockedPEM`

Writes the key as an `ENCRYPTED PRIVATE KEY` in PEM, which opens only
with a password.

```foundation
fn LockedPEM(self, password String) Result<String, String>
```

###### `PEM`

Writes the key as a `PRIVATE KEY` in PEM.

```foundation
fn PEM(self) String
```

###### `Public`

Returns the public half.

```foundation
fn Public(self) PublicKey
```

###### `Secret`

Returns the secret number of a key on a curve, or the seed of Ed25519, or
nothing for RSA.

```foundation
fn Secret(self) Option<Octets>
```

###### `Sign`

Signs some bytes. The scheme must fit the kind of the key. Signatures of
curves are in DER, and `ToFixed` changes them.

```foundation
fn Sign(self, scheme Scheme, data Octets) Result<Octets, String>
```

#### `PublicKey`

The public half of a key, which anybody may have.

```foundation
struct PublicKey
```

Fields:

- `Kind Kind`

  Holds the kind.
- `Bits u64`

  Holds the size in bits.

##### Methods

###### `Copy`

Returns the same key again.

```foundation
fn Copy(self) PublicKey
```

###### `DER`

Returns the key as a `SubjectPublicKeyInfo` in DER.

```foundation
fn DER(self) Octets
```

###### `Encrypt`

Encrypts a few bytes, such as a key for AES, with OAEP. Only RSA can. The
label is often empty.

```foundation
fn Encrypt(self, hash Hash, data Octets, label Octets) Result<Octets, String>
```

###### `Equal`

Tells whether both are the same key.

```foundation
fn Equal(self, other PublicKey) bool
```

###### `Numbers`

Returns the numbers of a key of RSA, as a JSON Web Key holds them, or
nothing for another kind.

```foundation
fn Numbers(self) Option<Numbers>
```

###### `PEM`

Writes the key as a `PUBLIC KEY` in PEM.

```foundation
fn PEM(self) String
```

###### `Point`

Returns the place of a key on its curve, or nothing for RSA.

```foundation
fn Point(self) Option<Point>
```

###### `Verify`

Tells whether a signature of some bytes was made with the other half.
Those of curves are in DER, as `FromFixed` makes them.

```foundation
fn Verify(self, scheme Scheme, data Octets, signature Octets) bool
```

###### `VerifyOld`

Checks a signature with SHA-1, which nobody should trust any more. It is
here for old files only.

```foundation
fn VerifyOld(self, data Octets, signature Octets) bool
```

### Enums

#### `Hash`

The hashes of encryption with OAEP.

```foundation
enum Hash
```

Variants:

- `SHA1`

  SHA-1, which is still safe here and what many old programs want.
- `SHA256`

  SHA-256.
- `SHA384`

  SHA-384.
- `SHA512`

  SHA-512.

#### `Kind`

The kinds of keys.

```foundation
enum Kind
```

Variants:

- `RSA`

  RSA, with 1024 to 16384 bits.
- `P256`

  The curve P-256, called prime256v1 and secp256r1 too.
- `P384`

  The curve P-384.
- `P521`

  The curve P-521.
- `K256`

  The curve secp256k1.
- `Ed25519`

  Ed25519.

#### `Scheme`

The ways to sign. Each fits one kind of key: the first six RSA, the next
three the curves.

```foundation
enum Scheme
```

Variants:

- `RSA256`

  RSA with the padding of PKCS #1 v1.5, and SHA-256.
- `RSA384`

  The same with SHA-384.
- `RSA512`

  The same with SHA-512.
- `PSS256`

  RSA with PSS padding and SHA-256, with a salt as long as the hash.
- `PSS384`

  The same with SHA-384.
- `PSS512`

  The same with SHA-512.
- `ECDSA256`

  ECDSA with SHA-256.
- `ECDSA384`

  ECDSA with SHA-384.
- `ECDSA512`

  ECDSA with SHA-512.
- `EdDSA`

  Ed25519, which has a hash of its own.

### Functions

#### `FromFixed`

Changes a signature of a curve from its two numbers to DER.

```foundation
fn FromFixed(kind Kind, signature Octets) Option<Octets>
```

#### `FromNumbers`

Makes a public key of RSA of its numbers.

```foundation
fn FromNumbers(numbers Numbers) Result<PublicKey, String>
```

#### `FromPoint`

Makes a public key of its place on a curve. Refuses a place that is not on
it.

```foundation
fn FromPoint(kind Kind, point Point) Result<PublicKey, String>
```

#### `FromSecret`

Makes a private key of its secret number, or of the seed of Ed25519.

```foundation
fn FromSecret(kind Kind, secret Octets) Result<PrivateKey, String>
```

#### `NewKey`

Makes a new key. One of RSA gets 3072 bits.

```foundation
fn NewKey(kind Kind) Result<PrivateKey, String>
```

#### `NewRSAKey`

Makes a new key of RSA with another size, 2048 bits at least.

```foundation
fn NewRSAKey(bits u32) Result<PrivateKey, String>
```

#### `ParseLocked`

Reads a private key in PEM that needs a password.

```foundation
fn ParseLocked(source String, password String) Result<PrivateKey, String>
```

#### `ParsePrivate`

Reads the first private key of a text in PEM.

```foundation
fn ParsePrivate(source String) Result<PrivateKey, String>
```

#### `ParsePublic`

Reads the first public key of a text in PEM.

```foundation
fn ParsePublic(source String) Result<PublicKey, String>
```

#### `ReadPrivate`

Reads a private key in DER: PKCS #8, or the older forms of RSA and curves.
Refuses one whose parts do not belong together.

```foundation
fn ReadPrivate(der Octets) Result<PrivateKey, String>
```

#### `ReadPublic`

Reads a public key in DER: a `SubjectPublicKeyInfo`, or the older form of
RSA.

```foundation
fn ReadPublic(der Octets) Result<PublicKey, String>
```

#### `ToFixed`

Changes a signature of a curve from DER to its two numbers side by side, as
JSON Web Signatures and many devices want it.

```foundation
fn ToFixed(kind Kind, signature Octets) Option<Octets>
```
