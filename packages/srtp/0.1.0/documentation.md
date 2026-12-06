# Foundation API Reference

## Package `srtp`

### Types

#### `Session`

One direction of SRTP and SRTCP protected with AEAD_AES_128_GCM
(RFC 7714): the keys of one sender.

```foundation
struct Session
```

##### Methods

###### `Protect`

Protects an RTP packet this sender wrote. Sequence numbers must
follow each other, so that a wrap past 65535 counts a rollover.

```foundation
fn Protect(&self, packet Bytes) Result<own Bytes, String>
```

###### `ProtectControl`

Protects an RTCP compound packet this sender wrote.

```foundation
fn ProtectControl(&self, packet Bytes) Result<own Bytes, String>
```

###### `Unprotect`

Opens an SRTP packet of this sender, guessing its rollover count from
the last sequence number seen (RFC 3711, appendix A).

```foundation
fn Unprotect(&self, packet Bytes) Result<own Bytes, String>
```

###### `UnprotectControl`

Opens an SRTCP packet of this sender.

```foundation
fn UnprotectControl(&self, packet Bytes) Result<own Bytes, String>
```

### Functions

#### `NewSession`

Starts a session from the 16-byte master key and 12-byte master salt
DTLS-SRTP gives one sender.

```foundation
fn NewSession(masterKey Bytes, masterSalt Bytes) Result<own Session, String>
```
