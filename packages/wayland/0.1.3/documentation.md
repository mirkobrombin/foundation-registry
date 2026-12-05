# Foundation API Reference

## Package `wayland`

### Types

#### `Args`

Reads the arguments of an event in order. A read past the end gives
zero values and marks the reader as short.

```foundation
struct Args
```

Fields:

- `Short bool`

  Tells whether a read ran past the end.

##### Methods

###### `Array`

Reads an array of bytes.

```foundation
fn Array(&self) own Bytes
```

###### `Fixed`

Reads a number in 24.8 fixed point.

```foundation
fn Fixed(&self) f64
```

###### `I32`

Reads a signed number.

```foundation
fn I32(&self) i32
```

###### `NullableText`

Reads a string that may be null: nothing when it is null or when
the event ends before its padding does, which also marks the reader
as short.

```foundation
fn NullableText(&self) Option<String>
```

###### `Text`

Reads a string; a null one reads as empty.

```foundation
fn Text(&self) String
```

###### `U32`

Reads an unsigned number, an object id or a new id.

```foundation
fn U32(&self) u32
```

#### `Connection`

A connection to a compositor. Object 1 is the display; ids for new
objects come from `NewId` and are never reused.

```foundation
struct Connection
```

Fields:

- `Problem String`

  Holds the last protocol error the compositor sent, in words.

##### Methods

###### `Descriptor`

Returns the descriptor to watch for events.

```foundation
fn Descriptor(self) i32
```

###### `NewId`

Reserves the id of a new object.

```foundation
fn NewId(&self) u32
```

###### `Read`

Reads what the socket holds now and returns the whole events in
it. On a socket that waits, it waits for something to come; on
one that does not, nothing waiting gives no events. Descriptors no
event took by the next read are closed.

```foundation
fn Read(&self) Result<own Queue<Event>, Error>
```

###### `Roundtrip`

Asks the compositor to answer once it handled every request sent
so far and waits for that answer, at most the given milliseconds.
Returns the events that came with it, in order, its own answer
left out.

```foundation
fn Roundtrip(&self, milliseconds u64) Result<own Queue<Event>, Error>
```

###### `Send`

Sends a request.

```foundation
fn Send(&self, &request Request) Result<void, Error>
```

###### `TakeDescriptor`

Takes the next descriptor the compositor passed, for an event
whose arguments carry one, in the order they came; -1 when none
is left. The caller owns it.

```foundation
fn TakeDescriptor(&self) i32
```

#### `Event`

An event a compositor sent: the object it came from, its opcode and
its arguments, to be read in order with `Args`.

```foundation
struct Event
```

Fields:

- `Object u32`

  Holds the id of the object that sent the event.
- `Opcode u16`

  Holds the number of the event within the object's interface.
- `Data own Bytes`

  Holds the arguments, as they came.

#### `Global`

An interface the compositor offers, as the registry announced it.

```foundation
struct Global
```

Fields:

- `Name u32`

  Holds the number the registry knows it by.
- `Interface String`

  Holds the name of the interface, as `wl_seat`.
- `Version u32`

  Holds the highest version the compositor speaks.

#### `Globals`

The globals a compositor announced, in the order it announced them.

```foundation
struct Globals
```

##### Methods

###### `Add`

Remembers an announcement; a later one under the same interface is
found first.

```foundation
fn Add(&self, found Global) void
```

###### `All`

Lists every global announced for an interface, in order.

```foundation
fn All(&self, iface String) own Queue<Global>
```

###### `Find`

Finds the last global announced for an interface.

```foundation
fn Find(&self, iface String) Option<Global>
```

###### `Remove`

Forgets a global the registry withdrew.

```foundation
fn Remove(&self, name u32) void
```

#### `Request`

A request being written: the object it goes to, its opcode, its
arguments in order, and at most one descriptor sent along.

```foundation
struct Request
```

Fields:

- `Object u32`

  Holds the id of the object the request goes to.
- `Opcode u16`

  Holds the number of the request within the object's interface.
- `Descriptor i32`

  Holds the descriptor sent with the request, or -1. The caller
  still owns it.

##### Methods

###### `Array`

Adds an array of bytes, padded.

```foundation
fn Array(&self, data Bytes) void
```

###### `Encoded`

Returns the whole message, header included, or nothing when an
argument could not be written.

```foundation
fn Encoded(&self) Option<own Bytes>
```

###### `Fixed`

Adds a number in 24.8 fixed point.

```foundation
fn Fixed(&self, value f64) void
```

###### `I32`

Adds a signed number.

```foundation
fn I32(&self, value i32) void
```

###### `Pass`

Sends a descriptor with the request; the caller still owns it.

```foundation
fn Pass(&self, descriptor i32) void
```

###### `Text`

Adds a string; the protocol ends it with a zero byte and pads it.

```foundation
fn Text(&self, value String) void
```

###### `U32`

Adds an unsigned number, an object id or a new id.

```foundation
fn U32(&self, value u32) void
```

### Enums

#### `Error`

Tells why talking to the compositor failed.

```foundation
enum Error
```

Variants:

- `Unreachable`

  The socket could not be reached.
- `Closed`

  The compositor closed the connection.
- `Broken`

  A message could not be written or read whole.
- `Protocol`

  The compositor sent a protocol error; `Connection.Problem` says
  which.
- `TimedOut`

  No answer came in time.
- `Failed`

  The system failed on the socket.

### Functions

#### `ArgsOf`

Reads the arguments of an event.

```foundation
fn ArgsOf(event Event) own Args
```

#### `Bind`

Binds a global at the lower of its version and `wanted`, and returns
the id of the new object.

```foundation
fn Bind(&connection Connection, registry u32, found Global, wanted u32) Result<u32, Error>
```

#### `Connect`

Connects to the compositor listening on a socket. Reads and writes
give up after the given milliseconds; 0 waits without limit.

```foundation
fn Connect(path String, milliseconds u64) Result<own Connection, Error>
```

#### `Describe`

Says in words what went wrong.

```foundation
fn Describe(error Error) String
```

#### `FixedOf`

Turns a number into the 24.8 fixed point the protocol carries, rounded
to the nearest step.

```foundation
fn FixedOf(value f64) i32
```

#### `FixedValue`

Turns 24.8 fixed point back into a number.

```foundation
fn FixedValue(value i32) f64
```

#### `FromDescriptor`

Wraps a connected socket; the connection owns and closes it.

```foundation
fn FromDescriptor(descriptor i32) own Connection
```

#### `GetRegistry`

Asks the display for the registry and returns its id. The registry
announces every global with a `global` event, opcode 0.

```foundation
fn GetRegistry(&connection Connection) Result<u32, Error>
```

#### `GlobalOf`

Reads a `global` announcement of a registry; nothing for any other
event.

```foundation
fn GlobalOf(event Event, registry u32) Option<Global>
```

#### `MaxMessage`

The largest message the protocol allows, header included.

```foundation
fn MaxMessage() u64
```

#### `NewGlobals`

Starts an empty set of globals.

```foundation
fn NewGlobals() own Globals
```

#### `NewRequest`

Starts a request to an object.

```foundation
fn NewRequest(object u32, opcode u16) own Request
```

#### `RemovedGlobal`

Reads the name of a global the registry withdrew; nothing for any
other event.

```foundation
fn RemovedGlobal(event Event, registry u32) Option<u32>
```

#### `SessionSocket`

Finds the socket a client of the session connects to, from
`WAYLAND_DISPLAY` and `XDG_RUNTIME_DIR` as libwayland does.

```foundation
fn SessionSocket() String
```
