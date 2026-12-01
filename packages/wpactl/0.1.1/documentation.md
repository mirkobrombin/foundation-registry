# Foundation API Reference

## Package `wpactl`

### Types

#### `Control`

A client of one control socket: bound to a path of its own in the same
folder, which `Close` removes.

```foundation
struct Control
```

Fields:

- `Local String`

  Holds the path this end is bound to.

##### Methods

###### `Attach`

Asks for the events of the device.

```foundation
fn Attach(&self, milliseconds u64) Result<void, Error>
```

###### `Close`

Closes the socket and removes its path.

```foundation
fn Close(&self) void
```

###### `Command`

Sends a command that answers `OK`.

```foundation
fn Command(&self, command String, milliseconds u64) Result<void, Error>
```

###### `Descriptor`

Returns the descriptor, to watch with a poller.

```foundation
fn Descriptor(self) i32
```

###### `Next`

Waits up to the given milliseconds for the next message, an event
when attached; nothing when none came in time.

```foundation
fn Next(&self, milliseconds u64) Result<Option<String>, Error>
```

###### `Request`

Sends a command and returns its answer as sent, skipping the events
that come before it. The whole wait is at most the given
milliseconds.

```foundation
fn Request(&self, command String, milliseconds u64) Result<String, Error>
```

###### `Send`

Sends a command without waiting; its answer comes from `Next`, as
a program with its own event loop wants.

```foundation
fn Send(&self, command String) Result<void, Error>
```

### Enums

#### `Error`

Why talking to wpa_supplicant failed.

```foundation
enum Error
```

Variants:

- `NoAnswer`

  No answer came in time.
- `Refused(answer String)`

  The answer was not `OK`; it holds the answer.
- `System(error Error)`

  The socket failed.

### Functions

#### `Describe`

Words an error for a person.

```foundation
fn Describe(error Error) String
```

#### `Devices`

Lists the control sockets in a folder whose names start with a prefix,
sorted, leaving out names that start with a dot, which are the other
end of a client.

```foundation
fn Devices(dir String, prefix String) List
```

#### `EventText`

Returns an event without its priority.

```foundation
fn EventText(message String) String
```

#### `Field`

Returns the value of `key=value` in an event line, unquoted when it is
quoted, or nothing when the key is not there.

```foundation
fn Field(line String, key String) String
```

#### `IsEvent`

Tells whether a message is an event rather than an answer: events
start with their priority, as `<3>`.

```foundation
fn IsEvent(message String) bool
```

#### `Open`

Connects to the control socket of a device in a folder, from a path of
its own named after the program, the process and the time.

```foundation
fn Open(dir String, device String, program String) Result<own Control, Error>
```
