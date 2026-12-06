# Foundation API Reference

## Package `stun`

### Types

#### `Address`

A numeric address and a port.

```foundation
struct Address
```

Fields:

- `Host String`

  Holds the address in numeric form.
- `Port u64`

  Holds the port.

#### `Answer`

What an ICE-lite agent answers to a connectivity check (RFC 8445).

```foundation
struct Answer
```

Fields:

- `Response own Bytes`

  Holds the Binding success response to send back to the sender.
- `Nominated bool`

  Tells whether the check nominated the pair, with USE-CANDIDATE.
- `RemoteUser String`

  Holds the username fragment of the agent that sent the check.

#### `Message`

A STUN message (RFC 5389): its type, its 12-byte transaction ID and the
bytes it was read from, where its attributes are found.

```foundation
struct Message
```

Fields:

- `Kind u64`

  Holds the message type, such as `BindingRequest()`.
- `Transaction own Bytes`

  Holds the 12-byte transaction ID.
- `Raw own Bytes`

  Holds the whole message as it was read.

##### Methods

###### `Authentic`

Tells whether MESSAGE-INTEGRITY matches the HMAC-SHA1 under `key`,
the short-term password in ICE.

```foundation
fn Authentic(self, key Bytes) bool
```

###### `Find`

Returns the value of the first attribute of a type, without padding.

```foundation
fn Find(self, kind u64) Result<own Bytes, String>
```

###### `Fingerprinted`

Tells whether FINGERPRINT matches the CRC-32 of the message.

```foundation
fn Fingerprinted(self) bool
```

###### `Has`

Tells whether the message carries an attribute of a type.

```foundation
fn Has(self, kind u64) bool
```

#### `Writer`

Writes a STUN message one attribute at a time.

```foundation
struct Writer
```

##### Methods

###### `Add`

Adds an attribute, padded to four bytes.

```foundation
fn Add(&self, kind u64, value Bytes) void
```

###### `AddAddress`

Adds XOR-MAPPED-ADDRESS for a numeric IPv4 or IPv6 address and a
port.

```foundation
fn AddAddress(&self, address String, port u64) Result<void, String>
```

###### `Finish`

Returns the message, with MESSAGE-INTEGRITY under `key` when it is
not empty, then FINGERPRINT when `fingerprinted`.

```foundation
fn Finish(&self, key Bytes, fingerprinted bool) Result<own Bytes, String>
```

### Functions

#### `AnswerCheck`

Answers a connectivity check that came from `address` and `port`, for
a local agent with the username fragment `localUser` and the password
`localPassword`. A check that is not a Binding request, lacks a valid
FINGERPRINT, names another agent or fails MESSAGE-INTEGRITY is refused;
an ICE-lite agent drops it.

```foundation
fn AnswerCheck(request Bytes, localUser String, localPassword String, address String, port u64) Result<own Answer, String>
```

#### `BindingError`

Returns the type of a Binding error response.

```foundation
fn BindingError() u64
```

#### `BindingRequest`

Returns the type of a Binding request.

```foundation
fn BindingRequest() u64
```

#### `BindingSuccess`

Returns the type of a Binding success response.

```foundation
fn BindingSuccess() u64
```

#### `ErrorCode`

Returns the attribute holding an error code and its reason.

```foundation
fn ErrorCode() u64
```

#### `Fingerprint`

Returns the attribute holding the CRC-32 of the message.

```foundation
fn Fingerprint() u64
```

#### `FormatAddress`

Writes the 4 or 16 bytes of an address in numeric form; IPv6 is written
in full, without shortening zeros.

```foundation
fn FormatAddress(raw Bytes) String
```

#### `IceControlled`

Returns the ICE attribute of the controlled agent.

```foundation
fn IceControlled() u64
```

#### `IceControlling`

Returns the ICE attribute of the controlling agent.

```foundation
fn IceControlling() u64
```

#### `IsMessage`

Tells whether a datagram is a STUN message: the first two bits are zero
and the magic cookie follows the length. It tells STUN apart from DTLS
and RTP arriving on the same port.

```foundation
fn IsMessage(data Bytes) bool
```

#### `MagicCookie`

Returns the magic cookie every STUN message carries after its length.

```foundation
fn MagicCookie() u64
```

#### `MappedAddress`

Returns the address and port of XOR-MAPPED-ADDRESS in a message.

```foundation
fn MappedAddress(message Message) Result<own Address, String>
```

#### `MessageIntegrity`

Returns the attribute holding the HMAC-SHA1 of the message.

```foundation
fn MessageIntegrity() u64
```

#### `NewWriter`

Starts a message of a type with a 12-byte transaction ID.

```foundation
fn NewWriter(kind u64, transaction Bytes) Result<own Writer, String>
```

#### `Parse`

Reads a STUN message.

```foundation
fn Parse(data Bytes) Result<own Message, String>
```

#### `ParseAddress`

Reads a numeric IPv4 or IPv6 address into its 4 or 16 bytes. An IPv6
address may carry a zone after `%`, which is dropped.

```foundation
fn ParseAddress(address String) Result<own Bytes, String>
```

#### `Priority`

Returns the ICE attribute holding the priority of a candidate pair.

```foundation
fn Priority() u64
```

#### `UseCandidate`

Returns the ICE attribute that nominates a candidate pair.

```foundation
fn UseCandidate() u64
```

#### `Username`

Returns the attribute that names who speaks, `remote:local` in ICE.

```foundation
fn Username() u64
```

#### `XorMappedAddress`

Returns the attribute holding the sender's address, XORed.

```foundation
fn XorMappedAddress() u64
```
