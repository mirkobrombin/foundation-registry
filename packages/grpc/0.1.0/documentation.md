# Foundation API Reference

## Package `grpc`

### Types

#### `Answer`

The way back to a client. Wait for each step before the next one. When it is
dropped before the end, the client is told that something went wrong here.

```foundation
struct Answer
```

##### Methods

###### `Begin`

Sends metadata before the first message. Without it, the first message
comes with none.

```foundation
fn Begin(&self, metadata Headers) Task<Result<void, Status>>
```

###### `End`

Ends the call.

```foundation
fn End(&self, status Status) Task<Result<void, Status>>
```

###### `Reply`

Sends the only message and ends the call well.

```foundation
fn Reply(&self, message Octets) Task<Result<void, Status>>
```

###### `Send`

Sends a message. The task ends when the client has room for it.

```foundation
fn Send(&self, message Octets) Task<Result<void, Status>>
```

#### `Call`

A call that a client makes.

```foundation
struct Call
```

Fields:

- `Method String`

  Holds the service and its method, such as `helloworld.Greeter/SayHello`.
  Answer those that the server does not have with `Unimplemented`.
- `Metadata Headers`

  Holds what else the client has said.
- `Timeout Option<Duration>`

  Holds how long the client will wait, or nothing when it waits for as long
  as it takes.
- `Events Receiver<Event>`

  Gives the messages of the client. Its end comes when there are no more,
  or tells why the call is over.
- `Reading Task<void>`

  Holds the task that brings the messages. Keep it as long as `Events`.
- `Answer Answer`

  Sends the answer.

#### `Client`

Calls methods of one server over one connection.

```foundation
struct Client
```

Fields:

- `Handle Handle`

  Calls methods.

##### Methods

###### `Close`

Closes the connection. It waits until all clones of the handle are gone
and all calls have ended.

```foundation
fn Close($self) Task<void>
```

#### `Config`

Tells how a client reaches a server.

```foundation
struct Config
```

Fields:

- `Address String`

  Holds the address of the server, such as `https://example.com` or
  `http://localhost:50051`.
- `Fetch Config`

  Holds how to connect.
- `Limit usize`

  Counts the bytes that a message from the server may have.
- `IsPacked bool`

  Tells whether messages are packed with gzip, which is only of use for
  those that repeat themselves. Servers must know gzip then.

##### Methods

###### `Copy`

Returns the same settings again.

```foundation
fn Copy(self) Config
```

#### `Flow`

A call whose messages come and go one by one.

```foundation
struct Flow
```

Fields:

- `Sends Sender<Octets>`

  Takes the messages. Dropping it says that there are no more, and the
  server may still answer.
- `Events Receiver<Event>`

  Gives what the server says.
- `Working Task<void>`

  Holds the task that does the work. Keep it as long as the others.
  Dropping all of them ends the call.

#### `Handle`

Calls methods, any number at the same time. Give each task a clone of it.

```foundation
struct Handle
```

##### Methods

###### `Ask`

Sends a message and waits for the answer to it.

```foundation
fn Ask(self, $request Request, $message Octets) Task<Result<Reply, Status>>
```

###### `Clone`

Returns another handle to the same client.

```foundation
fn Clone(self) Handle
```

###### `Flow`

Starts a call whose messages come and go one by one.

```foundation
fn Flow(self, $request Request) Flow
```

#### `Reply`

The answer to a call with one message on each side.

```foundation
struct Reply
```

Fields:

- `Message Octets`

  Holds the message, in the form that the service uses.
- `Metadata Headers`

  Holds what the server has said before it.
- `Trailers Headers`

  Holds what the server has said after it.

#### `Request`

What is said before the messages of a call.

```foundation
struct Request
```

Fields:

- `Method String`

  Holds the service and its method, such as `helloworld.Greeter/SayHello`.
- `Metadata Headers`

  Holds what else the server shall know, such as `authorization`. Names
  must have small letters, and end with `-bin` when their values are bytes,
  for which there is `AddBinary`.
- `Timeout Option<Duration>`

  Holds how long the call may take in all, or nothing when the client
  waits for as long as it takes. The server hears of it too.

#### `Running`

The tasks of a server.

```foundation
struct Running
```

##### Methods

###### `Close`

Stops to listen, tells the clients to ask elsewhere, and waits until all
calls have ended. Go on to take `Calls` meanwhile, or drop them so that
those fail that nobody has taken.

```foundation
fn Close($self) Task<void>
```

#### `Server`

A server that takes calls from any number of clients at once.

```foundation
struct Server
```

Fields:

- `Port u64`

  Holds the port that it listens on, which is of use when the system has
  chosen it.
- `Calls Receiver<Call>`

  Gives the calls, from all clients. Start a task for each of them, so
  that a slow one does not hold up the others.
- `Running own Running`

  Holds the tasks of the server. Keep it as long as the server shall run.

#### `ServerConfig`

Tells how a server behaves.

```foundation
struct ServerConfig
```

Fields:

- `Http Config`

  Holds where the server listens, whether with TLS, and what it bounds.
- `Limit usize`

  Counts the bytes that a message from a client may have.
- `IsPacked bool`

  Tells whether messages are packed with gzip for clients that know it.

##### Methods

###### `Copy`

Returns the same settings again.

```foundation
fn Copy(self) ServerConfig
```

#### `Status`

Tells how a call has ended.

```foundation
struct Status
```

Fields:

- `Code u64`

  Holds one of the numbers of gRPC, such as that of `NotFound`. It is 0
  when all went well.
- `Message String`

  Says in words what went wrong.
- `Trailers Headers`

  Holds the lines after the last message. Servers put there what programs
  need to know about an error.

##### Methods

###### `Copy`

Returns the same status again.

```foundation
fn Copy(self) Status
```

###### `IsFine`

Tells whether all went well.

```foundation
fn IsFine(self) bool
```

### Enums

#### `Event`

What comes from the other side of a call.

```foundation
enum Event
```

Variants:

- `Metadata(headers Headers)`

  Holds the metadata. It comes first, but only for a client, for a server
  has it already.
- `Message(data Octets)`

  Holds a message, in the form that the service uses. Most use Protocol
  Buffers.
- `End(status Status)`

  Tells how the call has ended. This is the last event. On a server it
  tells that the client has sent all, or that the call is over.

### Functions

#### `Aborted`

Returns the code of requests that were in the way of others.

```foundation
fn Aborted() u64
```

#### `AddBinary`

Adds bytes to the metadata of a call. The name must end with `-bin`.

```foundation
fn AddBinary(&into Headers, name String, value Octets) void
```

#### `AlreadyExists`

Returns the code of requests to make something that is there already.

```foundation
fn AlreadyExists() u64
```

#### `At`

Returns the usual settings of a server: messages of up to 4 MiB that are not
packed. The host is `0.0.0.0` for all addresses of this machine.

```foundation
fn At(host String, port u64) ServerConfig
```

#### `BinaryAt`

Returns bytes from the metadata of a call, or nothing when there are none
with this name.

```foundation
fn BinaryAt(from Headers, name String) Option<Octets>
```

#### `Cancelled`

Returns the code of calls that somebody has ended before they were done.

```foundation
fn Cancelled() u64
```

#### `DataLoss`

Returns the code of data that is lost for good.

```foundation
fn DataLoss() u64
```

#### `DeadlineExceeded`

Returns the code of calls that took longer than the client wanted to wait.

```foundation
fn DeadlineExceeded() u64
```

#### `Fail`

Makes a status with a code, such as that of `NotFound`, and words for people.

```foundation
fn Fail(code u64, message String) Status
```

#### `FailedPrecondition`

Returns the code of requests that do not fit the state of the server. Asking
again makes no sense until somebody has changed it.

```foundation
fn FailedPrecondition() u64
```

#### `Fine`

Makes the status of a call that went well.

```foundation
fn Fine() Status
```

#### `Internal`

Returns the code of faults in the server or in what it said.

```foundation
fn Internal() u64
```

#### `InvalidArgument`

Returns the code of requests that are wrong whatever the state of the server
is.

```foundation
fn InvalidArgument() u64
```

#### `Listen`

Starts a server.

```foundation
fn Listen(config ServerConfig) Result<Server, Error>
```

#### `NameOf`

Returns the name of a code, such as `NOT_FOUND`.

```foundation
fn NameOf(code u64) String
```

#### `New`

Makes a request for a method. It waits for as long as it takes.

```foundation
fn New(method String) Request
```

#### `NotFound`

Returns the code of requests for something that is not there.

```foundation
fn NotFound() u64
```

#### `Open`

Makes a client. It connects when there is something to ask.

```foundation
fn Open(config Config) own Client
```

#### `OutOfRange`

Returns the code of requests for something past the end.

```foundation
fn OutOfRange() u64
```

#### `PermissionDenied`

Returns the code of requests that this client may not make.

```foundation
fn PermissionDenied() u64
```

#### `Reason`

Returns a status in words.

```foundation
fn Reason(status Status) String
```

#### `ResourceExhausted`

Returns the code of requests for more than there is, or than is allowed.

```foundation
fn ResourceExhausted() u64
```

#### `To`

Returns the usual settings for a server: messages of up to 4 MiB that are
not packed.

```foundation
fn To(address String) Config
```

#### `Unauthenticated`

Returns the code of requests that do not tell well who has sent them.

```foundation
fn Unauthenticated() u64
```

#### `Unavailable`

Returns the code of servers that cannot be reached now. It makes sense to ask
again after a while.

```foundation
fn Unavailable() u64
```

#### `Unimplemented`

Returns the code of methods that the server does not have.

```foundation
fn Unimplemented() u64
```

#### `Unknown`

Returns the code of errors that nobody knows more about.

```foundation
fn Unknown() u64
```
