# Foundation API Reference

## Package `sshkey`

### Types

#### `Allowed`

A key that may log in, as `authorized_keys` has it.

```foundation
struct Allowed
```

Fields:

- `Key PublicKey`

  Holds the key.
- `Comment String`

  Holds the words behind it.
- `Options String`

  Holds what stands before the key, such as `no-pty,command="date"`.

##### Methods

###### `Has`

Tells whether an option without a value is there, such as `no-pty`.

```foundation
fn Has(self, name String) bool
```

###### `Option`

Returns the first value of an option, such as that of `command`.

```foundation
fn Option(self, name String) Option<String>
```

#### `Hosts`

The keys of servers, as `~/.ssh/known_hosts` keeps them.

```foundation
struct Hosts
```

##### Methods

###### `Add`

Adds the key of a server, but not to the file that it came from.

```foundation
fn Add(&self, name String, port u64, $key PublicKey) void
```

###### `Check`

Tells whether to trust the key that a server has shown. A server with
keys of other kinds only is `Changed` too, so take care that it shows
one of `Kinds`.

```foundation
fn Check(self, name String, port u64, key PublicKey) Trust
```

###### `Kinds`

Lists the names of the kinds of keys that are known for a server, such
as `ssh-ed25519`.

```foundation
fn Kinds(self, name String, port u64) Vec<String>
```

###### `Len`

Returns how many keys there are.

```foundation
fn Len(self) usize
```

#### `Private`

A private key with the words that its file has for it.

```foundation
struct Private
```

Fields:

- `Key PrivateKey`

  Holds the key.
- `Comment String`

  Holds the words, or nothing.

#### `Public`

A public key with the words that stand behind it, which mostly tell whose it
is.

```foundation
struct Public
```

Fields:

- `Key PublicKey`

  Holds the key.
- `Comment String`

  Holds the words, or nothing.

#### `Reader`

Takes values apart that a `Writer` put together. What is cut short gives
nothing.

```foundation
struct Reader
```

##### Methods

###### `Bool`

Reads a yes or a no.

```foundation
fn Bool(&self) Option<bool>
```

###### `Byte`

Reads a byte.

```foundation
fn Byte(&self) Option<u64>
```

###### `Bytes`

Reads bytes with their length.

```foundation
fn Bytes(&self) Option<Octets>
```

###### `Integer`

Reads a number of any size that is not below zero, with its highest byte
first and no zeros in front.

```foundation
fn Integer(&self) Option<Octets>
```

###### `Left`

Returns how many bytes are left.

```foundation
fn Left(self) usize
```

###### `Long`

Reads a number of 64 bits.

```foundation
fn Long(&self) Option<u64>
```

###### `Number`

Reads a number of 32 bits.

```foundation
fn Number(&self) Option<u64>
```

###### `Rest`

Reads all that is left.

```foundation
fn Rest(&self) Octets
```

###### `Text`

Reads a text with its length. It must be UTF-8.

```foundation
fn Text(&self) Option<String>
```

#### `Writer`

Puts values together as all parts of SSH send them, after RFC 4251.

```foundation
struct Writer
```

Fields:

- `Data Octets`

  Holds what was written so far.

##### Methods

###### `Bool`

Adds a yes or a no.

```foundation
fn Bool(&self, value bool) void
```

###### `Byte`

Adds a byte.

```foundation
fn Byte(&self, value u64) void
```

###### `Bytes`

Adds bytes with their length.

```foundation
fn Bytes(&self, value Octets) void
```

###### `Integer`

Adds a number of any size that is not below zero, given with its highest
byte first.

```foundation
fn Integer(&self, value Octets) void
```

###### `Long`

Adds a number of 64 bits.

```foundation
fn Long(&self, value u64) void
```

###### `Number`

Adds a number of 32 bits.

```foundation
fn Number(&self, value u64) void
```

###### `Text`

Adds a text with its length.

```foundation
fn Text(&self, value String) void
```

### Enums

#### `Error`

Tells why a key cannot be used.

```foundation
enum Error
```

Variants:

- `Locked`

  The key needs a password, and none was given.
- `Password`

  The password is wrong.
- `Unknown(name String)`

  This kind of key or lock is not known here. Its name is given.
- `Damaged(reason String)`

  The data is not what it should be.

#### `Trust`

Tells what a file of known hosts says about a server.

```foundation
enum Trust
```

Variants:

- `Known`

  The server has the key that the file has for it.
- `Unknown`

  The file has nothing for this server.
- `Changed`

  The file has another key for it. Someone may stand in between.
- `Revoked`

  The file says that nobody shall trust this key any more.

### Functions

#### `Algorithms`

Lists the names of the signatures that a key can make, the best one first.
Those of RSA are never the old ones with SHA-1.

```foundation
fn Algorithms(key PublicKey) Vec<String>
```

#### `Blob`

Returns a key in the form in which SSH sends it.

```foundation
fn Blob(key PublicKey) Result<Octets, Error>
```

#### `Fingerprint`

Returns the short form of a key that people compare, such as
`SHA256:RMdnoEGai17h8x2OqVD9dfPNHiheLLo9F31LfdGmuI0`.

```foundation
fn Fingerprint(key PublicKey) Result<String, Error>
```

#### `FromBlob`

Reads a key in the form in which SSH sends it.

```foundation
fn FromBlob(blob Octets) Result<PublicKey, Error>
```

#### `HostLine`

Writes the line for a server, without an end. A hidden one does not tell the
name to those who read the file, only to those who know it already.

```foundation
fn HostLine(name String, port u64, key PublicKey, isHidden bool) Result<String, Error>
```

#### `NameOf`

Returns the name that SSH has for the kind of a key, such as `ssh-ed25519`.
It has none for the curve secp256k1.

```foundation
fn NameOf(key PublicKey) Result<String, Error>
```

#### `NewHosts`

Returns a list without any server.

```foundation
fn NewHosts() Hosts
```

#### `NewReader`

Makes a reader of some bytes.

```foundation
fn NewReader($data Octets) Reader
```

#### `NewWriter`

Makes an empty writer.

```foundation
fn NewWriter() Writer
```

#### `ParseAllowed`

Reads the keys of a file such as `authorized_keys`. Lines that make no sense
are skipped.

```foundation
fn ParseAllowed(source String) Vec<Allowed>
```

#### `ParseHosts`

Reads what a file of known hosts has. Lines that make no sense are skipped,
and so are those for authorities, as there are no certificates here.

```foundation
fn ParseHosts(source String) Hosts
```

#### `ParsePrivate`

Reads a private key in the format of OpenSSH, or in one of those of OpenSSL
that `pubkey` knows. The password may be empty when the key has none.

```foundation
fn ParsePrivate(source String, password String) Result<Private, Error>
```

#### `ParsePublic`

Reads a line such as `ssh-ed25519 AAAAC3... ada@example`, as the files that
end with `.pub` have it.

```foundation
fn ParsePublic(line String) Result<Public, Error>
```

#### `Reason`

Describes an error in words.

```foundation
fn Reason(from Error) String
```

#### `Sign`

Signs data and returns the signature in the form in which SSH sends it. The
name is one of `Algorithms`.

```foundation
fn Sign(key PrivateKey, name String, data Octets) Result<Octets, Error>
```

#### `SignFile`

Signs a file or a message as `ssh-keygen -Y sign` does. The purpose, such as
`git` or `file`, keeps a signature from being used for something else.

```foundation
fn SignFile(key PrivateKey, purpose String, data Octets) Result<String, Error>
```

#### `Verify`

Checks a signature in the form in which SSH sends it.

```foundation
fn Verify(key PublicKey, data Octets, signature Octets) bool
```

#### `VerifyFile`

Checks a signature that `SignFile` or `ssh-keygen -Y sign` made, and returns
the key that made it. Whether to trust that key is for the caller to decide.

```foundation
fn VerifyFile(signature String, purpose String, data Octets) Result<PublicKey, Error>
```

#### `WritePrivate`

Writes a private key in the format of OpenSSH. With a password that is not
empty it is locked, which takes a moment on purpose.

```foundation
fn WritePrivate(key PrivateKey, comment String, password String) Result<String, Error>
```

#### `WritePublic`

Writes a key as one line without an end, for a file that ends with `.pub` or
for `authorized_keys`.

```foundation
fn WritePublic(key PublicKey, comment String) Result<String, Error>
```
