# Foundation API Reference

## Package `dkim`

### Types

#### `Mail`

A message, taken apart to look at its signatures.

```foundation
struct Mail
```

##### Methods

###### `Len`

Counts the signatures. The newest is the first.

```foundation
fn Len(self) usize
```

###### `Signature`

Reads the signature at a position.

```foundation
fn Signature(self, index usize) Result<Signature, Error>
```

#### `Signature`

A signature of a message.

```foundation
struct Signature
```

Fields:

- `Domain String`

  Holds the domain that answers for the message.
- `Selector String`

  Holds the name of its key.
- `Identity String`

  Holds the user or part of the domain that signed, such as `@news.a.org`.
- `Headers Vec<String>`

  Holds the names of the signed headers, in small letters.
- `Time Option<u64>`

  Holds when it was made, in seconds since 1970, if it says so.
- `Expires Option<u64>`

  Holds when it ends, if it does.

##### Methods

###### `Place`

Returns the name whose TXT record holds the key.

```foundation
fn Place(self) String
```

#### `Signer`

Signs messages for a domain.

```foundation
struct Signer
```

Fields:

- `Domain String`

  Holds the domain that answers for the messages.
- `Selector String`

  Holds the name of the key.
- `Key PrivateKey`

  Holds the key, of RSA or Ed25519.
- `Headers Vec<String>`

  Holds the names of the headers to sign when a message has them.
- `Lifetime u64`

  Holds for how many seconds a signature counts, or zero for ever.

##### Methods

###### `Sign`

Returns the header to put before the message, with its line end. `now`
is the time in seconds since 1970. Refuses a message without `From`.

```foundation
fn Sign(self, message Octets, now u64) Result<Octets, String>
```

### Enums

#### `Error`

Tells why a signature does not count.

```foundation
enum Error
```

Variants:

- `Damaged`

  The signature cannot be read, or lacks something it must have.
- `Unsupported`

  The signature is of a kind that is unknown or no longer safe, such as
  one with SHA-1.
- `Expired`

  The time of the signature is over.
- `Partial`

  The signature covers only the start of the body, so that anybody could
  have added to it.
- `BodyChanged`

  The body was changed on the way.
- `HeadersChanged`

  The headers were changed on the way, or the key is another one.
- `BadRecord`

  The record with the key cannot be read.
- `Revoked`

  The domain took the key back.
- `Forbidden`

  The record does not allow its key for this signature.

### Functions

#### `NewSigner`

Makes a signer that signs the headers that matter to readers.

```foundation
fn NewSigner(domain String, selector String, $key PrivateKey) Signer
```

#### `Read`

Takes a message apart. Lines may end with LF alone, as in files.

```foundation
fn Read(message Octets) Mail
```

#### `Record`

Returns the text to publish for a key, or nothing when mail has no use for
its kind: RSA and Ed25519 are fine.

```foundation
fn Record(key PublicKey) Option<String>
```

#### `Verify`

Checks a signature of a message. `record` is the text at `Place` in the
domain name system, with its parts joined, and `now` the time in seconds
since 1970.

```foundation
fn Verify(mail Mail, signature Signature, record String, now u64) Result<void, Error>
```
