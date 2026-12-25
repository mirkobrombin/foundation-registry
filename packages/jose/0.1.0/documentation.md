# Foundation API Reference

## Package `jose`

### Types

#### `Claims`

What a token claims about somebody, for a while.

```foundation
struct Claims
```

Fields:

- `Issuer String`

  Holds who made the token, such as the address of a service.
- `Subject String`

  Holds whom it is about.
- `Audience Vec<String>`

  Holds the services that it is for.
- `From i64`

  Holds the second, since 1970, at which it was made.
- `Until i64`

  Holds the second at which it ends.
- `ID String`

  Holds a name of its own, to notice a token that comes twice, or nothing.

##### Methods

###### `Content`

Writes the claims as JSON, to sign them. More claims come from a map in
JSON, or from an empty text.

```foundation
fn Content(self, more String) Result<Octets, String>
```

#### `Key`

A key as JSON holds it: a secret, or one half or both halves of a pair.

```foundation
struct Key
```

Fields:

- `ID String`

  Holds the name of the key, which tokens carry as `kid`, or nothing.
- `Use String`

  Holds `sig` for a key that signs, `enc` for one that encrypts, or
  nothing.
- `Algorithm String`

  Holds the only algorithm that the key is for, or nothing.
- `Operations Vec<String>`

  Holds what the key may do, such as `verify`. It is empty when anything
  goes.

##### Methods

###### `Copy`

Returns the same key again.

```foundation
fn Copy(self) Key
```

###### `IsShared`

Tells whether the key is a secret that both sides share.

```foundation
fn IsShared(self) bool
```

###### `JSON`

Writes the key as JSON, with all that is secret. Keep it safe.

```foundation
fn JSON(self) String
```

###### `Private`

Returns the whole pair, or nothing when it is not known.

```foundation
fn Private(self) Option<PrivateKey>
```

###### `Public`

Returns the public half, or nothing for a secret.

```foundation
fn Public(self) Option<PublicKey>
```

###### `PublicJSON`

Writes the public half as JSON, or nothing for a secret.

```foundation
fn PublicJSON(self) Option<String>
```

###### `Thumbprint`

Returns the SHA-256 hash of the key as RFC 7638 has it, in Base64. It
makes a good name for a key.

```foundation
fn Thumbprint(self) String
```

#### `Keys`

Keys that belong together, such as those that a service publishes.

```foundation
struct Keys
```

##### Methods

###### `Add`

Adds a key.

```foundation
fn Add(&self, key Key) void
```

###### `Each`

Calls a function with each key.

```foundation
fn Each(self, visit fn(Key) void) void
```

###### `Find`

Returns the key with a name.

```foundation
fn Find(self, id String) Option<Key>
```

###### `Len`

Counts the keys.

```foundation
fn Len(self) usize
```

###### `PublicJSON`

Writes the public halves as JSON, to publish them. Secrets are left out.

```foundation
fn PublicJSON(self) String
```

#### `Message`

What a token holds once its signature or its encryption was checked.

```foundation
struct Message
```

Fields:

- `Content Octets`

  Holds the content.
- `KeyID String`

  Holds the name of the key that fits, or nothing.
- `Type String`

  Holds the kind of the token, such as `JWT` or `at+jwt`, or nothing.
- `Head String`

  Holds the whole head in JSON. Only its signature makes it worth reading.

#### `Rules`

What a service asks of the claims that it takes.

```foundation
struct Rules
```

Fields:

- `Issuer String`

  Holds who must have made the token, or nothing to take all.
- `Audience String`

  Holds the service that it must be for, or nothing. A token that names
  services is refused by a service that does not say its name.
- `Type String`

  Holds the kind that the token must have, such as `at+jwt`, or nothing.
- `Now i64`

  Holds the present second since 1970.
- `Leeway i64`

  Holds how many seconds the clocks may differ. 60 is usual.
- `MayLast bool`

  Lets tokens through that never end.

##### Methods

###### `Check`

Checks the claims of a token whose signature is right, and returns them.
`String("sub")` of the document tells whom they are about.

```foundation
fn Check(self, message Message) Result<Document, String>
```

### Enums

#### `Algorithm`

A way to sign, as tokens name it.

```foundation
enum Algorithm
```

Variants:

- `HS256`

  A shared secret with SHA-256.
- `HS384`

  A shared secret with SHA-384.
- `HS512`

  A shared secret with SHA-512.
- `RS256`

  RSA with the old padding and SHA-256, the most common one.
- `RS384`

  RSA with the old padding and SHA-384.
- `RS512`

  RSA with the old padding and SHA-512.
- `PS256`

  RSA with PSS and SHA-256.
- `PS384`

  RSA with PSS and SHA-384.
- `PS512`

  RSA with PSS and SHA-512.
- `ES256`

  The curve P-256 with SHA-256.
- `ES384`

  The curve P-384 with SHA-384.
- `ES512`

  The curve P-521 with SHA-512.
- `ES256K`

  The curve secp256k1 with SHA-256.
- `EdDSA`

  Ed25519.

#### `Cipher`

A way to encrypt a content.

```foundation
enum Cipher
```

Variants:

- `A128GCM`

  AES in GCM with a key of 16 bytes.
- `A256GCM`

  AES in GCM with a key of 32 bytes.
- `A128CBCHS256`

  AES in CBC with a key of 16 bytes, and a hash of SHA-256.
- `A192CBCHS384`

  AES in CBC with a key of 24 bytes, and a hash of SHA-384.
- `A256CBCHS512`

  AES in CBC with a key of 32 bytes, and a hash of SHA-512.

#### `Wrap`

A way to hand over the key that encrypts a content.

```foundation
enum Wrap
```

Variants:

- `Direct`

  Both sides share the very key that encrypts.
- `A128KW`

  A shared key of 16 bytes wraps it.
- `A192KW`

  A shared key of 24 bytes wraps it.
- `A256KW`

  A shared key of 32 bytes wraps it.
- `A128GCMKW`

  A shared key of 16 bytes encrypts it with GCM.
- `A256GCMKW`

  A shared key of 32 bytes encrypts it with GCM.
- `RSAOAEP`

  RSA encrypts it with OAEP and SHA-1.
- `RSAOAEP256`

  RSA encrypts it with OAEP and SHA-256.
- `ECDHES`

  A curve agrees on it.
- `ECDHESA128KW`

  A curve agrees on a key of 16 bytes that wraps it.
- `ECDHESA192KW`

  A curve agrees on a key of 24 bytes that wraps it.
- `ECDHESA256KW`

  A curve agrees on a key of 32 bytes that wraps it.

### Functions

#### `AlgorithmName`

Returns the name of a way to sign, such as `RS256`.

```foundation
fn AlgorithmName(algorithm Algorithm) String
```

#### `AlgorithmOf`

Finds a way to sign by its name. There is none for `none`.

```foundation
fn AlgorithmOf(name String) Option<Algorithm>
```

#### `CipherName`

Returns the name of a way to encrypt, such as `A256GCM`.

```foundation
fn CipherName(cipher Cipher) String
```

#### `CipherOf`

Finds a way to encrypt by its name.

```foundation
fn CipherOf(name String) Option<Cipher>
```

#### `Decrypt`

Decrypts a token, and returns its content. Name the ways to hand over keys
that you expect: the token must not choose alone.

```foundation
fn Decrypt(token String, keys Keys, allowed [Wrap]) Result<Message, String>
```

#### `Encrypt`

Encrypts a content for the holder of a key, and returns the token. The kind
is `JWT` for claims, or nothing. Anybody can encrypt for a public key, so
sign the content first when it matters who wrote it.

```foundation
fn Encrypt(key Key, wrap Wrap, cipher Cipher, kind String, content Octets) Result<String, String>
```

#### `FromPrivate`

Makes a key of a whole pair, to sign or to decrypt.

```foundation
fn FromPrivate(id String, key PrivateKey) Key
```

#### `FromPublic`

Makes a key of the public half of a pair, to check or to encrypt.

```foundation
fn FromPublic(id String, key PublicKey) Key
```

#### `FromSecret`

Makes a key of a secret that both sides share. Take 32 random bytes or more.

```foundation
fn FromSecret(id String, secret Octets) Key
```

#### `NewClaims`

Makes claims about somebody that hold from now for some seconds.

```foundation
fn NewClaims(issuer String, subject String, audience String, now i64, seconds i64) Claims
```

#### `NewRules`

Makes rules with 60 seconds between the clocks.

```foundation
fn NewRules(issuer String, audience String, now i64) Rules
```

#### `NoKeys`

Makes a list without keys.

```foundation
fn NoKeys() Keys
```

#### `Only`

Makes a list with one key.

```foundation
fn Only(key Key) Keys
```

#### `ParseKey`

Reads a key in JSON.

```foundation
fn ParseKey(source String) Result<Key, String>
```

#### `ParseKeys`

Reads a list of keys, as services publish them. Keys that cannot be read are
left out, for new kinds may come at any time.

```foundation
fn ParseKeys(source String) Result<Keys, String>
```

#### `Sign`

Signs a content, and returns the token. The kind is `JWT` for claims, or
nothing.

```foundation
fn Sign(key Key, algorithm Algorithm, kind String, content Octets) Result<String, String>
```

#### `Verify`

Checks a signed token, and returns its content. Name the algorithms that you
expect: the token must not choose alone. A key counts only when it is for
signatures, for the algorithm, and has the name that the token gives.

```foundation
fn Verify(token String, keys Keys, allowed [Algorithm]) Result<Message, String>
```

#### `WrapName`

Returns the name of a way to hand over keys, such as `RSA-OAEP-256`.

```foundation
fn WrapName(wrap Wrap) String
```

#### `WrapOf`

Finds a way to hand over keys by its name.

```foundation
fn WrapOf(name String) Option<Wrap>
```
