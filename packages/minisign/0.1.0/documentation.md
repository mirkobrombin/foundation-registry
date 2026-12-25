# Foundation API Reference

## Package `minisign`

### Types

#### `PublicKey`

A public key, which checks signatures.

```foundation
struct PublicKey
```

##### Methods

###### `Line`

Returns the key in one line, as it is mostly passed around.

```foundation
fn Line(self) String
```

###### `Name`

Returns the name of the key, such as `E7620F1842B4E81F`. It helps to
find a key, but proves nothing.

```foundation
fn Name(self) String
```

###### `Text`

Writes the key as a file.

```foundation
fn Text(self) String
```

###### `Verify`

Checks the signature of a file. Returns why it is wrong, if it is. After
that the trusted comment can be trusted too.

```foundation
fn Verify(self, data Octets, signature Signature) Result<void, String>
```

###### `VerifyDigest`

Checks the signature of a large file by its digest: 64 bytes of BLAKE2b,
which `blake2` makes of a file in parts.

```foundation
fn VerifyDigest(self, digest Octets, signature Signature) Result<void, String>
```

#### `SecretKey`

A whole key, which makes signatures. Keep it secret.

```foundation
struct SecretKey
```

##### Methods

###### `LockedText`

Writes the key as a file that opens only with a password. This takes as
much work as the program asks for: 1 GiB of memory and some seconds.

```foundation
fn LockedText(self, password String) Result<String, String>
```

###### `OpenText`

Writes the key as a file without a password. Whoever reads the file can
sign.

```foundation
fn OpenText(self) String
```

###### `Public`

Returns the public half.

```foundation
fn Public(self) PublicKey
```

###### `Sign`

Signs a file. The comment is signed too, and mostly tells the name of the
file and the time.

```foundation
fn Sign(self, data Octets, comment String) Result<Signature, String>
```

###### `SignDigest`

Signs a large file by its digest: 64 bytes of BLAKE2b, which `blake2`
makes of a file in parts.

```foundation
fn SignDigest(self, digest Octets, comment String) Result<Signature, String>
```

#### `Signature`

A signature of a file.

```foundation
struct Signature
```

Fields:

- `Comment String`

  Holds a comment that anybody can change.
- `Trusted String`

  Holds a comment that is signed too. Trust it after a check.
- `IsHashed bool`

  Tells whether a digest of the file is signed, as all do today, and not
  the file itself.

##### Methods

###### `KeyName`

Returns the name of the key that made it.

```foundation
fn KeyName(self) String
```

###### `Text`

Writes the signature as a file, which goes next to the other one with
`.minisig` behind its name.

```foundation
fn Text(self) String
```

### Functions

#### `NewKey`

Makes a new key.

```foundation
fn NewKey() Result<SecretKey, String>
```

#### `ParsePublicKey`

Reads a public key: a whole file, or only its line.

```foundation
fn ParsePublicKey(source String) Result<PublicKey, String>
```

#### `ParseSecretKey`

Reads a whole key from the text of its file. The password is empty for a key
without one.

```foundation
fn ParseSecretKey(source String, password String) Result<SecretKey, String>
```

#### `ParseSignature`

Reads a signature from the text of its file.

```foundation
fn ParseSignature(source String) Result<Signature, String>
```
