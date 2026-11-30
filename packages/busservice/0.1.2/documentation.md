# Foundation API Reference

## Package `busservice`

### Types

#### `Authority`

Decides who may change the system: root always, then whoever polkit
authorizes when polkit is there, and otherwise the members of the
administrator groups.

```foundation
struct Authority
```

Fields:

- `AdminGroups String`

  Lists the administrator groups, with a space between them.
- `Passwd String`

  Names the account file, `/etc/passwd` on a running system.
- `Group String`

  Names the group file, `/etc/group` on a running system.

##### Methods

###### `Allows`

Reports whether the sender of a call may do what it asks for.

```foundation
fn Allows(self, &bus Bus, call Message, permission String, interactive bool) bool
```

###### `Check`

Decides for the sender of a call. `permission` names the polkit action;
`interactive` lets polkit ask the user for a password.

```foundation
fn Check(self, &bus Bus, sender String, permission String, interactive bool) Verdict
```

###### `IsAdmin`

Reports whether a user belongs to an administrator group.

```foundation
fn IsAdmin(self, user u32) bool
```

#### `Bus`

A connection to a message bus that is used from one thread: every call
waits for its answer, and the messages that arrive meanwhile are kept
for `Next`.

```foundation
struct Bus
```

Fields:

- `Name String`

  Holds the unique name the bus assigned, such as `:1.42`.
- `ServerID String`

  Holds the identifier the bus sent when it accepted the connection.

##### Methods

###### `Activatable`

Reports whether the bus can start a service for a well-known name.

```foundation
fn Activatable(&self, name String) bool
```

###### `Announce`

Sends a signal. Nobody may be listening.

```foundation
fn Announce(&self, $signal own Message) void
```

###### `Answer`

Sends the answer to a call, unless the caller asked for none. A
caller that went away is not an error.

```foundation
fn Answer(&self, call Message, $reply own Message) void
```

###### `Await`

Waits for the next message. Returns nothing when the service is
asked to end or the bus closed the connection.

```foundation
fn Await(&self) Option<own Message>
```

###### `AwaitCall`

Waits for the next method call, passing over everything else that
arrives. Returns nothing when the service is asked to end or the bus
closed the connection.

```foundation
fn AwaitCall(&self) Option<own Message>
```

###### `Call`

Sends a method call and waits for its answer. An error reply comes
back as a message whose `IsFailure` is true.

```foundation
fn Call(&self, $message own Message) Result<own Message, Error>
```

###### `Close`

Closes the connection.

```foundation
fn Close(&self) void
```

###### `ConnectionUser`

Asks the bus which Unix user owns a connection.

```foundation
fn ConnectionUser(&self, name String) Result<u32, Error>
```

###### `Descriptor`

Returns the descriptor of the socket, to watch for messages.

```foundation
fn Descriptor(self) i32
```

###### `HoldTermination`

Has the signals that ask a service to end, SIGTERM and SIGINT, make
`Await` return instead of ending the process at once. Call it before
anything else in the program starts a thread.

```foundation
fn HoldTermination(&self) bool
```

###### `NameHasOwner`

Reports whether a well-known name has an owner right now.

```foundation
fn NameHasOwner(&self, name String) bool
```

###### `Next`

Returns the next message: one kept while a call waited for its
answer, or else one read from the socket, waiting for it to arrive.

```foundation
fn Next(&self) Result<own Message, Error>
```

###### `Pending`

Reports whether a message read earlier waits to be taken.

```foundation
fn Pending(self) bool
```

###### `RequestName`

Asks the bus for a well-known name. `flags` is 0, or
`dbus.DoNotQueue()` to fail when the name is taken.

```foundation
fn RequestName(&self, name String, flags u32) Result<NameReply, Error>
```

###### `Send`

Sends a message and returns the serial it went out under.

```foundation
fn Send(&self, $message own Message) Result<u32, Error>
```

#### `Introspection`

Builds the description an object gives of itself when it is
introspected, in the form the reference bus library writes it.

Add the interfaces in the order they are listed; inside one, add the
methods, then the signals, then the properties.

```foundation
struct Introspection
```

##### Methods

###### `Carries`

Adds a value the open signal carries.

```foundation
fn Carries(&self, name String, kind String) void
```

###### `In`

Adds an argument the open method takes.

```foundation
fn In(&self, name String, kind String) void
```

###### `Interface`

Starts an interface.

```foundation
fn Interface(&self, name String) void
```

###### `Introspectable`

Adds the interface every object answers introspection through.

```foundation
fn Introspectable(&self) void
```

###### `Method`

Starts a method of the open interface.

```foundation
fn Method(&self, name String) void
```

###### `Out`

Adds a value the open method returns.

```foundation
fn Out(&self, name String, kind String) void
```

###### `Peer`

Adds the interface every connection answers pings through.

```foundation
fn Peer(&self) void
```

###### `Properties`

Adds the standard interface that reads and writes properties.

```foundation
fn Properties(&self) void
```

###### `Property`

Adds a property of the open interface; `access` is `read`, `write`
or `readwrite`.

```foundation
fn Property(&self, name String, kind String, access String) void
```

###### `Signal`

Starts a signal of the open interface.

```foundation
fn Signal(&self, name String) void
```

###### `Text`

Returns the finished description.

```foundation
fn Text(self) String
```

#### `Object`

One object a service exports: where it is, which interface is its own
and which methods that interface has.

```foundation
struct Object
```

Fields:

- `Path String`

  Holds the path of the object.
- `Interface String`

  Names the object's own interface.
- `Methods String`

  Lists the methods of that interface, with a space between them.

##### Methods

###### `Changed`

Creates the signal that tells some properties of the object
changed. `names` lists them with a space between them.

```foundation
fn Changed(self, values Values, names String) own Message
```

###### `Described`

Answers a call for the description of the object, given the
description of the object itself.

```foundation
fn Described(self, call Message, description String) own Message
```

###### `ReadOnly`

Answers a call to the Properties interface of an object whose
properties can only be read, given their values.

```foundation
fn ReadOnly(self, call Message, values Values) own Message
```

###### `Route`

Tells where a call goes. A call that names no interface is matched
by its method alone, the standard interfaces first.

```foundation
fn Route(self, call Message) Route
```

#### `PropertyRequest`

What a call to the Properties interface asks for.

```foundation
struct PropertyRequest
```

Fields:

- `Interface String`

  Names the interface the properties belong to.
- `Name String`

  Names the property; empty for `GetAll`.
- `Valid bool`

  Tells that the arguments were of the kinds the method takes.

#### `Values`

A set of named values of the kinds services publish as properties:
texts, lists of texts, flags and numbers. The order they are added in is
the order they are sent in.

```foundation
struct Values
```

##### Methods

###### `Encode`

Writes every value into a message body as a dictionary from names
to variants.

```foundation
fn Encode(self, &body Encoder) void
```

###### `Flag`

Adds a flag.

```foundation
fn Flag(&self, name String, value bool) void
```

###### `Has`

Reports whether a value has this name.

```foundation
fn Has(self, name String) bool
```

###### `Len`

Counts the values.

```foundation
fn Len(self) i32
```

###### `Long`

Adds an unsigned number of 64 bits.

```foundation
fn Long(&self, name String, value u64) void
```

###### `NameAt`

Returns the name of the value at a position.

```foundation
fn NameAt(self, position i32) String
```

###### `Only`

Returns the values with the given names, in the order of the names,
which are given with a space between them.

```foundation
fn Only(self, names String) Values
```

###### `Path`

Adds an object path.

```foundation
fn Path(&self, name String, value String) void
```

###### `Signed`

Adds a signed number of 32 bits.

```foundation
fn Signed(&self, name String, value i32) void
```

###### `SignedLong`

Adds a signed number of 64 bits.

```foundation
fn SignedLong(&self, name String, value i64) void
```

###### `Text`

Adds a text.

```foundation
fn Text(&self, name String, value String) void
```

###### `Texts`

Adds a list of texts, given with a line feed after each one.

```foundation
fn Texts(&self, name String, items String) void
```

###### `Unsigned`

Adds an unsigned number of 32 bits.

```foundation
fn Unsigned(&self, name String, value u32) void
```

### Enums

#### `Error`

Tells why a conversation with the bus failed.

```foundation
enum Error
```

Variants:

- `Closed`

  The bus closed the connection.
- `Io`

  Reading or writing the socket failed.
- `Rejected`

  The bus refused the handshake or answered with an error.
- `Protocol`

  The bus sent something that is not a D-Bus message.
- `Invalid`

  A message could not be marshalled.

#### `Route`

Tells where a call to an object goes.

```foundation
enum Route
```

Variants:

- `Peer`

  The call is for the Peer interface every connection answers.
- `Introspect`

  The call asks for the description of the object or of a path above
  it.
- `Properties`

  The call reads or writes the properties of the object.
- `Method`

  The call is for a method of the object's own interface.
- `NoMethod`

  The object has no such method.
- `NoInterface`

  The object has no such interface.

#### `Verdict`

Tells whether a caller may do what it asked for.

```foundation
enum Verdict
```

Variants:

- `Allowed`

  The caller may.
- `Denied`

  The caller may not.
- `Unknown`

  The bus could not tell who the caller is.

### Functions

#### `ChangedSignal`

Creates the signal that tells properties of an interface changed, with
their new values.

```foundation
fn ChangedSignal(path String, interface String, values Values) own Message
```

#### `Connect`

Connects to the bus that listens on a Unix socket path, authenticates
as the user of this process and says Hello.

```foundation
fn Connect(path String) Result<own Bus, Error>
```

#### `ConnectSystem`

Connects to the system bus, trying again for a minute while it is not
there yet, as a service started early in the boot needs.

```foundation
fn ConnectSystem() Result<own Bus, Error>
```

#### `Denied`

Creates the error reply that tells the caller may not do this.

```foundation
fn Denied(call Message, reason String) own Message
```

#### `Describe`

Says in words what went wrong on a connection.

```foundation
fn Describe(error Error) String
```

#### `Failed`

Creates an error reply of the standard `Failed` kind.

```foundation
fn Failed(call Message, reason String) own Message
```

#### `InvalidArguments`

Creates the error that tells a call carried the wrong arguments.

```foundation
fn InvalidArguments(call Message) own Message
```

#### `NewIntrospection`

Starts the description of the object at a path.

```foundation
fn NewIntrospection(path String) Introspection
```

#### `NoValues`

Creates an empty set of values.

```foundation
fn NoValues() Values
```

#### `ParentNode`

Describes a path above an object by naming the next step down to it,
or as an empty node when the path does not lead to the object.

```foundation
fn ParentNode(path String, object String) String
```

#### `PeerReply`

Answers a call to the Peer interface every object has.

```foundation
fn PeerReply(call Message, serverID String) own Message
```

#### `ReadPropertyRequest`

Reads the arguments of `Get`, `GetAll` or `Set`.

```foundation
fn ReadPropertyRequest(call Message) PropertyRequest
```

#### `Refused`

Creates an error reply that refuses the arguments, with the reason.

```foundation
fn Refused(call Message, reason String) own Message
```

#### `SocketPath`

Returns the socket of the system bus: the first `unix:path=` entry of
an address such as DBUS_SYSTEM_BUS_ADDRESS holds, or the fallback when
the address names none.

```foundation
fn SocketPath(address String, fallback String) String
```

#### `StartService`

Starts a service on the system bus: connects, holds the termination
signals so that `AwaitCall` ends on them, and takes a well-known name
nobody else may have. The error says what a log needs.

```foundation
fn StartService(name String) Result<own Bus, String>
```

#### `SystemAuthority`

Creates the authority of a running system, with the usual
administrator groups.

```foundation
fn SystemAuthority() Authority
```

#### `SystemSocket`

Returns the socket of the system bus: the one DBUS_SYSTEM_BUS_ADDRESS
names, or the usual one.

```foundation
fn SystemSocket() String
```

#### `TextReply`

Creates the reply to a call that carries one text.

```foundation
fn TextReply(call Message, value String) own Message
```

#### `UnknownInterface`

Creates the error that tells the object lacks the interface of a call.

```foundation
fn UnknownInterface(call Message) own Message
```

#### `UnknownMethod`

Creates the error that tells a call named a method nobody has.

```foundation
fn UnknownMethod(call Message) own Message
```

#### `UnknownObject`

Creates the error that tells nothing is exported at the path of a call.

```foundation
fn UnknownObject(call Message) own Message
```

#### `ValueReply`

Creates the reply to `Properties.Get`: the value with a name, or
nothing when the set has no such value.

```foundation
fn ValueReply(call Message, values Values, name String) Option<own Message>
```

#### `ValuesReply`

Creates the reply to `Properties.GetAll`: every value of the set.

```foundation
fn ValuesReply(call Message, values Values) own Message
```
