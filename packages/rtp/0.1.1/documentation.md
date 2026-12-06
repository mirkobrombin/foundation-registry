# Foundation API Reference

## Package `rtp`

### Types

#### `Feedback`

What a receiver asked of a sender in one RTCP compound packet.

```foundation
struct Feedback
```

Fields:

- `KeyFrame bool`

  Tells whether a PLI or a FIR asked for a new key frame.
- `Lost u64`

  Counts the packets that generic NACKs reported lost.
- `FractionLost u64`

  Holds the largest fraction lost a receiver report gave, out of 256.
- `Jitter u64`

  Holds the largest interarrival jitter a receiver report gave, in
  timestamp units.

#### `Packetizer`

Writes RTP packets of one stream: one payload type, one SSRC, sequence
numbers that follow each other.

```foundation
struct Packetizer
```

##### Methods

###### `H264`

Splits an H.264 access unit in Annex B form into packets (RFC 6184,
packetization mode 1): a NAL unit that fits goes whole, a larger one
in FU-A fragments. The last packet carries the marker bit.
`timestamp` is on the 90 kHz clock.

```foundation
fn H264(&self, unit Bytes, timestamp u64) Result<own Packets, String>
```

###### `Sequence`

Returns the sequence number the next packet takes.

```foundation
fn Sequence(self) u64
```

###### `Transport`

Splits MPEG transport stream packets into RTP packets (RFC 2250):
as many whole 188-byte packets as fit the MTU, seven at most, which
is what Wi-Fi Display receivers expect. The marker bit stays clear.
`timestamp` is on the 90 kHz clock.

```foundation
fn Transport(&self, stream Bytes, timestamp u64) Result<own Packets, String>
```

#### `Packets`

Several packets packed one after the other, each behind its 2-byte
length.

```foundation
struct Packets
```

##### Methods

###### `At`

Returns a packet by its position.

```foundation
fn At(self, index u64) Result<own Bytes, String>
```

###### `Len`

Returns how many packets there are.

```foundation
fn Len(self) u64
```

### Functions

#### `NewPacketizer`

Starts a stream with a payload type, an SSRC, the first sequence number
and the largest packet to write.

```foundation
fn NewPacketizer(payloadType u64, ssrc u64, sequence u64, mtu u64) Result<own Packetizer, String>
```

#### `ReadFeedback`

Reads the feedback for the stream `ssrc` from an RTCP compound packet:
PLI and FIR (RFC 4585, RFC 5104), generic NACK and receiver reports.

```foundation
fn ReadFeedback(packet Bytes, ssrc u64) Result<Feedback, String>
```

#### `SenderReport`

Writes an RTCP sender report without report blocks (RFC 3550, section
6.4.1). `ntp` is the 64-bit NTP time the RTP `timestamp` stands for.

```foundation
fn SenderReport(ssrc u64, ntp u64, timestamp u64, packets u64, octets u64) own Bytes
```
