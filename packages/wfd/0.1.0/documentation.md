# Foundation API Reference

## Package `wfd`

### Types

#### `Choice`

The video stream a source settles on: a mode, the profile bit and the
level bit of `wfd_video_formats`.

```foundation
struct Choice
```

Fields:

- `Mode Mode`

  The resolution and frame rate.
- `Profile u64`

  `ConstrainedHigh` or `ConstrainedBaseline`.
- `Level u64`

  The level bit: 1 for 3.1, 2 for 3.2, 4 for 4, 16 for 4.2.

##### Methods

###### `Format`

Writes the value of `wfd_video_formats` that names this choice and
nothing else.

```foundation
fn Format(self) String
```

#### `Message`

One RTSP message: a request when `Method` is set, a response otherwise.

```foundation
struct Message
```

Fields:

- `Method String`

  The method of a request, such as `OPTIONS`.
- `Target String`

  The target of a request, such as `*` or an `rtsp://` address.
- `Status u64`

  The status code of a response.
- `Head String`

  The header lines, without the first line.
- `Body String`

  The body, as long as `Content-Length` says.

##### Methods

###### `Header`

Returns the value of a header, the first one whose name matches
without regard to case; nothing when it is missing.

```foundation
fn Header(self, name String) String
```

###### `IsRequest`

Tells whether the message is a request.

```foundation
fn IsRequest(self) bool
```

###### `Sequence`

Returns the sequence number the message carries, 0 without one.

```foundation
fn Sequence(self) u64
```

#### `Mode`

One resolution and frame rate a receiver takes, and where it sits in
the tables.

```foundation
struct Mode
```

Fields:

- `Table u64`

  The table the mode is in: `CeaTable`, `VesaTable` or
  `HandheldTable`.
- `Index u64`

  The bit of the mode in its table.
- `Width u64`

  The width in pixels.
- `Height u64`

  The height in pixels.
- `Rate u64`

  The frames a second.

#### `Source`

The source side of a Wi-Fi Display session over the RTSP connection a
receiver opened: capability exchange, the trigger of the session and
its keepalives. Sockets stay with the caller, which hands over what the
receiver sent and writes back what this returns.

```foundation
struct Source
```

##### Methods

###### `Chosen`

Returns the stream the source settled on; only meaningful once the
receiver plays.

```foundation
fn Chosen(self) Choice
```

###### `Ended`

Tells whether the receiver tore the session down.

```foundation
fn Ended(self) bool
```

###### `KeepAlive`

Writes the keepalive a source sends while the session lives, every
few seconds less than `SessionTimeout`.

```foundation
fn KeepAlive(&self) String
```

###### `Playing`

Tells whether the receiver asked to play and not to pause since.

```foundation
fn Playing(self) bool
```

###### `ReceiverPort`

Returns the UDP port the receiver takes the stream on.

```foundation
fn ReceiverPort(self) u64
```

###### `Start`

Writes the first request, which the source sends as soon as the
receiver connects.

```foundation
fn Start(&self) String
```

###### `Take`

Takes what the receiver sent and returns what to write back, which
may be nothing. Fails when the receiver refuses the session or
speaks something else.

```foundation
fn Take(&self, data String) Result<String, String>
```

###### `TakeKeyRequest`

Tells once whether a key frame is due: when play starts and when the
receiver asks for one.

```foundation
fn TakeKeyRequest(&self) bool
```

###### `Teardown`

Writes the request that asks the receiver to tear the session down;
it answers with a TEARDOWN of its own.

```foundation
fn Teardown(&self) String
```

#### `Taken`

What `Next` found at the front of the bytes received so far.

```foundation
struct Taken
```

Fields:

- `Found bool`

  Whether a whole message was there.
- `Message Message`

  The message, when one was found.
- `Rest String`

  What follows the message, or everything while none was found.

### Functions

#### `CeaTable`

The table of CEA resolutions in `wfd_video_formats`.

```foundation
fn CeaTable() u64
```

#### `Choose`

Settles on the stream to send a receiver whose `wfd_video_formats` is
`formats`, for a picture of `width` by `height`: Constrained High when
the receiver decodes it, then the mode of exactly that size, else the
largest of the same shape that fits, else the largest that fits, else
the smallest; 30 frames a second before 60, and always one whose level
the receiver reaches.

```foundation
fn Choose(formats String, width u64, height u64) Result<Choice, String>
```

#### `ConstrainedBaseline`

The profile bit of Constrained Baseline in `wfd_video_formats`.

```foundation
fn ConstrainedBaseline() u64
```

#### `ConstrainedHigh`

The profile bit of Constrained High in `wfd_video_formats`.

```foundation
fn ConstrainedHigh() u64
```

#### `ControlPort`

The TCP port a Wi-Fi Display source listens on for its receiver.

```foundation
fn ControlPort() u64
```

#### `HandheldTable`

The table of handheld resolutions in `wfd_video_formats`.

```foundation
fn HandheldTable() u64
```

#### `Names`

Tells whether a parameters body names `name`, with or without a value.

```foundation
fn Names(body String, name String) bool
```

#### `NewSource`

Starts a session with a receiver: `host` is the source's own address on
the link, the picture is `width` by `height`, the stream leaves from UDP
`serverPort`, and `session` is the identifier the receiver echoes.

```foundation
fn NewSource(host String, width u64, height u64, serverPort u64, session String) own Source
```

#### `Next`

Takes the first whole message out of `data`; `Found` stays false while
part of it has not arrived.

```foundation
fn Next(data String) Result<Taken, String>
```

#### `Parameter`

Reads `text/parameters`: one `name: value` per line. Returns the value
of `name`, nothing when the body does not hold it.

```foundation
fn Parameter(body String, name String) String
```

#### `SessionTimeout`

How many seconds a session lives without a keepalive.

```foundation
fn SessionTimeout() u64
```

#### `VesaTable`

The table of VESA resolutions in `wfd_video_formats`.

```foundation
fn VesaTable() u64
```
