# Foundation API Reference

## Package `pulse`

### Types

#### `Client`

A connection to a sound server that speaks the PulseAudio native
protocol, such as PulseAudio itself or pipewire-pulse.

```foundation
struct Client
```

Fields:

- `Version u32`

  Holds the protocol version both sides speak.
- `Problem u32`

  Holds the error code of the last refused request.

##### Methods

###### `Descriptor`

The descriptor to watch with a poller, to call `Poll` when the
server sent something.

```foundation
fn Descriptor(self) i32
```

###### `Play`

Opens a stream that plays to the sink `PULSE_SINK` names, or to the
default one, aiming at `latency` bytes of buffered samples. The
first `Request` event of the stream says how much the server wants
right away.

```foundation
fn Play(&self, spec Spec, name String, latency u32) Result<Stream, Error>
```

###### `Poll`

Reads what the server sent without waiting and returns the events
so far, in order.

```foundation
fn Poll(&self) Result<own Queue<Event>, Error>
```

###### `Record`

Opens a stream that records from the source `PULSE_SOURCE` names,
or from the default one, in pieces of about `fragment` bytes that
`TakeRecorded` hands over as they come.

```foundation
fn Record(&self, spec Spec, name String, fragment u32) Result<Stream, Error>
```

###### `Stop`

Ends a stream; samples not played yet are dropped.

```foundation
fn Stop(&self, stream Stream) Result<void, Error>
```

###### `StopRecording`

Ends a recording stream.

```foundation
fn StopRecording(&self, stream Stream) Result<void, Error>
```

###### `TakeRecorded`

Hands over the next piece of samples a recording stream brought,
read by `Poll` or while waiting for a reply.

```foundation
fn TakeRecorded(&self) Option<own Recorded>
```

###### `Write`

Hands samples to a stream. Write no more than its `Request` events
asked for, or the server drops what does not fit.

```foundation
fn Write(&self, stream Stream, samples Bytes) Result<void, Error>
```

#### `Event`

Something the server said about a stream.

```foundation
struct Event
```

Fields:

- `Kind EventKind`

  Says what happened.
- `Channel u32`

  Names the stream, as `Stream.Channel` does.
- `Bytes u64`

  Holds how many bytes a `Request` asks for, and 0 otherwise.

#### `Property`

A property of a client or a stream, such as "application.name".

```foundation
struct Property
```

Fields:

- `Key String`

  Names the property.
- `Value String`

  Holds its value as text.

#### `Recorded`

Samples a recording stream brought.

```foundation
struct Recorded
```

Fields:

- `Channel u32`

  Names the stream, as `Stream.Channel` does.
- `Samples own Bytes`

  Holds the samples, interleaved as the stream's spec says.

#### `Spec`

The shape of the samples: signed 16-bit little-endian at `Rate` frames
a second, `Channels` interleaved.

```foundation
struct Spec
```

Fields:

- `Rate u32`

  Holds the frames a second, such as 48000.
- `Channels u8`

  Holds how many samples make a frame, such as 2 for stereo.

#### `Stream`

A playback stream: samples written to its channel go to a sink.

```foundation
struct Stream
```

Fields:

- `Channel u32`

  Names the stream in what the client and the server send.
- `Index u32`

  Identifies the stream among the server's sink inputs.

### Enums

#### `Error`

Tells why talking to the sound server failed.

```foundation
enum Error
```

Variants:

- `Unreachable`

  The socket could not be reached.
- `Closed`

  The server closed the connection.
- `Broken`

  A message could not be written or read whole.
- `Refused`

  The server refused a request; `Client.Problem` holds its code.
- `Unsupported`

  The server speaks a protocol older than version 13.
- `TimedOut`

  No answer came in time.
- `Failed`

  The system failed on the socket.

#### `EventKind`

What the server tells about a stream between replies.

```foundation
enum EventKind
```

Variants:

- `Request`

  The server wants `Bytes` more bytes of samples.
- `Underflow`

  The stream ran out of samples and plays silence.
- `Overflow`

  More samples came than the stream holds.
- `Killed`

  The server ended the stream.

### Functions

#### `Connect`

Connects to the session's sound server as the named application.

```foundation
fn Connect(name String) Result<own Client, Error>
```

#### `ConnectTo`

Connects to the sound server on a socket as the named application.
Requests wait at most the given milliseconds for their reply.

```foundation
fn ConnectTo(path String, name String, milliseconds u64) Result<own Client, Error>
```

#### `Describe`

Says in words what went wrong.

```foundation
fn Describe(error Error) String
```

#### `FromDescriptor`

Introduces the named application on a socket already connected to a
sound server. The client owns and closes the descriptor, also when
this fails.

Writes to a server that went away must fail rather than end the
program, so this makes broken pipes fail with EPIPE for the whole
process, as `linux.IgnoreBrokenPipes` does.

```foundation
fn FromDescriptor(descriptor i32, name String, milliseconds u64) Result<own Client, Error>
```

#### `SessionSocket`

Finds the socket of the session's sound server, from `PULSE_SERVER`
when it names a local socket and otherwise from `XDG_RUNTIME_DIR`.

```foundation
fn SessionSocket() String
```
