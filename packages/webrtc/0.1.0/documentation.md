# Foundation API Reference

## Package `webrtc`

### Types

#### `Datagrams`

Several datagrams, each behind its 2-byte length.

```foundation
struct Datagrams
```

##### Methods

###### `At`

Returns a datagram by its position.

```foundation
fn At(self, index u64) Result<own Bytes, String>
```

###### `Len`

Returns how many datagrams there are.

```foundation
fn Len(self) u64
```

#### `Local`

What the host puts in its answer.

```foundation
struct Local
```

Fields:

- `User String`

  Holds the ICE username fragment of the host.
- `Password String`

  Holds the ICE password of the host.
- `Fingerprint String`

  Holds the SHA-256 fingerprint of the host's certificate.
- `Address String`

  Holds the numeric address of the host candidate.
- `Port u64`

  Holds the UDP port of the host candidate.
- `Ssrc u64`

  Holds the SSRC of the stream.

#### `Offer`

What a browser's offer says that the answer depends on.

```foundation
struct Offer
```

Fields:

- `User String`

  Holds the ICE username fragment of the browser.
- `Password String`

  Holds the ICE password of the browser.
- `Fingerprint String`

  Holds the SHA-256 fingerprint of the browser's certificate.
- `Mid String`

  Holds the media ID of the video section.
- `PayloadType u64`

  Holds the H.264 payload type chosen for the stream.
- `Profile String`

  Holds the profile-level-id offered with that payload type.

#### `Peer`

Sends one H.264 stream to a browser on the local network over WebRTC:
an ICE-lite host candidate, DTLS-SRTP as the DTLS server, RTP with RTCP
on the same port. It reads and writes datagrams; moving them, and the
clock, are up to the caller.

```foundation
struct Peer
```

##### Methods

###### `Checks`

Counts the connectivity checks answered; a browser that stops
sending them has gone.

```foundation
fn Checks(self) u64
```

###### `Closed`

Tells whether the browser closed the DTLS association.

```foundation
fn Closed(self) bool
```

###### `KeyFrameWanted`

Tells, once, whether the browser asked for a key frame, as it does
when the stream starts and after a loss.

```foundation
fn KeyFrameWanted(&self) bool
```

###### `PeerHost`

Returns the numeric address of the browser.

```foundation
fn PeerHost(self) String
```

###### `PeerPort`

Returns the port of the browser.

```foundation
fn PeerPort(self) u64
```

###### `Ready`

Tells whether frames can be sent.

```foundation
fn Ready(self) bool
```

###### `Receive`

Reads a datagram that arrived from `host` and `port`, and returns
what to send back.

```foundation
fn Receive(&self, datagram Bytes, host String, port u64) Result<own Reply, String>
```

###### `Report`

Returns an SRTCP sender report: `ntp` is the 64-bit NTP time that
`timestamp` stands for.

```foundation
fn Report(&self, ntp u64, timestamp u64) Result<own Bytes, String>
```

###### `Retransmit`

Returns the last DTLS flight again for the peer while the handshake
waits; the caller sends it when its timer runs out.

```foundation
fn Retransmit(&self) own Reply
```

###### `Send`

Returns the SRTP datagrams of one H.264 access unit in Annex B form;
`timestamp` is on the 90 kHz clock.

```foundation
fn Send(&self, unit Bytes, timestamp u64) Result<own Datagrams, String>
```

#### `Reply`

A datagram to send and where to.

```foundation
struct Reply
```

Fields:

- `Data own Bytes`

  Holds the datagram, empty when there is nothing to send.
- `Host String`

  Holds the numeric address to send it to.
- `Port u64`

  Holds the port to send it to.

#### `Started`

A peer and the answer to give the browser.

```foundation
struct Started
```

Fields:

- `Peer own Peer`

  Holds the peer.
- `Answer String`

  Holds the SDP answer.

### Functions

#### `Answer`

Writes the answer of an ICE-lite host that only sends one H.264 stream,
takes the DTLS server role and multiplexes RTCP with RTP.

```foundation
fn Answer(offer Offer, local Local) String
```

#### `NewPeer`

Answers a browser's SDP offer for a host candidate on `address` and the
UDP `port` the caller listens on, and starts the peer.

```foundation
fn NewPeer(sdp String, address String, port u64) Result<own Started, String>
```

#### `ReadOffer`

Reads the first video section of an SDP offer (RFC 8829), choosing an
H.264 payload type in packetization mode 1.

```foundation
fn ReadOffer(sdp String) Result<own Offer, String>
```
