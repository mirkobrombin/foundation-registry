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

###### `AnswerWith`

Sends the answer to a call with one descriptor, as `SendWith`
does. It reports whether the answer left.

```foundation
fn AnswerWith(&self, call Message, $reply own Message, descriptor i32) bool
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

###### `CallWithin`

Sends a method call and waits for its answer for at most the given
milliseconds. Returns nothing when the time is over. What arrives
meanwhile is kept for `Next`, and so is an answer that comes later.

```foundation
fn CallWithin(&self, $message own Message, milliseconds i64) Result<Option<own Message>, Error>
```

###### `Close`

Closes the connection.

```foundation
fn Close(&self) void
```

###### `ConnectionProcess`

Returns the process behind a connection, as the bus knows it.

```foundation
fn ConnectionProcess(&self, name String) Result<u32, Error>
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

###### `Forget`

Stops watching a descriptor given to `Watch`. Do it before closing
the descriptor.

```foundation
fn Forget(&self, descriptor i32) void
```

###### `HoldTermination`

Has the signals that ask a service to end, SIGTERM and SIGINT, make
`Await` return instead of ending the process at once. Call it before
anything else in the program starts a thread.

```foundation
fn HoldTermination(&self) bool
```

###### `Idle`

Waits until something needs attention, for at most the given
milliseconds; a negative time waits without limit. When a message
arrived, take it with `Next`.

```foundation
fn Idle(&self, milliseconds i64) Wake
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

###### `Own`

Takes well-known names the way a godbus service does with
busname.Own: while another connection owns the first one, waits in
the queue of the bus until it is released; the others must be free.
Messages that arrive meanwhile stay for `Next` and `Await`.

```foundation
fn Own(&self, names List) Result<void, String>
```

###### `Passing`

Reports whether the bus lets descriptors travel with messages.

```foundation
fn Passing(self) bool
```

###### `Pending`

Reports whether a message read earlier waits to be taken.

```foundation
fn Pending(self) bool
```

###### `PolkitKnown`

Reports whether polkit runs on the bus or can be started on it.

```foundation
fn PolkitKnown(&self) bool
```

###### `ReleaseName`

Gives up a well-known name, or the place in its queue.

```foundation
fn ReleaseName(&self, name String) Result<void, Error>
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

###### `SendWith`

Sends a message with one descriptor: the receiver gets a
descriptor of its own for the same open file, at position 0 for a
value of kind `h`. The caller still owns the descriptor. It fails
when the bus does not let descriptors travel.

```foundation
fn SendWith(&self, $message own Message, descriptor i32) Result<u32, Error>
```

###### `Subscribe`

Asks the bus for the signals a match rule describes, such as
`type='signal',member='NameOwnerChanged'`. They arrive among the
other messages.

```foundation
fn Subscribe(&self, rule String) bool
```

###### `TakeDescriptor`

Takes the descriptor that came with a message, or -1 when none
did or it was taken already. The caller closes it.

```foundation
fn TakeDescriptor(&self, message Message) i32
```

###### `Watch`

Has another descriptor wake `Idle` when it has something to read.
`token` comes back in the `Wake`; it must be 16 or more, the ones
below belong to the bus.

```foundation
fn Watch(&self, descriptor i32, token u64) bool
```

###### `WatchUrgent`

Has a descriptor wake `Idle` on an exceptional condition instead of
data, as a sysfs attribute raises when its value changes. `token`
follows the rules of `Watch`.

```foundation
fn WatchUrgent(&self, descriptor i32, token u64) bool
```

###### `WatchWritable`

Has a descriptor given to `Watch` also wake `Idle` when it can take
writes, or stop doing so, as a socket with output waiting needs.
`token` is the one it is watched with.

```foundation
fn WatchWritable(&self, descriptor i32, token u64, on bool) bool
```

#### `Exports`

The objects a connection exports and the methods of their interfaces,
routed as the reference bus library routes the method tables a service
exports. Each path holds its interfaces in the order they were added.

```foundation
struct Exports
```

##### Methods

###### `Add`

Adds an interface to the object at a path, exporting the object when
it is new. `members` lists the methods, each as its name, a colon and
the signature of its arguments, with a space between them.

```foundation
fn Add(&self, path String, interface String, members String) void
```

###### `Children`

Describes a path with no object: the step below it toward each
exported object, once each and sorted, so the answer is the same
every time.

```foundation
fn Children(self, path String) String
```

###### `Has`

Reports whether an object is exported at a path.

```foundation
fn Has(self, path String) bool
```

###### `Paths`

Lists the paths of the exported objects, in the order they came.

```foundation
fn Paths(self) List
```

###### `Remove`

Stops exporting the object at a path.

```foundation
fn Remove(&self, path String) void
```

###### `Resolve`

Tells what a call comes to. The peer interface answers first, on
any path; a path with no object answers only introspection; a call
that names no interface reaches the first interface of the object
that has its method.

```foundation
fn Resolve(self, call Message) Resolved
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

###### `Emitting`

Adds a property of the open interface and says how its changes
are told: `true` when `PropertiesChanged` carries the new value,
`invalidates` when it only names the property, `false` when
nothing is sent.

```foundation
fn Emitting(&self, name String, kind String, access String, emits String) void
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

#### `Resolved`

Holds what a call comes to and the interface of the method it reaches.

```foundation
struct Resolved
```

Fields:

- `Kind Resolution`

  Tells what the call comes to.
- `Interface String`

  Names the interface of the method, when the call reaches one.

##### Methods

###### `Lists`

Reports whether the call introspects a path with no object.

```foundation
fn Lists(self) bool
```

###### `Pings`

Reports whether the call is answered by the peer interface.

```foundation
fn Pings(self) bool
```

###### `Reaches`

Reports whether the call reaches a method.

```foundation
fn Reaches(self) bool
```

###### `Refusal`

Creates the error that answers a call that reaches no method.

```foundation
fn Refusal(self, call Message) own Message
```

#### `Shape`

A value of any D-Bus type, however nested. It is built leaf by leaf in
the order its signature reads them: before the items of an array comes
their count, and in place of a variant comes the signature of what it
holds, followed by that value.

A list of two dictionaries from names to variants, `aa{sv}`:

    var shape = busservice.NewShape("aa{sv}")
    shape.Count(2)
    shape.Count(1)
    shape.Text("Profile")
    shape.Variant("s")
    shape.Text("balanced")
    shape.Count(0)

```foundation
struct Shape
```

Fields:

- `Signature String`

  Holds the signature the leaves are read by.

##### Methods

###### `Count`

Says how many items the next array has.

```foundation
fn Count(&self, items i32) void
```

###### `Encode`

Writes the value into a message body.

```foundation
fn Encode(self, &body Encoder) bool
```

###### `Equivalent`

Reports whether another value holds the same as this one, whatever
the order of its dictionary entries.

```foundation
fn Equivalent(self, other Shape) bool
```

###### `Flag`

Adds a flag.

```foundation
fn Flag(&self, value bool) void
```

###### `Long`

Adds an unsigned number of 64 bits.

```foundation
fn Long(&self, value u64) void
```

###### `Number`

Adds a whole number of any kind but the unsigned one of 64 bits.

```foundation
fn Number(&self, value i64) void
```

###### `Printed`

Writes the value as text, the way godbus prints a variant: the
entries of a dictionary sorted, so that two values that hold the
same are written the same.

```foundation
fn Printed(self) String
```

###### `Real`

Adds a real number.

```foundation
fn Real(&self, value f64) void
```

###### `Same`

Reports whether another value has the same kind and leaves.

```foundation
fn Same(self, other Shape) bool
```

###### `Text`

Adds a text, an object path or a signature.

```foundation
fn Text(&self, value String) void
```

###### `Variant`

Says what kind of value the next variant holds.

```foundation
fn Variant(&self, signature String) void
```

#### `Values`

A set of named values of the kinds services publish as properties:
texts, lists of texts, flags and numbers. The order they are added in is
the order they are sent in.

```foundation
struct Values
```

##### Methods

###### `Differing`

Returns the names of the values that another set lacks or holds
differently, with a space between them.

```foundation
fn Differing(self, other Values) String
```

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

###### `Real`

Adds a real number.

```foundation
fn Real(&self, name String, value f64) void
```

###### `Shaped`

Adds a value of any kind.

```foundation
fn Shaped(&self, name String, shape Shape) void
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

#### `Wake`

Why `Bus.Idle` came back.

```foundation
struct Wake
```

Fields:

- `Token u64`

  Holds the token of a descriptor given to `Bus.Watch` that is ready,
  or 0.
- `Arrived bool`

  Tells that a message waits to be taken with `Bus.Next`.
- `TimedOut bool`

  Tells that the time ran out with nothing to report.
- `Ended bool`

  Tells that the service was asked to end or the bus went away.
- `Writable bool`

  Tells that the descriptor of `Token` can take writes, when it was
  watched for that with `Bus.WatchWritable`.

#### `Written`

The value a call to `Properties.Set` carries.

```foundation
struct Written
```

Fields:

- `Kind String`

  Holds the signature of the value.
- `Text String`

  Holds the value as text when it is a text, a flag (`true` or
  `false`) or a whole number.
- `Valid bool`

  Tells that the value was read.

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

#### `Resolution`

Tells what a call to the objects of a connection comes to, the way the
reference bus library routes it.

```foundation
enum Resolution
```

Variants:

- `Peer`

  The call pings the connection or asks for the machine id through
  the peer interface, on any path.
- `Method`

  The call is for a method of an interface the object exports.
- `Children`

  The call introspects a path no object is exported at, which answers
  with the steps below it.
- `NoInterface`

  The object lacks the interface the call names.
- `NoMethod`

  No interface of the object has the method the call names.
- `BadArguments`

  The method takes other arguments than the call carries.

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

#### `ChildNodes`

Describes a path that holds no object itself: the next step down to
each object of a service that lies below it, every step once.
`objects` lists their paths with a line feed after each.

```foundation
fn ChildNodes(path String, objects String) String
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

#### `DecodeShape`

Reads one value of a signature from a message body. Nothing comes back
when the body does not hold such a value.

```foundation
fn DecodeShape(&reader Decoder, signature String) Option<Shape>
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

#### `Dial`

Connects like `Connect`, saying why it failed the way godbus does: a
socket that cannot be reached gives "dial unix PATH: connect: REASON".

```foundation
fn Dial(path String) Result<own Bus, String>
```

#### `ErrorText`

Words an error reply the way godbus does: its first argument when that
is a text, otherwise its name.

```foundation
fn ErrorText(reply Message) String
```

#### `Failed`

Creates an error reply of the standard `Failed` kind.

```foundation
fn Failed(call Message, reason String) own Message
```

#### `GoSignature`

Reports whether godbus's ParseSignature takes a text: any number of
complete types, none at all included, in at most 255 bytes.

```foundation
fn GoSignature(value String) bool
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

#### `NewShape`

Starts a value of the given signature.

```foundation
fn NewShape(signature String) Shape
```

#### `NoExports`

Creates an empty table of exported objects.

```foundation
fn NoExports() Exports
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

#### `ParseVariantText`

Reads a value written as GVariant text the way godbus.ParseVariant does,
as a value of the given signature, or of the one the text implies when
that is empty. Nothing comes back for a text godbus refuses, for one
that would make godbus panic, and for one with a digit outside ASCII
standing outside quotes, which godbus never finishes reading. Values
nested more than 4096 deep are refused as well.

A struct read from an empty list takes the signature of the Go value
godbus builds for it: "(bas)" read from "[]" gives an empty "av".

```foundation
fn ParseVariantText(value String, signature String) Option<Shape>
```

#### `PeerReply`

Answers a call to the Peer interface every object has.

```foundation
fn PeerReply(call Message, serverID String) own Message
```

#### `PolkitAnswer`

Reads whether polkit authorized the action it was asked about. Nothing
means it gave no answer: an error, or a reply of another shape.

```foundation
fn PolkitAnswer(reply Message) Option<bool>
```

#### `PolkitQuestion`

Builds the call that asks polkit whether the owner of a bus name may
perform an action. `interactive` lets polkit ask the user for a
password. Sent with Bus.Send, it lets a service go on serving while
polkit waits for the user, and match the answer by its reply serial.

```foundation
fn PolkitQuestion(sender String, permission String, interactive bool) Option<own Message>
```

#### `PropertyError`

Creates an error of the Properties interface as godbus's prop package
sends it: a name and no text.

```foundation
fn PropertyError(call Message, kind String) own Message
```

#### `ReadOnlyProperties`

Answers a Get, GetAll or Set call for properties that can only be read,
the way godbus's prop package answers it: the interface is checked
first, then the property, then whether it may be written.

```foundation
fn ReadOnlyProperties(call Message, interface String, values Values) own Message
```

#### `ReadPropertyRequest`

Reads the arguments of `Get`, `GetAll` or `Set`.

```foundation
fn ReadPropertyRequest(call Message) PropertyRequest
```

#### `ReadWritten`

Reads the value of a call to `Properties.Set`.

```foundation
fn ReadWritten(call Message) Written
```

#### `Refused`

Creates an error reply that refuses the arguments, with the reason.

```foundation
fn Refused(call Message, reason String) own Message
```

#### `ShapedReply`

Answers a call with one value of any kind.

```foundation
fn ShapedReply(call Message, shape Shape) own Message
```

#### `ShapedSignal`

Builds a signal carrying one value of any kind.

```foundation
fn ShapedSignal(path String, interface String, member String, shape Shape) own Message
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
