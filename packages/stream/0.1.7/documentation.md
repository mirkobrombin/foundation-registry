# Foundation API Reference

## Package `stream`

### Types

#### `Line`

A line, and the stream that it came from.

```foundation
struct Line
```

Fields:

- `Stream own Stream`

  Holds the stream for the next step.
- `Data Octets`

  Holds the line without the line feed, and without a carriage return
  before it.

#### `Listening`

A task that listens to the network. Dropping it ends the connection.

```foundation
struct Listening
```

#### `Live`

A stream that listens all the time. A task can wait in one `select` for
`Arrivals` and for its own work, which it needs when the other side speaks
without being asked.

```foundation
struct Live
```

Fields:

- `Stream own Stream`

  Holds the stream for writing. `More` and what builds on it fail, for
  bytes come only through `Arrivals`.
- `Arrivals Receiver<Arrival>`

  Gives what comes from the network, in order.
- `Listening own Listening`

  Holds the task that listens.

#### `Stream`

One side of a connection, with or without TLS. Every step takes the stream
and gives it back when it worked.

```foundation
struct Stream
```

Fields:

- `Held Octets`

  Holds what the other side sent, from `From` on. What stands before was
  read already.
- `From usize`

  Tells where the unread bytes start.
- `Timeout Duration`

  Holds how long each step may take.

##### Methods

###### `At`

Returns an unread byte. There must be more than `index` of them.

```foundation
fn At(self, index usize) u64
```

###### `Close`

Ends the connection in good order.

```foundation
fn Close($self) Task<void>
```

###### `Enter`

Takes what came through `Arrivals`. With TLS there may be nothing to
read afterwards, for some bytes are only for the session.

```foundation
fn Enter($self, $arrival Arrival) Task<Result<own Stream, Error>>
```

###### `IsSecure`

Tells whether TLS protects the stream.

```foundation
fn IsSecure(self) bool
```

###### `Len`

Counts the unread bytes that are there.

```foundation
fn Len(self) usize
```

###### `Line`

Reads a line that ends with a line feed. It may have as many bytes as
the limit says.

```foundation
fn Line($self, limit usize) Task<Result<Line, Error>>
```

###### `Listen`

Starts to listen all the time.

```foundation
fn Listen($self) Result<Live, Error>
```

###### `ListenWith`

Starts to listen, and holds so many arrivals until somebody takes them.
When there are more, the other side has to wait. A protocol that itself
bounds what may come takes many, so that both sides can always write.

```foundation
fn ListenWith($self, room u64) Result<Live, Error>
```

###### `More`

Waits for more bytes, at least one.

```foundation
fn More($self) Task<Result<own Stream, Error>>
```

###### `MoreWithin`

Waits for more bytes, but only for some time. A stream on which nothing
came is as good as before.

```foundation
fn MoreWithin($self, patience Duration) Task<Result<Waited, Error>>
```

###### `Need`

Waits until as many unread bytes are there.

```foundation
fn Need($self, count usize) Task<Result<own Stream, Error>>
```

###### `PeerCertificate`

Returns the certificate of the other side in DER. Without TLS, or
without a certificate, there are no bytes.

```foundation
fn PeerCertificate(self) Octets
```

###### `Protocol`

Returns the protocol that both sides chose with TLS, or nothing.

```foundation
fn Protocol(self) String
```

###### `SecureAs`

Starts TLS as the server.

```foundation
fn SecureAs($self, $config Config) Task<Result<own Stream, Error>>
```

###### `SecureTo`

Starts TLS as the client. There must be no unread bytes, for somebody in
between could have put them there.

```foundation
fn SecureTo($self, $config Config) Task<Result<own Stream, Error>>
```

###### `Skip`

Goes over unread bytes.

```foundation
fn Skip(&self, count usize) void
```

###### `Take`

Returns the first unread bytes and goes over them.

```foundation
fn Take(&self, count usize) Octets
```

###### `Write`

Sends bytes, and waits until the system has taken all.

```foundation
fn Write($self, $data Octets) Task<Result<own Stream, Error>>
```

#### `Target`

Where to connect to.

```foundation
struct Target
```

Fields:

- `Host String`

  Holds a name or an address, or the path of a socket on this machine when
  it starts with a stroke, such as `/run/postgresql/.s.PGSQL.5432`.
- `Port u64`

  Holds the port. For a socket it does not matter.
- `Timeout Duration`

  Holds how long connecting, and each later step, may take.
- `Secure Option<Config>`

  Holds the settings of TLS when it starts right away.

#### `Waited`

What came of waiting, and the stream to go on with.

```foundation
struct Waited
```

Fields:

- `Stream own Stream`

  Holds the stream for the next step.
- `IsQuiet bool`

  Tells that nothing came in time.

### Enums

#### `Arrival`

What came from the network while a task did something else.

```foundation
enum Arrival
```

Variants:

- `Data(value Octets)`

  Holds bytes for `Enter`.
- `End(reason Error)`

  Tells why nothing more comes.

#### `Error`

Tells why something with a stream did not work. The stream is closed then.

```foundation
enum Error
```

Variants:

- `InvalidAddress`

  The host or the port cannot be right.
- `ResolveFailed`

  The name of the host is not known.
- `Refused`

  Nobody listens there.
- `Closed`

  The other side has ended the connection.
- `Cancelled`

  The task was cancelled.
- `Timeout`

  It took longer than the stream allows.
- `TooLarge`

  The other side sent more than is allowed.
- `Io`

  The network failed in another way.
- `Secure(reason String)`

  TLS failed, for the reason given.

### Functions

#### `CopyError`

Returns the same error once more, for several who want to know.

```foundation
fn CopyError(error Error) Error
```

#### `Dial`

Connects, and starts TLS when the target asks for it.

```foundation
fn Dial($target Target) Task<Result<own Stream, Error>>
```

#### `Over`

Makes a stream of a connection that is there already, such as one that a
server has accepted.

```foundation
fn Over($connection own TcpConnection, patience Duration) Result<own Stream, Error>
```

#### `Reason`

Returns an error in words.

```foundation
fn Reason(error Error) String
```

#### `Rest`

Waits for some time, such as before the next try to connect. Gives false
when the task shall end instead.

```foundation
fn Rest(patience Duration) Task<bool>
```

#### `SecureTo`

Returns a target with TLS and the usual checks.

```foundation
fn SecureTo(host String, port u64) Target
```

#### `To`

Returns a target without TLS, with half a minute for each step.

```foundation
fn To(host String, port u64) Target
```
