# Foundation API Reference

## Package `binder`

### Types

#### `Driver`

An open binder device: the descriptor, the read-only area where the
driver puts what other processes send, and the buffers of one
BINDER_WRITE_READ exchange.

```foundation
struct Driver
```

#### `Incoming`

One call that arrived for a binder of this process.

```foundation
struct Incoming
```

Fields:

- `Cookie u64`
- `Code u32`
- `OneWay bool`
- `SenderPid i32`
- `SenderUid u32`

#### `Object`

A binder object read from a parcel: a binder of this process (by its
cookie), a handle to a binder of another process, or a file descriptor.

```foundation
struct Object
```

Fields:

- `Kind ObjectKind`
- `Handle u32`
- `Cookie u64`
- `Descriptor i32`

#### `Parcel`

A parcel being written: data and the offsets of the binder objects in it.

```foundation
struct Parcel
```

##### Methods

###### `Append`

Appends another parcel, its binder objects and descriptors included.

```foundation
fn Append(&self, other Parcel) void
```

###### `BeginBundle`

Starts a Java Bundle of `entries` entries. Its length is written by
EndBundle with the position this returns.

```foundation
fn BeginBundle(&self, entries u32) u64
```

###### `BeginParcelableValue`

Starts a Bundle entry named `key` holding a parcelable of the Java
class `className`; write its fields, then call EndValue with the
position this returns.

```foundation
fn BeginParcelableValue(&self, key String, className String) u64
```

###### `BeginStructure`

Starts an AIDL parcelable: its size, counted from here, is written by
EndStructure with the position this returns.

```foundation
fn BeginStructure(&self) u64
```

###### `Bool`

```foundation
fn Bool(&self, value bool) void
```

###### `EndBundle`

```foundation
fn EndBundle(&self, start u64) void
```

###### `EndStructure`

```foundation
fn EndStructure(&self, start u64) void
```

###### `EndValue`

```foundation
fn EndValue(&self, start u64) void
```

###### `FileDescriptor`

Writes a file descriptor the receiver gets a copy of.

```foundation
fn FileDescriptor(&self, descriptor i32) void
```

###### `Float`

```foundation
fn Float(&self, value f32) void
```

###### `Int32`

```foundation
fn Int32(&self, value i32) void
```

###### `InterfaceToken`

Writes the header a service checks before it reads the arguments of
a call on the interface named `descriptor`.

```foundation
fn InterfaceToken(&self, descriptor String) void
```

###### `Length`

```foundation
fn Length(self) u64
```

###### `Local`

Writes a binder of this process; `cookie` names it when calls on it
come back.

```foundation
fn Local(&self, cookie u64) void
```

###### `NullBinder`

Writes a null binder, which takes no slot among the objects.

```foundation
fn NullBinder(&self) void
```

###### `NullBundle`

Writes a Bundle that is null.

```foundation
fn NullBundle(&self) void
```

###### `NullString16`

```foundation
fn NullString16(&self) void
```

###### `ParcelFileDescriptor`

Writes a file descriptor as an AIDL ParcelFileDescriptor; -1 writes
a null one.

```foundation
fn ParcelFileDescriptor(&self, descriptor i32) void
```

###### `Parcelable`

Starts a parcelable field, argument or array element as the NDK
and C++ backends write them: a presence word, then the structure.
End it with EndStructure.

```foundation
fn Parcelable(&self) u64
```

###### `Remote`

Writes a handle to a binder of another process.

```foundation
fn Remote(&self, handle u32) void
```

###### `ServiceError`

Writes the status of an AIDL reply that failed with a code of the
interface, such as an UNSUPPORTED of a HAL.

```foundation
fn ServiceError(&self, code i32) void
```

###### `String16`

Writes a string as UTF-16 with its length in code units and a
terminating zero, as Java and AIDL strings travel.

```foundation
fn String16(&self, value String) void
```

###### `Success`

Writes the status that starts every AIDL reply: no exception.

```foundation
fn Success(&self) void
```

###### `Word32`

```foundation
fn Word32(&self, value u32) void
```

###### `Word64`

```foundation
fn Word64(&self, value u64) void
```

#### `Process`

This process as a binder peer: one open driver and the loop that serves
incoming calls while waiting for replies.

```foundation
struct Process
```

##### Methods

###### `Call`

Calls `code` on the binder behind `handle` and waits for the reply,
serving calls that arrive meanwhile with `service`.

```foundation
fn Call(&self, handle u32, code u32, parcel Parcel, &handler Service) Result<Reply, i32>
```

###### `Descriptor`

Returns the descriptor of the driver, to wait on with other events.

```foundation
fn Descriptor(self) i32
```

###### `Done`

Gives a reply buffer back to the driver and closes the descriptors
it brought.

```foundation
fn Done(&self, reply Reply) void
```

###### `Forget`

Lets go of a handle kept with Keep.

```foundation
fn Forget(&self, handle u32) Result<void, i32>
```

###### `Keep`

Keeps a handle received in a call valid after its buffer is freed,
as a callback binder needs.

```foundation
fn Keep(&self, handle u32) Result<void, i32>
```

###### `Send`

Sends `code` to `handle` without waiting for an answer.

```foundation
fn Send(&self, handle u32, code u32, parcel Parcel) Result<void, i32>
```

###### `Serve`

Serves calls until the driver fails.

```foundation
fn Serve(&self, &handler Service) i32
```

###### `ServeFor`

Serves the calls that arrive within `milliseconds`, or waits for
none when it is 0, so a loop can do timed work between them.
Returns whether any arrived.

```foundation
fn ServeFor(&self, &handler Service, milliseconds i32) Result<bool, i32>
```

#### `Reader`

A parcel received from the driver, read in order. Reading past the end
sets `Failed` and returns zeros.

```foundation
struct Reader
```

Fields:

- `Failed bool`

##### Methods

###### `Bool`

```foundation
fn Bool(&self) bool
```

###### `Float`

```foundation
fn Float(&self) f32
```

###### `Int32`

```foundation
fn Int32(&self) i32
```

###### `InterfaceToken`

Checks the header of a call and that it names `descriptor`.

```foundation
fn InterfaceToken(&self, descriptor String) bool
```

###### `Keep`

Asks to keep a binder handle this transaction brought once the
transaction has been served; the kernel drops it otherwise. Release
it later with Process.Forget. Returns false when too many handles
were already kept from this transaction.

```foundation
fn Keep(&self, handle u32) bool
```

###### `Object`

Reads the binder object at the current position.

```foundation
fn Object(&self) Object
```

###### `ObjectAt`

```foundation
fn ObjectAt(&self, index u64) Object
```

###### `ObjectCount`

Moves to an absolute position inside the parcel.

```foundation
fn ObjectCount(self) u64
```

###### `ParcelFileDescriptor`

Reads an AIDL ParcelFileDescriptor; a null one reads as -1. The
descriptor belongs to the caller, who closes it: the ones a
transaction brought are closed once it has been served.

```foundation
fn ParcelFileDescriptor(&self) i32
```

###### `Parcelable`

Reads a parcelable as the NDK and C++ backends write it and returns
where it ends; a null one is an error.

```foundation
fn Parcelable(&self) Result<u64, i32>
```

###### `Position`

```foundation
fn Position(self) u64
```

###### `Present`

Reads a presence word, as nullable AIDL values start with.

```foundation
fn Present(&self) bool
```

###### `Remaining`

```foundation
fn Remaining(self) u64
```

###### `Seek`

```foundation
fn Seek(&self, position u64) void
```

###### `Skip`

Skips `size` bytes, as for a field this reader does not need.

```foundation
fn Skip(&self, size u64) void
```

###### `SkipParcelable`

Skips a parcelable, null or not.

```foundation
fn SkipParcelable(&self) void
```

###### `SkipParcelables`

Skips an array of parcelables, null or not.

```foundation
fn SkipParcelables(&self) void
```

###### `SkipWords`

Skips an array of 32-bit values, such as ints, floats or enums.

```foundation
fn SkipWords(&self) void
```

###### `String16`

Reads a UTF-16 string; a null string reads as empty with `present`
false.

```foundation
fn String16(&self) String
```

###### `Structure`

Reads the size that starts an AIDL parcelable and returns the
position where it ends; fields a newer writer appended are skipped
by seeking there once the known ones are read.

```foundation
fn Structure(&self) u64
```

###### `Word32`

```foundation
fn Word32(&self) u32
```

###### `Word64`

```foundation
fn Word64(&self) u64
```

#### `Reply`

A reply received for a call this process made. Release it with
Process.Done once read.

```foundation
struct Reply
```

Fields:

- `Data Reader`
- `Status i32`

### Enums

#### `ObjectKind`

What a parcel carries at one of its object offsets.

```foundation
enum ObjectKind
```

Variants:

- `Local`
- `Remote`
- `Descriptor`
- `Unknown`

### Contracts

#### `Service`

Answers the calls that arrive for the binders of this process. A
service writes the reply after the status and returns true, or returns
false to answer with an error status.

```foundation
contract Service
```

Methods:

##### `Transact`

```foundation
fn Transact(&self, call Incoming, &data Reader, &reply Parcel, &process Process) bool
```

### Functions

#### `DumpCall`

The code that asks a service to write its state, as `dumpsys` does.

```foundation
fn DumpCall() u32
```

#### `DumpParcel`

Builds a dump call: the descriptor the service writes its state to,
then the arguments `dumpsys` would pass it.

```foundation
fn DumpParcel(output i32, words [String]) own Parcel
```

#### `FirstCall`

The first code AIDL gives to the methods of an interface.

```foundation
fn FirstCall() u32
```

#### `HashCall`

```foundation
fn HashCall() u32
```

#### `InterfaceCall`

Codes every binder answers, whatever its interface.

```foundation
fn InterfaceCall() u32
```

#### `NewParcel`

```foundation
fn NewParcel() own Parcel
```

#### `OpenDriver`

Opens a binder device such as /dev/binder, checks that the driver speaks
protocol 8 and maps the area that receives transactions. `threads` is how
many extra looper threads the driver may ask for.

```foundation
fn OpenDriver(path String, threads u32) Result<own Driver, i32>
```

#### `OpenProcess`

Opens /dev/binder for this process.

It also ignores signal 35, which Android's debuggerd sends to ask a
process for its stacks: without bionic's handler for it, the process
would end and take its clients down with it.

```foundation
fn OpenProcess(threads u32) Result<own Process, i32>
```

#### `PingCall`

```foundation
fn PingCall() u32
```

#### `ReaderOf`

Reads a parcel that lives in a block of this process, as tests and
replies built here do.

```foundation
fn ReaderOf(parcel Parcel) Reader
```

#### `ShellCommandCall`

The code that runs a command line in a service, as `cmd` does.

```foundation
fn ShellCommandCall() u32
```

#### `ShellCommandParcel`

Builds the arguments of a shell command call: the descriptors the
command reads from and writes to, its words, and no callback or result
receiver.

```foundation
fn ShellCommandParcel(input i32, output i32, error i32, words [String]) own Parcel
```

#### `UnknownTransaction`

The status a service answers when it does not know a call.

```foundation
fn UnknownTransaction() i32
```

#### `VersionCall`

AIDL codes that ask a stable interface for its version and hash.

```foundation
fn VersionCall() u32
```
