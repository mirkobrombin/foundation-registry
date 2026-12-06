# Foundation API Reference

## Package `cast`

### Types

#### `Answer`

What a receiver answered to an OFFER.

```foundation
struct Answer
```

Fields:

- `Port u64`

  Holds the UDP port that takes the RTP and RTCP packets.
- `ReceiverSsrc u64`

  Holds the SSRC the receiver writes its RTCP with.

#### `Application`

An application running on a device.

```foundation
struct Application
```

Fields:

- `Session String`

  Holds the session that STOP names.
- `Transport String`

  Holds the endpoint that takes the application's messages.

#### `Inbox`

Collects what a channel delivers and splits it into messages.

```foundation
struct Inbox
```

##### Methods

###### `Add`

Adds bytes read from the channel.

```foundation
fn Add(&self, data Bytes) void
```

###### `Next`

Returns the next whole message, nothing while one is still arriving,
or why the channel is broken.

```foundation
fn Next(&self) Result<Option<Received>, String>
```

#### `Received`

One message read from a channel.

```foundation
struct Received
```

Fields:

- `Source String`

  Holds the endpoint that sent it.
- `Destination String`

  Holds the endpoint it was sent to.
- `Namespace String`

  Holds the namespace it belongs to.
- `Payload String`

  Holds its text, empty for a binary message.
- `Binary bool`

  Says whether it carried bytes instead of text.

#### `Stream`

What a sender needs to know about its stream.

```foundation
struct Stream
```

Fields:

- `Ssrc u64`

  Holds the SSRC of the sender.
- `Payload u64`

  Holds the RTP payload type, such as `H264Payload()`.
- `Key own Bytes`

  Holds the 16-byte AES key of the OFFER.
- `Mask own Bytes`

  Holds the 16-byte IV mask of the OFFER.
- `Largest u64`

  Holds the largest RTP packet to write, such as `MaxPacket()`.

#### `Streamer`

The sending side of one Cast Streaming RTP stream: it encrypts and
packetizes frames, keeps them until the receiver acknowledges them,
and answers the receiver's RTCP feedback with retransmissions.

```foundation
struct Streamer
```

##### Methods

###### `Feedback`

Reads a compound RTCP packet from the receiver and returns the
packets it asks for again. `ntp` is the wall clock now, as in
`Report`, and gives the round trip.

```foundation
fn Feedback(&self, packet Bytes, ntp u64) Result<own Train, String>
```

###### `Frame`

Encrypts a frame, splits it into RTP packets and returns them.
`rtpTime` counts the frame's capture time in the stream's
timebase. The frame is kept until the receiver acknowledges it.

```foundation
fn Frame(&self, data Bytes, key bool, rtpTime u64) Result<own Train, String>
```

###### `InFlight`

Counts the frames sent and not yet acknowledged. A receiver ignores
frames more than 120 past the last one it played.

```foundation
fn InFlight(self) i32
```

###### `Kickstart`

Returns the last packet of the newest frame not yet acknowledged,
which tells a receiver that lost whole frames that they exist.

```foundation
fn Kickstart(&self) own Train
```

###### `Report`

Writes an RTCP Sender Report that maps `ntp`, a 64-bit NTP time of
the wall clock, to `rtpTime` in the stream's timebase. Send one
before the first frame and then a few times a second.

```foundation
fn Report(self, ntp u64, rtpTime u64) own Bytes
```

###### `RoundTrip`

Returns the round trip to the receiver in milliseconds, zero until
a receiver report tells it.

```foundation
fn RoundTrip(self) u64
```

###### `TakePictureLoss`

Says whether the receiver lost the picture and needs a key frame,
and forgets it.

```foundation
fn TakePictureLoss(&self) bool
```

#### `Train`

Packets to send, one after another.

```foundation
struct Train
```

##### Methods

###### `Count`

Counts the packets left.

```foundation
fn Count(self) u64
```

###### `Next`

Returns the next packet, nothing after the last one.

```foundation
fn Next(&self) Option<own Bytes>
```

#### `VideoOffer`

What a mirroring session offers to send: one H.264 video stream.

```foundation
struct VideoOffer
```

Fields:

- `Ssrc u64`

  Holds the SSRC the sender writes.
- `Key own Bytes`

  Holds the 16-byte AES key.
- `Mask own Bytes`

  Holds the 16-byte AES IV mask.
- `Width u64`

  Holds the width of the pictures.
- `Height u64`

  Holds the height of the pictures.
- `Rate u64`

  Holds the frames per second.
- `BitRate u64`

  Holds the highest bit rate, in bits per second.
- `Delay u64`

  Holds how long the receiver waits before it plays a frame, in
  milliseconds.

### Functions

#### `Close`

Returns the payload that closes a virtual connection.

```foundation
fn Close() String
```

#### `Connect`

Returns the payload that opens a virtual connection.

```foundation
fn Connect() String
```

#### `ConnectionNamespace`

Returns the namespace of virtual connections between endpoints.

```foundation
fn ConnectionNamespace() String
```

#### `H264Payload`

Returns the payload type of H.264 video in Cast Streaming.

```foundation
fn H264Payload() u64
```

#### `HeartbeatNamespace`

Returns the namespace of the PING and PONG that keep a channel open.

```foundation
fn HeartbeatNamespace() String
```

#### `Launch`

Returns the payload that launches `app` on the device.

```foundation
fn Launch(request u64, app String) String
```

#### `MaxMessage`

Returns the largest message a channel carries, without its length.

```foundation
fn MaxMessage() u64
```

#### `MaxPacket`

Returns the largest RTP packet that fits an Ethernet frame over IPv4.

```foundation
fn MaxPacket() u64
```

#### `Message`

Frames a text message for a channel: its length as four big-endian
bytes, then a CastMessage.

```foundation
fn Message(source String, destination String, namespace String, payload String) own Bytes
```

#### `MirroringApp`

Returns the application that shows a mirrored screen.

```foundation
fn MirroringApp() String
```

#### `NewInbox`

Starts an empty inbox.

```foundation
fn NewInbox() own Inbox
```

#### `NewStreamer`

Starts a sender for `stream`.

```foundation
fn NewStreamer($stream own Stream) Result<own Streamer, String>
```

#### `Offer`

Returns the OFFER of a mirroring session with one video stream.

```foundation
fn Offer(sequence u64, video VideoOffer) String
```

#### `Ping`

Returns the payload of a heartbeat PING.

```foundation
fn Ping() String
```

#### `PlatformEndpoint`

Returns the identifier of the platform endpoint of every device.

```foundation
fn PlatformEndpoint() String
```

#### `Pong`

Returns the payload that answers a PING.

```foundation
fn Pong() String
```

#### `ReadAnswer`

Reads the ANSWER to the OFFER numbered `sequence`.

```foundation
fn ReadAnswer(payload String, sequence u64) Result<Answer, String>
```

#### `ReadApplication`

Finds `app` in a RECEIVER_STATUS payload.

```foundation
fn ReadApplication(payload String, app String) Option<Application>
```

#### `ReceiverNamespace`

Returns the namespace that launches and stops applications.

```foundation
fn ReceiverNamespace() String
```

#### `Stop`

Returns the payload that stops the application of `session`.

```foundation
fn Stop(request u64, session String) String
```

#### `StreamingNamespace`

Returns the namespace of the OFFER and ANSWER of Cast Streaming.

```foundation
fn StreamingNamespace() String
```

#### `TypeOf`

Returns the `type` of a message payload, empty when it has none.

```foundation
fn TypeOf(payload String) String
```
