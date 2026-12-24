# Foundation API Reference

## Package `dbus`

### Types

#### `ArrayMark`

Marks an open array so its byte length can be written when it closes.

```foundation
struct ArrayMark
```

#### `Connection`

An authenticated connection to a message bus.

Operations consume the connection and hand it back beside their result,
so one owner reads and writes the socket at a time.

```foundation
struct Connection
```

Fields:

- `Name String`

  Holds the unique name the bus assigned, such as `:1.42`.
- `ServerID String`

  Holds the identifier the bus sent when it accepted the connection.

#### `Control`

Closes a split connection; a task waiting in `ReceiveOn` or `SendOn` then fails with `Closed`.

```foundation
struct Control
```

##### Methods

###### `Abort`

Shuts both directions of the socket down; reports false when it was already aborted.

```foundation
fn Abort(&self) bool
```

#### `Decoder`

Reads D-Bus values out of marshalled bytes.

A failed read is remembered: later reads return zero values and Failed
reports it, so a sequence of reads needs one check.

```foundation
struct Decoder
```

##### Methods

###### `Align`

Skips padding up to a multiple of boundary.

```foundation
fn Align(&self, boundary u64) void
```

###### `BeginArray`

Opens an array and returns the offset where it ends.

```foundation
fn BeginArray(&self, elementAlignment u64) u64
```

###### `BeginStruct`

Starts a struct or a dictionary entry.

```foundation
fn BeginStruct(&self) void
```

###### `Bool`

Reads a boolean, four bytes on the wire.

```foundation
fn Bool(&self) bool
```

###### `Byte`

Reads one unsigned byte.

```foundation
fn Byte(&self) u8
```

###### `Double`

Reads a real number of 64 bits.

```foundation
fn Double(&self) f64
```

###### `Failed`

Reports whether any read ran past the end or met invalid data.

```foundation
fn Failed(self) bool
```

###### `Int16`

Reads a signed 16 bit integer.

```foundation
fn Int16(&self) i16
```

###### `Int32`

Reads a signed 32 bit integer.

```foundation
fn Int32(&self) i32
```

###### `Int64`

Reads a signed 64 bit integer.

```foundation
fn Int64(&self) i64
```

###### `More`

Reports whether an array opened by BeginArray has more elements.

```foundation
fn More(self, end u64) bool
```

###### `ObjectPath`

Reads an object path.

```foundation
fn ObjectPath(&self) String
```

###### `Position`

Reports the offset of the next byte to read.

```foundation
fn Position(self) u64
```

###### `Remaining`

Reports the bytes left to read.

```foundation
fn Remaining(self) u64
```

###### `Seek`

Moves to an absolute offset, such as the end of an array.

```foundation
fn Seek(&self, offset u64) void
```

###### `Signature`

Reads a type signature.

```foundation
fn Signature(&self) String
```

###### `Skip`

Skips one complete value of the given single type signature.

```foundation
fn Skip(&self, signature String) void
```

###### `String`

Reads a length-prefixed UTF-8 string.

```foundation
fn String(&self) String
```

###### `Uint16`

Reads an unsigned 16 bit integer.

```foundation
fn Uint16(&self) u16
```

###### `Uint32`

Reads an unsigned 32 bit integer.

```foundation
fn Uint32(&self) u32
```

###### `Uint64`

Reads an unsigned 64 bit integer.

```foundation
fn Uint64(&self) u64
```

#### `Encoder`

Marshals D-Bus values in little-endian order.

A failed write is remembered and reported by Finish, so a sequence of
writes needs one check instead of one per value.

```foundation
struct Encoder
```

##### Methods

###### `Align`

Pads with zero bytes up to a multiple of boundary.

```foundation
fn Align(&self, boundary u64) void
```

###### `BeginArray`

Opens an array whose elements align to elementAlignment.

```foundation
fn BeginArray(&self, elementAlignment u64) ArrayMark
```

###### `BeginStruct`

Starts a struct or a dictionary entry.

```foundation
fn BeginStruct(&self) void
```

###### `Bool`

Writes a boolean, four bytes on the wire.

```foundation
fn Bool(&self, value bool) void
```

###### `Byte`

Writes one unsigned byte.

```foundation
fn Byte(&self, value u8) void
```

###### `Double`

Writes a real number of 64 bits.

```foundation
fn Double(&self, value f64) void
```

###### `EndArray`

Closes an array opened by BeginArray.

```foundation
fn EndArray(&self, mark ArrayMark) void
```

###### `Finish`

Returns the marshalled bytes, or None when a write failed.

```foundation
fn Finish(&self) Option<own Bytes>
```

###### `Int16`

Writes a signed 16 bit integer.

```foundation
fn Int16(&self, value i16) void
```

###### `Int32`

Writes a signed 32 bit integer.

```foundation
fn Int32(&self, value i32) void
```

###### `Int64`

Writes a signed 64 bit integer.

```foundation
fn Int64(&self, value i64) void
```

###### `Len`

Reports the number of bytes written so far.

```foundation
fn Len(self) u64
```

###### `ObjectPath`

Writes an object path.

```foundation
fn ObjectPath(&self, value String) void
```

###### `Raw`

Appends bytes that are already marshalled.

```foundation
fn Raw(&self, value Bytes) void
```

###### `Signature`

Writes a type signature.

```foundation
fn Signature(&self, value String) void
```

###### `String`

Writes a length-prefixed UTF-8 string.

```foundation
fn String(&self, value String) void
```

###### `Uint16`

Writes an unsigned 16 bit integer.

```foundation
fn Uint16(&self, value u16) void
```

###### `Uint32`

Writes an unsigned 32 bit integer.

```foundation
fn Uint32(&self, value u32) void
```

###### `Uint64`

Writes an unsigned 64 bit integer.

```foundation
fn Uint64(&self, value u64) void
```

###### `Variant`

Starts a variant holding one value of the given signature.

```foundation
fn Variant(&self, signature String) void
```

#### `Halves`

Both halves of a connection, so one task can read while another writes.

```foundation
struct Halves
```

Fields:

- `Inbound own Inbound`
- `Outbound own Outbound`
- `Control own Control`

  Closes both halves from outside the tasks that use them.
- `Name String`

  Holds the unique name the bus assigned, such as `:1.42`.
- `ServerID String`

  Holds the identifier the bus sent when it accepted the connection.

#### `Inbound`

The receiving half of a connection: the socket reader and the messages that arrived while a call
waited for its reply.

```foundation
struct Inbound
```

#### `InboundOutcome`

Restores the inbound half beside one message read from it.

```foundation
struct InboundOutcome
```

Fields:

- `Inbound Option<own Inbound>`
- `Value Result<own Message, Error>`

#### `Message`

One D-Bus message with its header fields and marshalled body.

An absent header field is an empty String, and `ReplySerial` is 0 when the
message answers nothing.

```foundation
struct Message
```

Fields:

- `Kind MessageKind`

  Tells how the receiver must treat the message.
- `Serial u32`

  Identifies the message on its connection; assigned when it is sent.
- `ReplySerial u32`

  Holds the serial of the call this message answers.
- `Path String`

  Names the object the message is for or comes from.
- `Interface String`

  Names the interface of the member.
- `Member String`

  Names the method or signal.
- `ErrorName String`

  Names the error of a `Failure` message.
- `Destination String`

  Names the connection the message is for.
- `Sender String`

  Names the connection that sent the message, as the bus filled it in.
- `Signature String`

  Describes the types marshalled in `Body`.
- `Descriptors u32`

  Counts the file descriptors that travel with the message. A value
  of kind `h` in the body is the position of one of them.
- `NoReply bool`

  Tells the receiver that no reply is wanted.
- `NoAutoStart bool`
- `AllowInteractiveAuthorization bool`
- `BigEndian bool`

  Tells that `Body` is marshalled in big-endian order.
- `Body own Bytes`

  Holds the marshalled arguments.

##### Methods

###### `AddDescriptor`

/ Attaches a close-on-exec copy of a descriptor. The caller retains its descriptor.

```foundation
fn AddDescriptor(&self, descriptor i32) bool
```

###### `Arguments`

Returns a decoder positioned at the first argument.

```foundation
fn Arguments(self) Option<own Decoder>
```

###### `Copy`

Returns a message of its own with the same header and body, for a
message that must outlive the one it was read into. Nothing comes
back when the body cannot be copied.

```foundation
fn Copy(self) Option<own Message>
```

###### `IsCall`

Reports whether this is a method call.

```foundation
fn IsCall(self) bool
```

###### `IsFailure`

Reports whether this is an error reply.

```foundation
fn IsFailure(self) bool
```

###### `IsReturn`

Reports whether this is a successful reply.

```foundation
fn IsReturn(self) bool
```

###### `IsSignal`

Reports whether this is a signal.

```foundation
fn IsSignal(self) bool
```

###### `SetArguments`

Replaces the arguments with what encoder holds.

```foundation
fn SetArguments(&self, signature String, $encoder own Encoder) bool
```

###### `TakeDescriptor`

/ Transfers the descriptor at an incoming handle index to the caller.

```foundation
fn TakeDescriptor(&self, index u32) Option<i32>
```

#### `Outbound`

The sending half of a connection: the socket writer and the last serial it gave.
Dropping it shuts the sending direction down, which a message bus treats as a disconnect, so
keep it while the inbound half is still read.

```foundation
struct Outbound
```

#### `OutboundOutcome`

Restores the outbound half beside the serial of one message written to it.

```foundation
struct OutboundOutcome
```

Fields:

- `Outbound Option<own Outbound>`
- `Value Result<u32, Error>`

#### `Outcome`

Restores the connection beside the outcome of one operation.

```foundation
struct Outcome<T>
```

Fields:

- `Connection Option<own Connection>`

  Restores the connection, when it is still usable.
- `Value Result<T, Error>`

  Holds the result of the operation.

#### `Preamble`

Describes the fixed start of a message: how many more bytes follow it.

```foundation
struct Preamble
```

Fields:

- `BigEndian bool`

  Tells that the message is marshalled in big-endian order.
- `Kind u8`

  Holds the message type code.
- `Flags u8`

  Holds the header flags.
- `BodyLength u64`

  Counts the body bytes.
- `Serial u32`

  Holds the serial of the message.
- `FieldsLength u64`

  Counts the bytes of the header field array, without its padding.

##### Methods

###### `Rest`

Counts the bytes that follow the 16 byte preamble.

```foundation
fn Rest(self) u64
```

#### `SignatureCursor`

Walks a D-Bus type signature one complete type at a time.

```foundation
struct SignatureCursor
```

##### Methods

###### `Done`

Reports whether every type was consumed.

```foundation
fn Done(self) bool
```

###### `Next`

Consumes and returns the next type code.

```foundation
fn Next(&self) u64
```

###### `Peek`

Returns the next type code without consuming it, or 0 at the end.

```foundation
fn Peek(self) u64
```

###### `Single`

Consumes one complete type and returns its signature.

```foundation
fn Single(&self) String
```

### Enums

#### `Error`

Tells why a bus operation did not complete.

```foundation
enum Error
```

Variants:

- `Io`

  The socket could not be opened, or reading or writing it failed.
- `Closed`

  The bus closed the connection.
- `Rejected`

  The bus refused the EXTERNAL authentication.
- `Protocol`

  The peer sent bytes that are not a valid message or handshake line.
- `Invalid`

  The message could not be marshalled.

#### `MessageKind`

Names the four D-Bus message types.

```foundation
enum MessageKind
```

Variants:

- `MethodCall`

  Asks an object to run a method.
- `MethodReturn`

  Carries the result of a method call.
- `Failure`

  Reports that a method call failed.
- `Signal`

  Announces an event to whoever subscribed.

#### `NameReply`

Tells how the bus answered a request to own a well-known name.

```foundation
enum NameReply
```

Variants:

- `PrimaryOwner`

  This connection now owns the name.
- `InQueue`

  The request waits behind the current owner.
- `Exists`

  Another connection owns the name and the request did not queue.
- `AlreadyOwner`

  This connection already owned the name.

### Functions

#### `AlignmentOf`

Returns the alignment of the first type of a signature.

```foundation
fn AlignmentOf(signature String) u64
```

#### `Call`

Sends a method call and waits for its reply.

Messages that arrive meanwhile are kept for `Receive`. A reply of kind
`Failure` is returned as a message; inspect `Kind` and `ErrorName`.

```foundation
task Call($connection own Connection, $message own Message) Outcome<own Message>
```

#### `Connect`

/ Connects to the bus listening on a Unix socket path and says Hello.

```foundation
task Connect($path String) Result<own Connection, Error>
```

#### `ConnectAddress`

/ Tries the filesystem and abstract Unix addresses in the order offered by the bus.

```foundation
task ConnectAddress($address String) Result<own Connection, Error>
```

#### `ConnectionUser`

Asks the bus which Unix user owns a connection.

```foundation
task ConnectionUser($connection own Connection, $name String) Outcome<u32>
```

#### `DecodeArguments`

Reads the arguments of a message with the given signature as one tuple,
as GDBus hands them over.

```foundation
fn DecodeArguments(&decoder Decoder, signature String) Variant
```

#### `DecodeValue`

Reads one value of a single complete type as a GVariant value. After a
failed read the value is meaningless and the decoder reports Failed.

```foundation
fn DecodeValue(&decoder Decoder, kind String) Variant
```

#### `DoNotQueue`

Flag for `RequestName`: fail instead of waiting behind the owner.

```foundation
fn DoNotQueue() u32
```

#### `EncodeArguments`

Writes the members of a tuple as the arguments of a message and returns
their signature, which is "" for the unit tuple. A value that is not a
tuple fails the encoder.

```foundation
fn EncodeArguments(&encoder Encoder, arguments Variant) String
```

#### `EncodeValue`

Writes a GVariant value in its D-Bus form. D-Bus has no maybe types, so
a value that holds one fails the encoder.

```foundation
fn EncodeValue(&encoder Encoder, value Variant) void
```

#### `Marshal`

Marshals a message for the wire under the given serial.

```foundation
fn Marshal(message Message, serial u32) Option<own Bytes>
```

#### `MaxMessage`

Largest message the D-Bus specification allows.

```foundation
fn MaxMessage() u64
```

#### `NewAddMatch`

Builds the call that subscribes the connection to the messages a match rule selects, such as
`type='signal',interface='org.freedesktop.portal.Settings'`. The bus answers with an empty return.

```foundation
fn NewAddMatch(rule String) own Message
```

#### `NewDecoder`

Creates a decoder over marshalled bytes.

```foundation
fn NewDecoder($data own Bytes, bigEndian bool) own Decoder
```

#### `NewEncoder`

Creates an empty encoder.

```foundation
fn NewEncoder() Option<own Encoder>
```

#### `NewFailure`

Creates the error reply to a call, carrying one explanatory String.

```foundation
fn NewFailure(call Message, name String, reason String) own Message
```

#### `NewFailureFor`

Creates the error reply to the call numbered `serial` from `destination`, carrying one
explanatory String.

```foundation
fn NewFailureFor(destination String, serial u32, name String, reason String) own Message
```

#### `NewMethodCall`

Creates a method call with no arguments.

```foundation
fn NewMethodCall(destination String, path String, interface String, member String) own Message
```

#### `NewReturn`

Creates the empty successful reply to a call.

```foundation
fn NewReturn(call Message) own Message
```

#### `NewReturnFor`

Creates the empty successful reply to the call numbered `serial` from `destination`, for a reply
composed after the call itself was handed on.

```foundation
fn NewReturnFor(destination String, serial u32) own Message
```

#### `NewSignal`

Creates a signal with no arguments.

```foundation
fn NewSignal(path String, interface String, member String) own Message
```

#### `NewSignatureCursor`

Creates a cursor over a signature.

```foundation
fn NewSignatureCursor(value String) SignatureCursor
```

#### `Parse`

Rebuilds a message from its preamble and the bytes that followed it.

```foundation
fn Parse(preamble Preamble, $rest own Bytes) Option<own Message>
```

#### `ParsePreamble`

Reads the fixed 16 byte start of a message.

```foundation
fn ParsePreamble($data own Bytes) Option<Preamble>
```

#### `PreambleSize`

Size of the fixed start of every message.

```foundation
fn PreambleSize() u64
```

#### `Receive`

Returns the next message for this connection, in arrival order.

```foundation
task Receive($connection own Connection) Outcome<own Message>
```

#### `ReceiveOn`

Returns the next message of the inbound half, in arrival order.

```foundation
task ReceiveOn($inbound own Inbound) InboundOutcome
```

#### `RequestName`

Asks the bus for a well-known name.

```foundation
task RequestName($connection own Connection, $name String, flags u32) Outcome<NameReply>
```

#### `Send`

Sends one message and reports the serial it was given.

```foundation
task Send($connection own Connection, $message own Message) Outcome<u32>
```

#### `SendOn`

Sends one message on the outbound half and reports the serial it was given.

```foundation
task SendOn($outbound own Outbound, $message own Message) OutboundOutcome
```

#### `SessionBusPath`

Path of the session bus socket, from `DBUS_SESSION_BUS_ADDRESS`, or `$XDG_RUNTIME_DIR/bus` when
the address is unset and that socket exists.

```foundation
fn SessionBusPath() Option<String>
```

#### `SessionBusPathFrom`

Returns the socket path of the first `unix:path=` entry of a bus address, or the `bus` socket in
`runtime` when the address names none.

```foundation
fn SessionBusPathFrom(address String, runtime String) Option<String>
```

#### `Split`

Splits a connection into its halves; messages kept for `Receive` stay with the inbound half.

```foundation
fn Split($connection own Connection) own Halves
```

#### `SystemBusPath`

Path of the system bus socket.

```foundation
fn SystemBusPath() String
```

#### `ValidInterface`

Reports whether a text is an interface or error name: two or more
elements of letters, digits and `_` with a `.` between them, none
starting with a digit, at most 255 bytes in all.

```foundation
fn ValidInterface(value String) bool
```

#### `ValidMember`

Reports whether a text is a member name: letters, digits and `_`, not
starting with a digit, at most 255 bytes.

```foundation
fn ValidMember(value String) bool
```

#### `ValidObjectPath`

Reports whether a text is an object path: `/`, or elements of letters,
digits and `_`, each after a `/`.

```foundation
fn ValidObjectPath(value String) bool
```

#### `ValidSignature`

Reports whether value is a well-formed signature of complete types.

```foundation
fn ValidSignature(value String) bool
```
