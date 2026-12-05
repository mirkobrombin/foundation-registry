# Foundation API Reference

## Package `fido2`

### Types

#### `Agreement`

Agrees on a shared secret with a peer point: a fresh key of ours, as a
COSE key to send, and the secret derived from it.

```foundation
struct Agreement
```

Fields:

- `Cose Encoded`

  Holds our public key, to send to the peer.
- `Shared own Bytes`

  Holds the shared secret.

#### `Client`

Speaks CTAP2 with one security key, reached through the transport
each call borrows, and keeps what the key said about itself.

```foundation
struct Client
```

##### Methods

###### `Info`

Asks the key what it supports, once.

```foundation
fn Info(&self, &transport Transport) Result<Info, Error>
```

###### `Register`

Makes a credential with the hmac-secret extension for a relying
party and returns its ID. `name` names the party and the user on the
key, `exclude` lists in hexadecimal the credentials the key must not
already hold, and `pin` is the key's own PIN, empty when none.

```foundation
fn Register(&self, &transport Transport, party String, name String, pin String, exclude List) Result<own Bytes, Error>
```

###### `Secret`

Asks the key for the hmac-secret output of a 32-byte salt with any
of the credentials listed in hexadecimal. The key must be touched.

```foundation
fn Secret(&self, &transport Transport, party String, ids List, salt Bytes) Result<own Secret, Error>
```

#### `Elements`

Walks the elements of an array.

```foundation
struct Elements
```

Fields:

- `Item Item`

  Holds the element Next stopped at.

##### Methods

###### `Next`

Moves to the next element; false after the last one.

```foundation
fn Next(&self, message Message) bool
```

#### `Encoded`

One value written as CTAP2 canonical CBOR, kept as hexadecimal text so
that values can be put together and map keys sorted.

```foundation
struct Encoded
```

##### Methods

###### `Bytes`

Returns the encoded bytes.

```foundation
fn Bytes(self) own Bytes
```

###### `Hex`

Returns the encoded bytes in hexadecimal.

```foundation
fn Hex(self) String
```

#### `HID`

A security key on a hidraw device, speaking CTAPHID with 64-byte reports.

```foundation
struct HID
```

Implements: `Transport`.

Fields:

- `Timeout i64`

  Holds how long a request may wait for the key, in milliseconds.

##### Methods

###### `CBOR`

Sends a CTAP2 request and waits for its answer, skipping keepalives,
and cancels it when the key stays silent.

```foundation
fn CBOR(&self, request Bytes) Result<own Bytes, Error>
```

###### `Close`

Closes the device.

```foundation
fn Close(&self) void
```

#### `Info`

What a security key says about itself in authenticatorGetInfo.

```foundation
struct Info
```

Fields:

- `Versions List`

  Lists the CTAP versions it speaks.
- `Extensions List`

  Lists the extensions it supports.
- `On List`

  Lists the options it reports as true.
- `Off List`

  Lists the options it reports as false.
- `Protocols List`

  Lists the PIN/UV auth protocols it supports, as decimal numbers.
- `Aaguid String`

  Holds its AAGUID in hexadecimal.

##### Methods

###### `HasExtension`

Reports whether an extension is supported.

```foundation
fn HasExtension(self, name String) bool
```

###### `Option`

Reports whether an option is reported as true.

```foundation
fn Option(self, name String) bool
```

#### `Item`

Marks an item in a decoded message.

```foundation
struct Item
```

#### `ListWriter`

Puts together an array, element by element.

```foundation
struct ListWriter
```

##### Methods

###### `Add`

Adds an element.

```foundation
fn Add(&self, value Encoded) void
```

###### `Done`

Returns the array.

```foundation
fn Done(self) Encoded
```

#### `MapWriter`

Puts together a map, its keys sorted the CTAP2 canonical way: shorter
encodings first, then byte by byte.

```foundation
struct MapWriter
```

##### Methods

###### `Add`

Adds a member.

```foundation
fn Add(&self, key Encoded, value Encoded) void
```

###### `AddInt`

Adds a member with an integer key.

```foundation
fn AddInt(&self, key i64, value Encoded) void
```

###### `AddText`

Adds a member with a text key.

```foundation
fn AddText(&self, key String, value Encoded) void
```

###### `Done`

Returns the map.

```foundation
fn Done(self) Encoded
```

#### `Members`

Walks the members of a map.

```foundation
struct Members
```

Fields:

- `Key Item`

  Holds the key of the member Next stopped at.
- `Value Item`

  Holds its value.

##### Methods

###### `Next`

Moves to the next member; false after the last one.

```foundation
fn Next(&self, message Message) bool
```

#### `Message`

A CBOR message checked as the Go original checks it: at most 16 levels,
integers up to 2^62, map keys that are integers or text, and no tags or
floating point numbers. Bytes after the first item are allowed.

```foundation
struct Message
```

Fields:

- `Root Item`

  Holds the first item.
- `End u64`

  Tells where the first item ends.

##### Methods

###### `Bool`

Returns a boolean item, or nothing for any other kind.

```foundation
fn Bool(self, item Item) Option<bool>
```

###### `Bytes`

Returns a byte string item, or nothing for any other kind.

```foundation
fn Bytes(self, item Item) Option<own Bytes>
```

###### `Elements`

Returns the elements of an array, in order.

```foundation
fn Elements(self, item Item) Elements
```

###### `Find`

Finds the value of an integer key in a map; with keys written twice
the last one counts, as in the Go map it is decoded into.

```foundation
fn Find(self, item Item, key i64) Option<Item>
```

###### `FindText`

Finds the value of a text key in a map, the last one written.

```foundation
fn FindText(self, item Item, key String) Option<Item>
```

###### `Int`

Returns an integer item, or nothing for any other kind.

```foundation
fn Int(self, item Item) Option<i64>
```

###### `IsList`

Reports whether an item is an array.

```foundation
fn IsList(self, item Item) bool
```

###### `IsMap`

Reports whether an item is a map.

```foundation
fn IsMap(self, item Item) bool
```

###### `Kind`

Tells what an item is.

```foundation
fn Kind(self, item Item) Kind
```

###### `Members`

Returns the members of a map, in order.

```foundation
fn Members(self, item Item) Members
```

###### `Text`

Returns a text item, or nothing for any other kind or for text that
is not UTF-8.

```foundation
fn Text(self, item Item) Option<String>
```

###### `TextIs`

Reports whether a text item holds a text, byte for byte.

```foundation
fn TextIs(self, item Item, wanted String) bool
```

#### `Protocol`

A PIN/UV auth protocol of CTAP2: version 1 or 2.

```foundation
struct Protocol
```

Fields:

- `Version i64`

  Holds the version number, 1 or 2.

##### Methods

###### `Authenticate`

Authenticates a message: HMAC-SHA-256, cut to 16 bytes in version 1.

```foundation
fn Authenticate(self, key Bytes, message Bytes) own Bytes
```

###### `Decrypt`

Decrypts what Encrypt wrote.

```foundation
fn Decrypt(self, key Bytes, data Bytes) Result<own Bytes, Error>
```

###### `Encrypt`

Encrypts with the shared secret: AES-256-CBC, with a zero IV in
version 1 and a random IV written in front in version 2.

```foundation
fn Encrypt(self, key Bytes, plain Bytes) Result<own Bytes, Error>
```

###### `Kdf`

Derives the shared secret from the ECDH result.

```foundation
fn Kdf(self, shared Bytes) Result<own Bytes, Error>
```

#### `Secret`

The secret a security key derived with hmac-secret and the credential
it used.

```foundation
struct Secret
```

Fields:

- `Used own Bytes`

  Holds the ID of the credential the key used.
- `Output own Bytes`

  Holds the 32-byte secret.

#### `Soft`

A security key made of software, speaking CTAP2 with the hmac-secret
extension and PIN protocols 1 and 2, for tests of code that talks to
security keys.

```foundation
struct Soft
```

Implements: `Transport`.

Fields:

- `PIN String`

  Holds the PIN the key wants; empty when it has none.
- `Deny bool`

  Makes the key refuse every touch.
- `ProtocolOne bool`

  Makes the key offer PIN protocol 1 only.
- `Requests u64`

  Counts the requests the key answered.

##### Methods

###### `CBOR`

Answers a CTAP2 request.

```foundation
fn CBOR(&self, request Bytes) Result<own Bytes, Error>
```

###### `Close`

Lets the key go.

```foundation
fn Close(&self) void
```

### Enums

#### `Error`

Tells why talking to a security key failed.

```foundation
enum Error
```

Variants:

- `Malformed`

  A message was not CBOR the way CTAP2 writes it.
- `NoCredential`

  The key holds no credential for any of the IDs asked for.
- `Denied`

  The person did not touch the key, or turned it down.
- `PINRequired`

  The key wants its PIN.
- `PINInvalid`

  The PIN was wrong.
- `PINBlocked`

  Too many wrong PINs: the key refuses until it is reset.
- `NoHmacSecret`

  The key cannot keep a secret with the hmac-secret extension.
- `Excluded`

  The key already holds one of the credentials it was told to avoid.
- `Timeout`

  The key did not answer in time.
- `Status(code u64)`

  The key answered with another CTAP2 status.
- `Failed(reason String)`

  The transport or a local step failed.

#### `Kind`

Tells what a CBOR item is.

```foundation
enum Kind
```

Variants:

- `Int`

  An integer.
- `Bytes`

  A byte string.
- `Text`

  A text string.
- `List`

  An array.
- `Map`

  A map.
- `Bool`

  `true` or `false`.
- `Null`

  `null` or `undefined`.

### Contracts

#### `Transport`

Carries CTAP2 messages to a security key and back.

```foundation
contract Transport
```

Methods:

##### `CBOR`

Sends a request, a command byte and its CBOR parameters, and returns
the answer, a status byte and its CBOR body.

```foundation
fn CBOR(&self, request Bytes) Result<own Bytes, Error>
```

##### `Close`

Lets the key go.

```foundation
fn Close(&self) void
```

### Functions

#### `Decode`

Decodes the first CBOR item of some bytes as the Go original does. The
error is Go's ErrCBOR.

```foundation
fn Decode(data Bytes) Result<own Message, Error>
```

#### `Describe`

Says in words what went wrong, as the Go original says it.

```foundation
fn Describe(error Error) String
```

#### `Devices`

Lists the hidraw devices below a sysfs root whose report descriptor
carries the FIDO usage page, as `/dev/hidrawN` paths sorted by name.

```foundation
fn Devices(sysfs String) List
```

#### `EncodeBool`

Encodes `true` or `false`.

```foundation
fn EncodeBool(value bool) Encoded
```

#### `EncodeBytes`

Encodes a byte string.

```foundation
fn EncodeBytes(data Bytes) Encoded
```

#### `EncodeInt`

Encodes a signed integer.

```foundation
fn EncodeInt(value i64) Encoded
```

#### `EncodeNull`

Encodes `null`.

```foundation
fn EncodeNull() Encoded
```

#### `EncodeText`

Encodes a text string.

```foundation
fn EncodeText(value String) Encoded
```

#### `EncodeUint`

Encodes an unsigned integer.

```foundation
fn EncodeUint(value u64) Encoded
```

#### `NewClient`

Makes a client that knows nothing yet about the key.

```foundation
fn NewClient() Client
```

#### `NewList`

Starts an empty array.

```foundation
fn NewList() ListWriter
```

#### `NewMap`

Starts an empty map.

```foundation
fn NewMap() MapWriter
```

#### `NewSoft`

Makes a software security key with no PIN and no credentials.

```foundation
fn NewSoft() Result<own Soft, Error>
```

#### `OpenHID`

Opens a hidraw device and asks the key for a channel of its own.

```foundation
fn OpenHID(path String) Result<own HID, Error>
```

#### `OpenHIDDescriptor`

Takes an open hidraw descriptor, closed when the HID goes away, and asks
the key for a channel of its own.

```foundation
fn OpenHIDDescriptor(descriptor i32) Result<own HID, Error>
```
