# Foundation API Reference

## Package `http2`

### Types

#### `Answer`

The way back to a client. When it is dropped before all was sent, the client
is told that something went wrong here.

```foundation
struct Answer
```

##### Methods

###### `Clone`

Returns another way to the same client, for a task that answers too. The
client is told that something went wrong when all of them are dropped too
early.

```foundation
fn Clone(self) Answer
```

###### `Data`

Sends a piece of the body. The task ends when the client has room for
it, so whoever waits for it does not fill the memory.

```foundation
fn Data(self, $data Octets) Task<Result<void, Error>>
```

###### `End`

Says that this was all.

```foundation
fn End(self) Task<Result<void, Error>>
```

###### `EndWith`

Says that this was all, with some lines after the body.

```foundation
fn EndWith(self, trailers Headers) Task<Result<void, Error>>
```

###### `Head`

Sends the number that tells what came of it, such as 200, and the lines
before the body. This comes first, and only once.

```foundation
fn Head(self, status u64, headers Headers) Task<Result<void, Error>>
```

###### `Send`

Sends a whole answer.

```foundation
fn Send(self, status u64, headers Headers, $data Octets) Task<Result<void, Error>>
```

#### `Call`

A request that a client has sent to a server.

```foundation
struct Call
```

Fields:

- `Method String`

  Holds the method, such as `GET`.
- `Path String`

  Holds the path and the query, such as `/a?b=c`.
- `Host String`

  Holds the name of the server as the client knows it.
- `Headers Headers`

  Holds the lines before the body.
- `Parts Receiver<Part>`

  Gives the body, piece by piece. The client is told to go on as they are
  taken.
- `Reading Task<void>`

  Holds the task that brings the body. Keep it as long as `Parts`.
- `Answer Answer`

  Sends the answer.

#### `Client`

Asks servers, with one connection for all requests to the same one.

```foundation
struct Client
```

Fields:

- `Handle Handle`

  Sends requests.

##### Methods

###### `Close`

Closes the connections. It waits until all clones of the handle are gone
and all answers have come.

```foundation
fn Close($self) Task<void>
```

#### `Config`

Tells how a server behaves.

```foundation
struct Config
```

Fields:

- `Host String`

  Holds the address of this machine that the server listens on, such as
  `0.0.0.0` for all of them.
- `Port u64`

  Holds the port, or 0 to let the system choose one.
- `Secure Option<Config>`

  Holds the certificate and the key, or nothing to speak without TLS.
  Browsers want TLS. Without it, clients must know that this is HTTP/2.
- `Patience Duration`

  Holds how long a client may take for its first words, and for a sign of
  life while it has requests open.
- `IdleTime Duration`

  Holds how long a connection without requests is kept.
- `Streams u64`

  Counts the requests that a client may have open on a connection.
- `Window usize`

  Counts the bytes of a body that may come before they are taken. All
  requests of a connection together may have sixteen times as many.
- `Headers usize`

  Counts the bytes that the headers of a request may have.

##### Methods

###### `Copy`

Returns the same settings again.

```foundation
fn Copy(self) Config
```

#### `Flow`

An answer that comes piece by piece.

```foundation
struct Flow
```

Fields:

- `Parts Receiver<Part>`

  Gives the pieces, in order. The server is told to go on as they are
  taken.
- `Sending Task<void>`

  Holds the task that sends the request. Keep it as long as `Parts`. When
  both are dropped before the end, the server is told to stop.

#### `Handle`

Sends requests, any number at the same time. Give each task a clone of it.

```foundation
struct Handle
```

##### Methods

###### `Clone`

Returns another handle to the same client.

```foundation
fn Clone(self) Handle
```

###### `Flow`

Sends a request and gives the answer piece by piece. When the body of
the request comes in pieces too, both sides can speak at the same time.
A server may be silent for as long as it likes, as long as it is there.

```foundation
fn Flow(self, $request Request) Flow
```

###### `Send`

Sends a request and waits for the whole answer. The server may take the
patience of the client for each piece of it.

```foundation
fn Send(self, $request Request) Task<Result<Response, Error>>
```

#### `Head`

The start of an answer.

```foundation
struct Head
```

Fields:

- `Status u64`

  Holds the number that tells what came of it, such as 200 or 404.
- `Headers Headers`

  Holds the lines before the body.

#### `Response`

A whole answer.

```foundation
struct Response
```

Fields:

- `Status u64`

  Holds the number that tells what came of it, such as 200 or 404.
- `Headers Headers`

  Holds the lines before the body.
- `Body Octets`

  Holds the body.
- `Trailers Headers`

  Holds the lines after the body. Most answers have none.

##### Methods

###### `IsFine`

Tells whether the server did what was asked.

```foundation
fn IsFine(self) bool
```

###### `Text`

Returns the body as a text, or nothing when it is not UTF-8.

```foundation
fn Text(self) Option<String>
```

#### `Running`

The tasks of a server.

```foundation
struct Running
```

##### Methods

###### `Close`

Stops to listen, tells the clients to ask elsewhere, and waits until all
requests are answered. Go on to take `Calls` meanwhile, or drop them so
that those fail that nobody has taken.

```foundation
fn Close($self) Task<void>
```

#### `Server`

A server that takes requests from any number of clients at once.

```foundation
struct Server
```

Fields:

- `Port u64`

  Holds the port that it listens on, which is of use when the system has
  chosen it.
- `Calls Receiver<Call>`

  Gives the requests, from all connections. Start a task for each of them,
  so that a slow one does not hold up the others.
- `Running own Running`

  Holds the tasks of the server. Keep it as long as the server shall run.

#### `Whole`

A whole body.

```foundation
struct Whole
```

Fields:

- `Body Octets`

  Holds all bytes.
- `Trailers Headers`

  Holds the lines after them. Most bodies have none.

### Enums

#### `Error`

Tells why there is no answer, or why something could not be sent.

```foundation
enum Error
```

Variants:

- `Invalid(reason String)`

  The request cannot be sent as it is, for the reason given.
- `Network(error Error)`

  The connection failed.
- `Damaged(reason String)`

  The other side does not speak HTTP/2 as it should, for the reason given.
- `Reset(code u64)`

  The other side ended this exchange. The number is one of RFC 9113, such
  as 8 when it is not needed any more.
- `Refused`

  The server has done nothing with the request, so it can be sent again.
- `TooLarge`

  The body is larger than allowed.
- `Gone`

  The client, the server or the exchange is over.

#### `Part`

A piece of what the other side sends.

```foundation
enum Part
```

Variants:

- `Head(head Head)`

  Comes first, but only for a client.
- `Data(data Octets)`

  Holds bytes of the body.
- `End(trailers Headers)`

  Tells that all has come, with the lines after the body, if there are
  some. This is the last piece.
- `Failed(error Error)`

  Tells what went wrong. This is the last piece.

### Functions

#### `At`

Returns the usual settings of a server: up to 128 requests at once on a
connection, a MiB for each before they are taken, and 64 KiB of headers.

```foundation
fn At(host String, port u64) Config
```

#### `Gather`

Waits for a whole body, such as that of a request to a server. It fails when
there are more bytes than the limit.

```foundation
fn Gather($parts Receiver<Part>, limit usize) Task<Result<Whole, Error>>
```

#### `Listen`

Starts a server.

```foundation
fn Listen(config Config) Result<Server, Error>
```

#### `Open`

Makes a client with the settings of `fetch`. It connects when there is
something to ask. `Idle` has no meaning here, for one connection is enough.

```foundation
fn Open(config Config) own Client
```

#### `Reason`

Returns an error in words.

```foundation
fn Reason(error Error) String
```
