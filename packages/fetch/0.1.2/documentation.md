# Foundation API Reference

## Package `fetch`

### Types

#### `Client`

Asks servers over connections that it keeps for the next request.

```foundation
struct Client
```

Fields:

- `Handle Handle`

  Sends requests.

##### Methods

###### `Close`

Closes the connections. It waits until all clones of the handle are gone.

```foundation
fn Close($self) Task<void>
```

#### `Config`

Tells how a client connects.

```foundation
struct Config
```

Fields:

- `Patience Duration`

  Holds how long connecting may take, and each time of waiting for the
  server.
- `Idle usize`

  Counts the connections to one server that may wait for the next request.
- `IdleTime Duration`

  Holds how long they wait.
- `Socket String`

  Holds the path of a socket on this machine that all requests go through,
  whatever their address says, or nothing. Services such as Docker listen
  so. Addresses still need a host, such as `http://localhost/info`.
- `Roots String`

  Holds the certificates that are trusted, as PEM. When it is empty, those
  of the system are.
- `IsUnchecked bool`

  Tells whether any certificate is taken. Then anybody in between can read
  and change everything, so this is only for tests.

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

  Gives the pieces, in order. Dropping it ends the connection when there
  is more to come.
- `Sending Task<void>`

  Holds the task that sends the request. Keep it as long as `Parts`.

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

Sends a request and gives the answer piece by piece, however large it is.

```foundation
fn Flow(self, $request Request) Flow
```

###### `Send`

Sends a request and waits for the whole answer.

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
- `Address String`

  Holds where the answer came from, which may be another address than the
  one asked for.

#### `Header`

A line before a body.

```foundation
struct Header
```

Fields:

- `Name String`

  Holds the name. Capital letters make no difference.
- `Value String`

  Holds the value.

#### `Headers`

The lines before a body, in their order.

```foundation
struct Headers
```

##### Methods

###### `Add`

Adds a line, even when there is one with this name.

```foundation
fn Add(&self, name String, value String) void
```

###### `At`

Returns the value of the first line with a name.

```foundation
fn At(self, name String) Option<String>
```

###### `Copy`

Returns the same lines again.

```foundation
fn Copy(self) Headers
```

###### `Each`

Shows all lines, also those with the same name.

```foundation
fn Each(self, visit fn(String, String) void) void
```

###### `Len`

Counts the lines.

```foundation
fn Len(self) usize
```

###### `Remove`

Takes all lines with a name away.

```foundation
fn Remove(&self, name String) void
```

###### `Set`

Puts a line in place of all those with this name.

```foundation
fn Set(&self, name String, value String) void
```

#### `Request`

What is asked of a server.

```foundation
struct Request
```

Fields:

- `Method String`

  Holds the method, such as `GET`.
- `Address String`

  Holds the whole address, such as `https://example.com/a?b=c`. It is sent
  as it is, so what has a meaning in addresses needs its escapes.
- `Headers Headers`

  Holds the lines before the body. `Host`, `Content-Length` and those about
  the connection come by themselves.
- `Body Body`

  Holds what is sent.
- `Limit usize`

  Counts the bytes that `Send` takes at most for an answer.
- `Links usize`

  Counts how many times to go on when the server says that something is at
  another address. The answer after that many is the one that says so.

##### Methods

###### `Fault`

Tells why a request cannot be sent, if so.

```foundation
fn Fault(self) Option<Error>
```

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
- `Address String`

  Holds where the answer came from, which may be another address than the
  one asked for.
- `Body Octets`

  Holds the body.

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

#### `Route`

Where a request goes. Other versions of HTTP need it too.

```foundation
struct Route
```

Fields:

- `Host String`

  Holds the name or the address of the server.
- `Port u64`

  Holds its port.
- `IsSecure bool`

  Tells whether there is TLS.
- `Name String`

  Holds what the line `Host` says.
- `Path String`

  Holds the path and the query.

##### Methods

###### `Key`

Tells one server from another.

```foundation
fn Key(self) String
```

###### `Target`

Returns how to connect to it. The protocol is what is asked for within
TLS, such as `http/1.1`.

```foundation
fn Target(self, config Config, protocol String) Target
```

#### `Source`

Where the pieces of a body come from.

```foundation
struct Source
```

Fields:

- `Feed Receiver<Feed>`

  Gives the pieces.
- `Size Option<u64>`

  Counts all their bytes, when that is known. Some servers want to know it
  before.

### Enums

#### `Body`

What a request sends.

```foundation
enum Body
```

Variants:

- `Empty`

  Nothing.
- `Whole(data Octets)`

  Some bytes.
- `Pieces(source Source)`

  Bytes that come piece by piece, and do not have to fit in memory.

#### `Error`

Tells why there is no answer. An answer that says that something is wrong is
none of these: look at its `Status`.

```foundation
enum Error
```

Variants:

- `Invalid(reason String)`

  The request cannot be sent as it is, for the reason given.
- `Network(error Error)`

  The connection failed.
- `Damaged(reason String)`

  The server does not speak HTTP as it should, for the reason given.
- `TooLarge`

  The body is larger than the request allows.
- `Gone`

  The client was closed.

#### `Feed`

A piece of a body that is sent.

```foundation
enum Feed
```

Variants:

- `Data(data Octets)`

  Holds some bytes.
- `End`

  Tells that this was all. When the sender is dropped before, the request
  fails, and the server knows that something is missing.

#### `Part`

A piece of an answer.

```foundation
enum Part
```

Variants:

- `Head(head Head)`

  Comes first.
- `Data(data Octets)`

  Holds bytes of the body.
- `End`

  Tells that all has come. This is the last piece.
- `Failed(error Error)`

  Tells what went wrong. This is the last piece.

### Functions

#### `Get`

Makes a request to get something.

```foundation
fn Get(address String) Request
```

#### `IsRepeatable`

Tells whether doing it twice is the same as doing it once, so that it can be
asked again when a connection was lost.

```foundation
fn IsRepeatable(method String) bool
```

#### `New`

Makes a request without a body. Its answer may have 64 MiB and it follows up
to ten links.

```foundation
fn New(method String, address String) Request
```

#### `NewHeaders`

Starts without lines.

```foundation
fn NewHeaders() Headers
```

#### `Open`

Makes a client. It connects when there is something to ask.

```foundation
fn Open(config Config) own Client
```

#### `Post`

Makes a request that sends something, whose kind is such as
`application/json`.

```foundation
fn Post(address String, kind String, data Octets) Request
```

#### `Reason`

Returns an error in words.

```foundation
fn Reason(error Error) String
```

#### `RouteOf`

Reads where an address leads.

```foundation
fn RouteOf(address String) Result<Route, Error>
```

#### `Usual`

Returns the usual settings: half a minute of patience, and up to eight
connections that wait for a minute.

```foundation
fn Usual() Config
```
