# Foundation API Reference

## Package `dtls`

### Types

#### `Certificate`

A P-256 key and the self-signed X.509 certificate that carries it, as
WebRTC peers use them: the certificate is trusted through the SHA-256
fingerprint each side gives the other over signalling.

```foundation
struct Certificate
```

Fields:

- `Key own P256Key`

  Holds the private key the certificate names.
- `Der own Bytes`

  Holds the certificate in DER.

#### `Server`

The server side of a DTLS 1.2 handshake for DTLS-SRTP (RFC 5764), as a
WebRTC peer runs it: ECDHE-ECDSA with AES-128-GCM, a client certificate
checked against the fingerprint signalling carried, and SRTP keys taken
from the handshake. It reads and writes datagrams; moving them is up to
the caller.

```foundation
struct Server
```

##### Methods

###### `Closed`

Tells whether the peer closed the association with close_notify.

```foundation
fn Closed(self) bool
```

###### `Connected`

Tells whether the handshake is complete.

```foundation
fn Connected(self) bool
```

###### `Keys`

Returns the SRTP keys once the handshake is complete.

```foundation
fn Keys(self) Result<own SrtpKeys, String>
```

###### `Receive`

Reads one datagram from the client and returns what to send back.

```foundation
fn Receive(&self, datagram Bytes) Result<own Step, String>
```

###### `Retransmit`

Returns the last flight again, with new record numbers, while the
client has not answered it; the caller sends it when its timer runs
out.

```foundation
fn Retransmit(&self) own Bytes
```

#### `SrtpKeys`

The keys of SRTP with AEAD_AES_128_GCM (RFC 7714) that a handshake
agreed: the local ones protect what this side sends.

```foundation
struct SrtpKeys
```

Fields:

- `LocalKey own Bytes`

  Holds the 16-byte key for what this side sends.
- `LocalSalt own Bytes`

  Holds the 12-byte salt for what this side sends.
- `RemoteKey own Bytes`

  Holds the 16-byte key for what the peer sends.
- `RemoteSalt own Bytes`

  Holds the 12-byte salt for what the peer sends.

#### `Step`

What one received datagram produced.

```foundation
struct Step
```

Fields:

- `Reply own Bytes`

  Holds the datagram to send back, empty when there is none.
- `Connected bool`

  Tells whether the handshake is complete.
- `Closed bool`

  Tells whether the peer closed the association.

### Functions

#### `Fingerprint`

Returns the SHA-256 fingerprint of a DER certificate as SDP writes it:
upper-case hex pairs joined by colons.

```foundation
fn Fingerprint(der Bytes) String
```

#### `NewCertificate`

Makes a new key and a self-signed certificate for it, valid from a day
ago for thirty days, under the common name `name`.

```foundation
fn NewCertificate(name String) Result<own Certificate, String>
```

#### `NewServer`

Starts the server side of a handshake with a certificate and the
SHA-256 fingerprint the client's certificate must have, in the form
`Fingerprint` writes.

```foundation
fn NewServer($certificate own Certificate, remote String) Result<own Server, String>
```

#### `Prf`

Returns `size` bytes of the TLS 1.2 pseudo-random function over SHA-256
(RFC 5246, section 5) for a secret, a label and a seed.

```foundation
fn Prf(secret Bytes, label String, seed Bytes, size u64) Result<own Bytes, String>
```

#### `PublicPoint`

Returns the uncompressed P-256 point a DER certificate carries, refusing
a certificate whose key is not on P-256.

```foundation
fn PublicPoint(der Bytes) Result<own Bytes, String>
```
