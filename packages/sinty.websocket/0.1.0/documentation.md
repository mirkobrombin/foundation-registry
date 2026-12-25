# Foundation API Reference

## Package `sinty.websocket`

### Types

#### `Client`

/ Opens web socket connections to an address that starts with ws:// or wss://.

```foundation
struct Client
```

##### Methods

###### `Clone`

```foundation
fn Clone(self) Client
```

###### `Connect`

/ Opens the connection. The running work waits; elsewhere the program does.

```foundation
fn Connect(self, cancellable Cancellable) Result<Connection, Fault>
```

###### `OnAcceptCertificate`

/ Decides about a certificate that has something wrong. Without a rule it is refused.

```foundation
fn OnAcceptCertificate(self, $rule fn(Certificate, i32) bool) void
```

###### `SetHeader`

/ Sends a header field with the request.

```foundation
fn SetHeader(self, name String, value String) void
```

###### `SetProtocols`

```foundation
fn SetProtocols(self, protocols List<String>) void
```

#### `Connection`

/ A web socket connection. Messages arrive in the main loop; what is sent is queued in order. Clones are the same
/ connection.

```foundation
struct Connection
```

Implements: `Handle<Connection>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) Connection
```

###### `Close`

/ Closes the connection after what is queued was sent, and waits a while for the other side to agree.

```foundation
fn Close(self, code i32, reason String) void
```

###### `CloseCode`

/ Returns the code the other side closed with.

```foundation
fn CloseCode(self) i32
```

###### `CloseData`

```foundation
fn CloseData(self) String
```

###### `ForgetClosed`

```foundation
fn ForgetClosed(self, id u64) void
```

###### `ForgetMessage`

```foundation
fn ForgetMessage(self, id u64) void
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `IsOpen`

```foundation
fn IsOpen(self) bool
```

###### `OnClosed`

```foundation
fn OnClosed(self, $handler fn() void) u64
```

###### `OnMessage`

```foundation
fn OnMessage(self, $handler fn(DataType, Octets) void) u64
```

###### `Protocol`

/ Returns the protocol both sides agreed on, or nothing.

```foundation
fn Protocol(self) String
```

###### `Same`

```foundation
fn Same(self, other Connection) bool
```

###### `SendBinary`

```foundation
fn SendBinary(self, data Octets) void
```

###### `SendMessage`

```foundation
fn SendMessage(self, kind DataType, data Octets) void
```

###### `SendText`

```foundation
fn SendText(self, value String) void
```

###### `SetKeepaliveInterval`

/ Sends a ping every so many seconds while the connection is open, which keeps the way through routers open.

```foundation
fn SetKeepaliveInterval(self, seconds i32) void
```

###### `SetMaxIncomingPayloadSize`

/ Refuses messages longer than this many bytes; 0 takes all of them.

```foundation
fn SetMaxIncomingPayloadSize(self, size u64) void
```

###### `State`

```foundation
fn State(self) State
```

###### `Stream`

/ Returns the stream below, with the addresses and the certificate of the other side.

```foundation
fn Stream(self) IOStream
```

#### `Request`

/ What a client asked for when it opened a connection.

```foundation
struct Request
```

Fields:

- `Path String`
- `Query String`
- `Peer String`

##### Methods

###### `Header`

/ Returns a header field by its name in lower case, or nothing.

```foundation
fn Header(self, name String) String
```

#### `Server`

/ Waits for web socket connections, over TLS when it has a certificate. Clones are the same server.

```foundation
struct Server
```

Implements: `Handle<Server>`.

##### Methods

###### `AddHandler`

/ Hands the connections to a path, and to what is below it, to a function. An empty origin takes every origin.

```foundation
fn AddHandler(self, path String, origin String, protocols List<String>, $run fn(Connection, Request) void) void
```

###### `Clone`

```foundation
fn Clone(self) Server
```

###### `Disconnect`

/ Stops taking connections; those that are open stay.

```foundation
fn Disconnect(self) void
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Listen`

/ Listens on a port of every address; port 0 takes a free one.

```foundation
fn Listen(self, port u16) Result<bool, Fault>
```

###### `ListenLocal`

/ Listens on a port of this computer only; port 0 takes a free one.

```foundation
fn ListenLocal(self, port u16) Result<bool, Fault>
```

###### `Port`

```foundation
fn Port(self) i32
```

###### `Same`

```foundation
fn Same(self, other Server) bool
```

###### `SetCertificate`

/ Makes the server speak TLS with a certificate that has its private key.

```foundation
fn SetCertificate(self, certificate Certificate) void
```

###### `SetServerHeader`

/ Names the server in the header of its answers.

```foundation
fn SetServerHeader(self, name String) void
```

### Enums

#### `DataType`

/ What a message holds.

```foundation
enum DataType
```

Variants:

- `Text`
- `Binary`

#### `State`

/ Where a connection is in its life.

```foundation
enum State
```

Variants:

- `Open`
- `Closing`
- `Closed`

### Functions

#### `CloseAbnormal`

/ The code told when the connection broke.

```foundation
fn CloseAbnormal() i32
```

#### `CloseBadData`

```foundation
fn CloseBadData() i32
```

#### `CloseGoingAway`

/ The close code of a side that goes away.

```foundation
fn CloseGoingAway() i32
```

#### `CloseNoStatus`

/ The code told when the other side closed without one.

```foundation
fn CloseNoStatus() i32
```

#### `CloseNormal`

/ The close code of a connection that did its work.

```foundation
fn CloseNormal() i32
```

#### `ClosePolicyViolation`

```foundation
fn ClosePolicyViolation() i32
```

#### `CloseProtocolError`

```foundation
fn CloseProtocolError() i32
```

#### `CloseTooBig`

```foundation
fn CloseTooBig() i32
```

#### `NewClient`

```foundation
fn NewClient(address String) Client
```

#### `NewServer`

```foundation
fn NewServer() Server
```

#### `NoConnection`

```foundation
fn NoConnection() Connection
```

#### `NoServer`

```foundation
fn NoServer() Server
```
