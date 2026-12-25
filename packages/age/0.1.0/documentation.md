# Foundation API Reference

## Package `age`

### Types

#### `Identity`

A whole key, which decrypts. Keep it secret.

```foundation
struct Identity
```

##### Methods

###### `Copy`

Returns the same key again.

```foundation
fn Copy(self) Identity
```

###### `Recipient`

Returns the public key that others encrypt for.

```foundation
fn Recipient(self) Recipient
```

###### `Text`

Writes the key in one line, as `age-keygen` does.

```foundation
fn Text(self) String
```

#### `Opener`

Decrypts a file that comes in parts.

```foundation
struct Opener
```

##### Methods

###### `Finish`

Ends the file, and returns the last of its content.

```foundation
fn Finish(&self) Result<Octets, String>
```

###### `Write`

Takes the next part of the file, and returns the content that is known to
be right. Do not act on it before `Finish` was right too, for the end of
the file may be missing.

```foundation
fn Write(&self, data Octets) Result<Octets, String>
```

#### `Recipient`

A public key to encrypt for, such as `age1ql3z7hjy54pw3hyww5ayyfg7zqg`.

```foundation
struct Recipient
```

##### Methods

###### `Copy`

Returns the same key again.

```foundation
fn Copy(self) Recipient
```

###### `Text`

Writes the key in one line.

```foundation
fn Text(self) String
```

#### `Sealer`

Encrypts a file that comes in parts.

```foundation
struct Sealer
```

##### Methods

###### `Finish`

Ends the file, and returns its last bytes. A file without them does not
open.

```foundation
fn Finish(&self) Octets
```

###### `Write`

Takes the next part, and returns what can be written already.

```foundation
fn Write(&self, data Octets) Octets
```

### Functions

#### `Armor`

Writes a file in letters, to send it where only text can go.

```foundation
fn Armor(data Octets) String
```

#### `Decrypt`

Decrypts a content with keys, any of which may fit. A file in letters, as
`Armor` writes it, opens too.

```foundation
fn Decrypt(data Octets, keys Vec<Identity>) Result<Octets, String>
```

#### `DecryptWithPassword`

Decrypts a content with a password.

```foundation
fn DecryptWithPassword(data Octets, password String) Result<Octets, String>
```

#### `Encrypt`

Encrypts a content for some recipients. Each of them can open it alone.

```foundation
fn Encrypt(data Octets, recipients Vec<Recipient>) Result<Octets, String>
```

#### `EncryptWithPassword`

Encrypts a content with a password.

```foundation
fn EncryptWithPassword(data Octets, password String) Result<Octets, String>
```

#### `NewIdentity`

Makes a new key.

```foundation
fn NewIdentity() Result<Identity, String>
```

#### `NewOpener`

Starts to open a file with keys, any of which may fit.

```foundation
fn NewOpener(keys Vec<Identity>) Opener
```

#### `NewPasswordOpener`

Starts to open a file with a password.

```foundation
fn NewPasswordOpener(password String) Opener
```

#### `NewPasswordSealer`

Starts a file that opens with a password. Every guess of it takes 256 MiB of
memory and about a second.

```foundation
fn NewPasswordSealer(password String) Result<Sealer, String>
```

#### `NewSealer`

Starts a file that each of the recipients can open alone.

```foundation
fn NewSealer(recipients Vec<Recipient>) Result<Sealer, String>
```

#### `ParseIdentities`

Reads the keys of a file, as `age-keygen` writes it. Lines that start with
`#` are left out.

```foundation
fn ParseIdentities(source String) Result<Vec<Identity>, String>
```

#### `ParseIdentity`

Reads a whole key of one line.

```foundation
fn ParseIdentity(value String) Result<Identity, String>
```

#### `ParseRecipient`

Reads a public key.

```foundation
fn ParseRecipient(value String) Result<Recipient, String>
```

#### `Unarmor`

Reads a file in letters. Blanks may stand around it, but not inside.

```foundation
fn Unarmor(source String) Result<Octets, String>
```
