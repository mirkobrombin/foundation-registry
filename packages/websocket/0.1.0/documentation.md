# Foundation API Reference

## Package `websocket`

### Types

#### `Message`

One whole message, or one control frame.

```foundation
struct Message
```

Fields:

- `Kind u64`

  Holds the opcode: `Text()`, `Binary()`, `Close()`, `Ping()` or
  `Pong()`.
- `Data own Bytes`

  Holds the payload, unmasked.

#### `Reader`

Reads the frames a client sends (RFC 6455, section 5): every frame must
be masked, and fragments of a message are joined.

```foundation
struct Reader
```

##### Methods

###### `Feed`

Adds bytes that arrived.

```foundation
fn Feed(&self, data Bytes) void
```

###### `Next`

Returns the next whole message, nothing while one is not whole, or
an error when the client broke the protocol.

```foundation
fn Next(&self) Result<Option<own Message>, String>
```

#### `Request`

An HTTP request as far as a WebSocket server reads it.

```foundation
struct Request
```

Fields:

- `Method String`

  Holds the method, such as `GET`.
- `Path String`

  Holds the path with its query, such as `/signal?x=1`.
- `Key String`

  Holds the value of Sec-WebSocket-Key, empty when the request is not
  an upgrade.
- `Origin String`

  Holds the value of Origin, empty when there is none.

### Functions

#### `AcceptOf`

Returns the Sec-WebSocket-Accept value for a key.

```foundation
fn AcceptOf(key String) Result<String, String>
```

#### `Accepting`

Returns the response that accepts an upgrade with `key`.

```foundation
fn Accepting(key String) Result<String, String>
```

#### `Binary`

Returns the opcode of a binary message.

```foundation
fn Binary() u64
```

#### `Close`

Returns the opcode of a close frame.

```foundation
fn Close() u64
```

#### `CloseFrame`

Writes a close frame with a status code.

```foundation
fn CloseFrame(code u64) own Bytes
```

#### `Frame`

Writes one unmasked frame, as a server sends it.

```foundation
fn Frame(kind u64, payload Bytes) own Bytes
```

#### `HeadSize`

Tells how many bytes of `data` the head of an HTTP request takes, up to
and with the blank line; zero while it is not whole.

```foundation
fn HeadSize(data Bytes) u64
```

#### `NewReader`

Starts reading the frames of one client, refusing any message larger
than `limit` bytes.

```foundation
fn NewReader(limit u64) own Reader
```

#### `Ping`

Returns the opcode of a ping.

```foundation
fn Ping() u64
```

#### `Pong`

Returns the opcode of a pong.

```foundation
fn Pong() u64
```

#### `ReadRequest`

Reads the head of an HTTP/1.1 request. A WebSocket upgrade (RFC 6455,
section 4.2.1) gets its key; any other request an empty one.

```foundation
fn ReadRequest(head String) Result<own Request, String>
```

#### `Text`

Returns the opcode of a text message.

```foundation
fn Text() u64
```
