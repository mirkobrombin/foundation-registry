# Foundation API Reference

## Package `linux`

### Types

#### `Accepted`

A connection taken from a listening socket.

```foundation
struct Accepted
```

Fields:

- `Descriptor i32`

  Holds the descriptor of the connection, to read, write and close.
- `Peer Peer`

  Tells who connected.

#### `Arrived`

A signal taken from a watch.

```foundation
struct Arrived
```

Fields:

- `Number i32`

  Holds the signal number; zero means none was waiting.
- `Sender i32`

  Identifies the process that sent it, when the kernel knows.

#### `AxisRange`

The range an absolute axis of an input device reports.

```foundation
struct AxisRange
```

Fields:

- `Value i32`
- `Minimum i32`
- `Maximum i32`
- `Fuzz i32`
- `Flat i32`
- `Resolution i32`

  Holds units per millimetre, or zero when the device does not say.

#### `Carried`

Bytes taken from a Unix socket and the descriptors sent along.

```foundation
struct Carried
```

Fields:

- `Data own Bytes`

  Holds the bytes; none means the other end closed the socket.
- `Descriptors own Queue<i32>`

  Holds the descriptors, in the order they came; the receiver owns
  and closes them.

#### `Change`

One thing that happened to a watched path.

```foundation
struct Change
```

Fields:

- `Watch i32`

  Names the watch it belongs to.
- `Events u32`

  Holds the events, added together.
- `Name String`

  Names the file inside a watched directory; empty for the path itself.
- `Next u64`

  Holds the offset of the change that follows in the same read.

##### Methods

###### `Has`

Reports whether the change includes an event.

```foundation
fn Has(self, event u32) bool
```

#### `Datagram`

One datagram and who sent it.

```foundation
struct Datagram
```

Fields:

- `Data own Bytes`

  Holds what was sent.
- `Sender Peer`

  Tells who sent it.

#### `DescriptorFacts`

What the kernel reports about the file behind a descriptor.

```foundation
struct DescriptorFacts
```

Fields:

- `Mode u32`

  Holds the type and permission bits.
- `Size u64`

  Counts the bytes of a regular file.
- `User u32`

  Holds the id of the owning user.
- `Group u32`

  Holds the id of the owning group.

##### Methods

###### `IsRegular`

Reports whether this is a regular file.

```foundation
fn IsRegular(self) bool
```

#### `DeviceEvent`

What `DeviceWatch.Next` found.

```foundation
struct DeviceEvent
```

Fields:

- `Properties String`

  Holds the properties of the device as `NAME=value` lines, such as
  `ACTION=add` and `SUBSYSTEM=usb`.
- `Found bool`

  Tells that an event was taken; false when none was waiting.
- `Lost bool`

  Tells that the kernel dropped events because they were not taken
  in time: look at the devices again instead of trusting the events.
- `Broken bool`

  Tells that the socket is of no use any more.

#### `DeviceNumbers`

The numbers of a character device.

```foundation
struct DeviceNumbers
```

Fields:

- `Major u32`
- `Minor u32`

#### `DeviceWatch`

A watch on the events of some devices. Where a device manager runs,
the events are the ones it announces once a device is set up, and the
kernel drops the others before they wake the program; elsewhere they
are the kernel's own.

```foundation
struct DeviceWatch
```

Fields:

- `Descriptor i32`

  Holds the descriptor to wait on.

##### Methods

###### `Close`

Stops watching.

```foundation
fn Close(&self) void
```

###### `Managed`

Tells that the events come from a device manager, with the kernel
doing the choosing.

```foundation
fn Managed(self) bool
```

###### `Next`

Takes the next event, without waiting.

```foundation
fn Next(self) DeviceEvent
```

#### `Ended`

How a child process ended.

```foundation
struct Ended
```

Fields:

- `Process i32`

  Identifies the process; zero means no child has ended.
- `Code i32`

  Holds the exit status of a program that ended by itself.
- `Signal i32`

  Holds the signal that ended the program, or zero.

##### Methods

###### `Any`

Reports whether a child was collected.

```foundation
fn Any(self) bool
```

###### `Clean`

Reports whether the program ended by itself with status zero.

```foundation
fn Clean(self) bool
```

###### `Signaled`

Reports whether a signal ended the program.

```foundation
fn Signaled(self) bool
```

###### `Text`

Tells how the program ended in the words Go uses for it, such as
`exit status 1` or `signal: killed`.

```foundation
fn Text(self) String
```

#### `File`

An open file or device, closed when its owner goes away.

```foundation
struct File
```

##### Methods

###### `Control`

Sends a control request whose argument is a structure in memory.

The structure starts with `payload` and is zero-filled up to `size`
bytes; what the kernel left in it comes back.

```foundation
fn Control(self, request u64, payload Bytes, size u64) Result<own Bytes, Error>
```

###### `ControlValue`

Sends a control request that passes one integer and returns one.

```foundation
fn ControlValue(self, request u64, value u64) Result<i64, Error>
```

###### `Descriptor`

Returns the kernel descriptor, for requests that name another file.

```foundation
fn Descriptor(self) i32
```

#### `FileImage`

A file mapped into memory for reading at random offsets. Mapping it
again is cheap: every mapping of the same file shares its pages.

```foundation
struct FileImage
```

##### Methods

###### `Byte`

Returns the byte at an offset, or zero past the end.

```foundation
fn Byte(self, offset u64) u8
```

###### `Len`

Returns how many bytes the file held.

```foundation
fn Len(self) u64
```

###### `Read`

Copies `size` bytes from `offset` out of the file.

```foundation
fn Read(self, offset u64, size u64) Result<own Bytes, Error>
```

###### `Word64`

Returns the little-endian 64-bit word at an offset, or zero when
it does not fit in the file.

```foundation
fn Word64(self, offset u64) u64
```

#### `FileStatus`

What the kernel reports about one file.

```foundation
struct FileStatus
```

Fields:

- `Mode u32`

  Holds the type and permission bits.
- `Size u64`

  Counts the bytes of a regular file.
- `Device u64`

  Identifies the file system the file lives on.
- `Major u32`

  Holds the major number of a device node.
- `Minor u32`

  Holds the minor number of a device node.

##### Methods

###### `IsBlockDevice`

Reports whether this is a block device node.

```foundation
fn IsBlockDevice(self) bool
```

###### `IsCharacterDevice`

Reports whether this is a character device node.

```foundation
fn IsCharacterDevice(self) bool
```

###### `IsDirectory`

Reports whether this is a directory.

```foundation
fn IsDirectory(self) bool
```

###### `IsExecutable`

Reports whether any execute permission bit is set.

```foundation
fn IsExecutable(self) bool
```

###### `IsRegular`

Reports whether this is a regular file.

```foundation
fn IsRegular(self) bool
```

###### `IsSymbolicLink`

Reports whether this is a symbolic link; only `LinkStatus` can see one.

```foundation
fn IsSymbolicLink(self) bool
```

#### `Finished`

What a program left when it ended.

```foundation
struct Finished
```

Fields:

- `ExitCode i32`

  Holds the exit status, or 128 plus the signal that ended the program.
- `Output own Bytes`

  Holds standard output followed by standard error, up to the limit.

#### `InterfaceAddress`

One address of a network interface that is up.

```foundation
struct InterfaceAddress
```

Fields:

- `Interface String`

  Holds the name of the interface, as `wlan0`.
- `Address String`

  Holds the address, without a port.
- `Prefix u32`

  Holds the length of the network prefix in bits.
- `Running bool`

  Tells whether the interface is running as well as up: its link is
  ready to carry traffic.

#### `KernelMessage`

One message taken from a netlink socket that does not block.

```foundation
struct KernelMessage
```

Fields:

- `Data own Bytes`

  Holds the bytes, empty when nothing was waiting.
- `Lost bool`

  Tells that the kernel dropped messages since the last read.

#### `LandlockRules`

A Landlock ruleset being filled before it is enforced on this process.

```foundation
struct LandlockRules
```

Fields:

- `Descriptor i32`
- `Handled u64`

##### Methods

###### `Allow`

Grants rights beneath path; rights the ruleset does not handle are ignored.

```foundation
fn Allow(self, path String, rights u64) Result<void, Error>
```

###### `Close`

Releases the ruleset; an enforced ruleset stays in force.

```foundation
fn Close(self) void
```

###### `Enforce`

Enforces the ruleset on the calling thread and on every program it starts.
New privileges must be forbidden first.

```foundation
fn Enforce(self) Result<void, Error>
```

#### `Library`

A shared library loaded into this process. It stays loaded until the
process ends, so the addresses it hands out stay valid.

```foundation
struct Library
```

##### Methods

###### `Symbol`

Returns the address of a function or variable the library exports,
or 0 when it has none of that name. Calling it needs a cast to the
C function pointer type it has, in an unsafe block.

```foundation
fn Symbol(self, name String) usize
```

#### `LocalReceived`

One datagram on a Unix socket and where it came from.

```foundation
struct LocalReceived
```

Fields:

- `Data own Bytes`

  Holds what was sent.
- `From String`

  Holds the path of the sender, its abstract name with a leading `@`,
  or nothing for a sender with no name.

#### `LocalTime`

A moment as a clock and a calendar show it in the time zone of the
system.

```foundation
struct LocalTime
```

Fields:

- `Year i64`

  Holds the year in full, as in 2026.
- `Month i64`

  Counts from 1 for January.
- `Day i64`

  Counts the day of the month from 1.
- `Hour i64`

  Counts the hour from 0 to 23.
- `Minute i64`

  Counts the minute from 0 to 59.
- `Second i64`

  Counts the second from 0 to 59.
- `Weekday i64`

  Counts from 0 for Sunday.
- `Offset i64`

  Holds how many seconds local time is ahead of UTC.

#### `Mapping`

A part of a file mapped into memory, shared with every other mapping
of the same file. It is unmapped when its owner goes away.

```foundation
struct Mapping
```

##### Methods

###### `Read`

Copies `size` bytes from `offset` out of the mapping.

```foundation
fn Read(self, offset u64, size u64) Result<own Bytes, Error>
```

###### `Size`

Returns the size of the mapping in bytes.

```foundation
fn Size(self) u64
```

###### `Write`

Copies bytes into the mapping at `offset`.

```foundation
fn Write(self, offset u64, data Bytes) Result<void, Error>
```

#### `MountFailure`

Says why a mapped mount failed: the stage and the errno value.

```foundation
struct MountFailure
```

Fields:

- `Step MountStep`

  Tells the stage.
- `Code i32`

  Holds the errno value; `ErrorText` words it.

#### `Ownership`

Who owns a file.

```foundation
struct Ownership
```

Fields:

- `User u32`

  Holds the id of the owning user.
- `Group u32`

  Holds the id of the owning group.

#### `Peer`

Who is at the other end of a Unix socket.

```foundation
struct Peer
```

Fields:

- `Known bool`

  Tells whether the kernel named the peer at all.
- `Process i32`

  Holds its process id.
- `User u32`

  Holds the numeric id of its user.
- `Group u32`

  Holds the numeric id of its group.

#### `PipeEnds`

The two ends of a pipe: what is written to `Writer` is read from
`Reader`.

```foundation
struct PipeEnds
```

Fields:

- `Reader i32`

  Holds the descriptor to read from.
- `Writer i32`

  Holds the descriptor to write to.

#### `Poller`

Watches descriptors and tells which one has something to read. It is
closed when its owner goes away.

```foundation
struct Poller
```

##### Methods

###### `Descriptor`

Returns the descriptor of the poller itself, readable when one of the
descriptors it watches is ready, so a poller can be watched by
another.

```foundation
fn Descriptor(self) i32
```

###### `Forget`

Stops watching a descriptor. Do it before closing the descriptor.

```foundation
fn Forget(self, descriptor i32) Result<void, Error>
```

###### `Wait`

Waits until a watched descriptor is ready, at most the given number
of milliseconds; a negative number waits without limit.

A descriptor stays ready until it is read, so each call reports one.

```foundation
fn Wait(self, milliseconds i64) Result<Ready, Error>
```

###### `Watch`

Starts watching a descriptor; `token` comes back when it is ready.

```foundation
fn Watch(self, descriptor i32, token u64) Result<void, Error>
```

###### `WatchUrgent`

Starts watching a descriptor for an exceptional condition instead of
data, as a memory pressure trigger raises.

```foundation
fn WatchUrgent(self, descriptor i32, token u64) Result<void, Error>
```

###### `WatchWritable`

Has a watched descriptor also come back with `Ready.Writable` when
it can take writes, or stop doing so. Writes are reported only
while nothing waits to be read on it.

```foundation
fn WatchWritable(self, descriptor i32, token u64, on bool) Result<void, Error>
```

#### `Program`

```foundation
struct Program
```

Fields:

- `Path String`

  Names the executable file.
- `Arguments String`

  Holds the whole argument vector, program name first, with a NUL byte
  after every entry.
- `Environment String`

  Holds the environment as `NAME=value` entries, a NUL byte after each.
- `Directory String`

  Names the directory to start in; empty keeps the current one.
- `Input i32`

  Gives the descriptor that becomes standard input; a negative one
  stands for `/dev/null`.
- `Output i32`

  Gives the descriptor that becomes standard output, likewise.
- `Error i32`

  Gives the descriptor that becomes standard error, likewise.
- `Cgroup i32`

  Gives the descriptor of a cgroup directory to start the program in,
  or a negative number to start it beside its parent.
- `NewSession bool`

  Tells to make the program the leader of a session of its own.
- `ControllingTerminal bool = false`

  Tells to make standard input the controlling terminal of the new
  session; it needs `NewSession` and a terminal as `Input`.
- `HasIdentity bool`

  Tells to run as `User` and `Group` instead of the caller, with the
  supplementary groups listed in `Groups` as numbers between spaces.
- `User u32`

  Holds the numeric id of the user to run as.
- `Group u32`

  Holds the numeric id of the group to run as.
- `Groups String`

  Lists the supplementary groups as numbers between spaces.
- `Passed String`

  Lists the descriptors, as numbers between spaces, that the program
  finds from descriptor 3 on. They are announced in `LISTEN_PID`,
  `LISTEN_FDS` and `LISTEN_FDNAMES`, the last holding `PassedNames`.
- `PassedNames String`

  Names the passed descriptors, with a colon between the names.
- `HasNice bool`

  Tells to run at `Nice` instead of the caller's niceness.
- `Nice i32`

  Holds the niceness to run at, from -20 to 19.
- `Policy i32`

  Gives the scheduling policy; a negative one keeps the caller's.
- `Priority i32`

  Holds the priority that goes with the scheduling policy.
- `IOPriority i32`

  Gives the I/O priority value; a negative one keeps the caller's.
- `FileMask i32 = -1`

  Gives the file mode creation mask; a negative one keeps the caller's.

#### `Ready`

What a poller found.

```foundation
struct Ready
```

Fields:

- `Token u64`

  Holds the token the descriptor was watched with.
- `TimedOut bool`

  Tells that the time ran out with nothing to report.
- `Closed bool`

  Tells that the other side went away and nothing is left to read.
- `Writable bool`

  Tells that the descriptor can take writes, when it was watched for
  that with `Poller.WatchWritable`.

#### `Received`

One datagram and the address it came from.

```foundation
struct Received
```

Fields:

- `Data own Bytes`

  Holds what was sent.
- `From String`

  Holds the sender, written as `LocalAddress` writes, or nothing when
  it is not an Internet address.

#### `Root`

A directory that file operations stay beneath, as Go's os.Root does:
every name is relative to it, and a name that leads out of it, through
"..", an absolute path or a symbolic link, fails with errno EXDEV.

```foundation
struct Root
```

Fields:

- `Descriptor i32`

  Holds the descriptor of the directory.

##### Methods

###### `ChangeMode`

Sets the permission bits of a file beneath the root, following a
final symbolic link that stays beneath it.

```foundation
fn ChangeMode(self, name String, mode u32) Result<void, Error>
```

###### `ChangeOwner`

Gives a file beneath the root an owner and a group, without
following a final symbolic link; -1 keeps either.

```foundation
fn ChangeOwner(self, name String, user i64, group i64) Result<void, Error>
```

###### `Close`

Closes the root.

```foundation
fn Close(self) void
```

###### `IsDirectory`

Reports whether a name beneath the root leads to a directory,
following links that stay beneath it.

```foundation
fn IsDirectory(self, name String) bool
```

###### `List`

Lists the names in a directory beneath the root, sorted bytewise,
each followed by a NUL byte. A name that is not UTF-8 fails the
listing with errno EILSEQ rather than being changed.

```foundation
fn List(self, name String) Result<String, Error>
```

###### `MakeAll`

Makes a directory beneath the root and every missing one above it,
each with the same mode, as Go's Root.MkdirAll does; a directory
that is already there is fine.

```foundation
fn MakeAll(self, name String, mode u32) Result<void, Error>
```

###### `MakeDirectory`

Creates one directory beneath the root.

```foundation
fn MakeDirectory(self, name String, mode u32) Result<void, Error>
```

###### `Open`

Opens a file beneath the root with open(2) flags and a mode for a
file it creates.

```foundation
fn Open(self, name String, flags i32, mode u32) Result<i32, Error>
```

###### `ReadLink`

Returns where a symbolic link beneath the root points. A target that
is not UTF-8 fails with errno EILSEQ.

```foundation
fn ReadLink(self, name String) Result<String, Error>
```

###### `Remove`

Removes a file or an empty directory beneath the root, as Go's
Root.Remove does.

```foundation
fn Remove(self, name String) Result<void, Error>
```

###### `RemoveAll`

Removes a name beneath the root and, when it is a directory,
everything in it, without following links, as Go's Root.RemoveAll
does; a name that is not there is fine.

```foundation
fn RemoveAll(self, name String) Result<void, Error>
```

###### `Rename`

Gives a file beneath the root a new name beneath it.

```foundation
fn Rename(self, from String, to String) Result<void, Error>
```

###### `SetTimes`

Sets when a file beneath the root was last read and changed.

```foundation
fn SetTimes(self, name String, seconds i64, nanoseconds i64) Result<void, Error>
```

###### `Status`

Reports on a file beneath the root without following a final
symbolic link; "." is the root itself.

```foundation
fn Status(self, name String) Result<RootEntry, Error>
```

###### `SymbolicLink`

Makes a symbolic link beneath the root that points at a target.

```foundation
fn SymbolicLink(self, target String, name String) Result<void, Error>
```

#### `RootEntry`

What a file beneath a root is, without following a final symbolic link.

```foundation
struct RootEntry
```

Fields:

- `Mode u32`

  Holds the type and permission bits.
- `Size u64`

  Counts the bytes of a regular file.
- `ModifiedSeconds i64`

  Holds the seconds of the last change since 1970 UTC.
- `ModifiedNanoseconds i64`

  Holds the nanoseconds within that second.

##### Methods

###### `IsDirectory`

Reports whether this is a directory.

```foundation
fn IsDirectory(self) bool
```

###### `IsLink`

Reports whether this is a symbolic link.

```foundation
fn IsLink(self) bool
```

###### `IsRegular`

Reports whether this is a regular file.

```foundation
fn IsRegular(self) bool
```

###### `Permissions`

Returns the permission bits.

```foundation
fn Permissions(self) u32
```

#### `Scratch`

Zeroed memory for tables and buffers that are read and written at any
offset; every access is checked against its size.

```foundation
struct Scratch
```

##### Methods

###### `Byte`

```foundation
fn Byte(self, offset u64) u8
```

###### `Fill`

Sets every byte to a value.

```foundation
fn Fill(self, value u8) void
```

###### `Len`

Returns how many bytes it holds.

```foundation
fn Len(self) u64
```

###### `ReadFrom`

Reads once from a descriptor into `size` bytes from `offset`,
retrying when a signal interrupts; returns how many bytes came, zero
at the end.

```foundation
fn ReadFrom(self, descriptor i32, offset u64, size u64) Result<u64, Error>
```

###### `SetByte`

```foundation
fn SetByte(self, offset u64, value u8) void
```

###### `SetWord32`

```foundation
fn SetWord32(self, offset u64, value u32) void
```

###### `Word32`

Reads a 32-bit word in the byte order of the machine.

```foundation
fn Word32(self, offset u64) u32
```

###### `WriteTo`

Writes the first `size` bytes to a descriptor whole.

```foundation
fn WriteTo(self, descriptor i32, size u64) Result<void, Error>
```

#### `SeccompFilter`

A seccomp filter being described before it is installed on this process.
Calls not named are allowed; calls of another architecture, and x32 calls,
are refused.

```foundation
struct SeccompFilter
```

Fields:

- `Refused own Queue<u32>`
- `Handed own Queue<u32>`
- `ClosedDomains own Queue<u32>`

##### Methods

###### `CloseSocketDomain`

Makes socket() fail with EPERM for an address family, such as 2 for IPv4.

```foundation
fn CloseSocketDomain(&self, domain u32) void
```

###### `Hand`

Hands the call to the listener, which answers it in place of the kernel.

```foundation
fn Hand(&self, number u32) void
```

###### `Install`

Installs the filter and empties this description. New privileges must be
forbidden first. Gives the listener descriptor with SeccompListener, -1
otherwise.

```foundation
fn Install(&self, flags u64) Result<i32, Error>
```

###### `Refuse`

Makes the call fail with EPERM.

```foundation
fn Refuse(&self, number u32) void
```

#### `SeccompNotice`

A system call a seccomp filter handed to its listener. The calling thread
waits until the listener answers.

```foundation
struct SeccompNotice
```

Fields:

- `Id u64`
- `Thread u32`
- `Call u32`
- `Architecture u32`

##### Methods

###### `Argument`

The call argument at index 0 to 5, as the raw register value.

```foundation
fn Argument(self, index u64) u64
```

###### `SignedArgument`

The low 32 bits of an argument read as a signed integer, as the kernel
reads int arguments such as descriptors.

```foundation
fn SignedArgument(self, index u64) i32
```

#### `Socket`

A datagram socket of a kind the standard library does not open: a Unix
one, a packet one bound to an interface, or a route netlink one. It is
closed when its owner goes away.

```foundation
struct Socket
```

##### Methods

###### `Descriptor`

Returns the descriptor, to watch with a poller; the socket still
owns it.

```foundation
fn Descriptor(self) i32
```

###### `Receive`

Waits up to the given milliseconds for one datagram and returns at
most limit bytes of it. No datagram in time is reported as an error
that `TimedOut` recognizes.

```foundation
fn Receive(self, limit u64, milliseconds u64) Result<own Bytes, Error>
```

###### `Send`

Sends one datagram: to the peer of a Unix socket, to the kernel on a
route socket, to every station of the interface on a packet socket.

```foundation
fn Send(self, data Bytes) Result<void, Error>
```

#### `SocketEnds`

The two ends of a connected pair of Unix stream sockets: what is
written to one is read from the other, descriptors included.

```foundation
struct SocketEnds
```

Fields:

- `First i32`

  Holds one end.
- `Second i32`

  Holds the other end.

#### `Space`

How much room a file system has.

```foundation
struct Space
```

Fields:

- `Total u64`

  Holds its whole size in bytes.
- `Free u64`

  Holds the bytes an ordinary user may still fill.

#### `SwitchChange`

A switch that changed on an input device.

```foundation
struct SwitchChange
```

Fields:

- `Changed bool`

  Tells whether a change was waiting at all.
- `Code u32`

  Holds the switch code.
- `On bool`

  Tells whether the switch is on.

#### `Switches`

The switches an input device has, such as a lid or a tablet mode switch.

```foundation
struct Switches
```

Fields:

- `Descriptor i32`

  Holds the descriptor of the device, opened without blocking.
- `Present u64`

  Has a bit set for every switch code the device reports.
- `State u64`

  Has a bit set for every switch that is on now.

#### `TerminalDimensions`

The terminal dimensions in cells and pixels.

```foundation
struct TerminalDimensions
```

Fields:

- `Columns u16`

  Character cells across.
- `Rows u16`

  Character cells down.
- `Width u16`

  Width in pixels, or zero when unknown.
- `Height u16`

  Height in pixels, or zero when unknown.

#### `TerminalPair`

The two ends of a new pseudo-terminal.

```foundation
struct TerminalPair
```

Fields:

- `Control i32`

  Holds the side the terminal emulator reads and writes.
- `Device i32`

  Holds the side a program sees as its terminal.

#### `Tool`

A tool to run and wait for.

```foundation
struct Tool
```

Fields:

- `Program String`

  Names the program: a path, or a bare name looked up in PATH.
- `Arguments String`

  Holds the whole argument vector, program name first, with a NUL
  byte after every entry.
- `Environment String`

  Holds the environment the tool starts in, as `NAME=value` entries
  with a NUL byte after each; empty gives it the one of this program.
- `Input String`

  Holds what the tool reads from its standard input.
- `Limit u64`

  Limits the bytes kept of each of what it prints; the rest is read
  and dropped.
- `Timeout u64`

  Limits how long it may run, in milliseconds; 0 sets no limit. A
  tool that runs longer is killed.
- `Split bool`

  Keeps standard error apart from standard output.
- `Directory String = ""`

  Names the directory the tool starts in; empty keeps the current one.

#### `ToolEnd`

What a tool left when it ended.

```foundation
struct ToolEnd
```

Fields:

- `ExitCode i32`

  Holds the exit status, or 128 plus the signal that ended the tool.
- `Output String`

  Holds what it printed: standard output, followed by standard error
  unless that was kept apart. Bytes that are not text read `?`.
- `Errors String`

  Holds standard error when it was kept apart.
- `TimedOut bool`

  Tells that the tool ran out of time and was killed.
- `Signal i32`

  Holds the signal that ended the tool, or 0 when it exited.

##### Methods

###### `Succeeded`

Reports whether the tool ended in time with status zero.

```foundation
fn Succeeded(self) bool
```

###### `Text`

Words how the tool ended as Go's exec.ExitError does:
`exit status 1` or `signal: killed`.

```foundation
fn Text(self) String
```

#### `ToolLines`

A running tool whose standard output is taken line by line while it
runs, as Go's bufio.Scanner over a command's stdout pipe does, with its
standard error kept for when it ends.

```foundation
struct ToolLines
```

##### Methods

###### `Finish`

Drops what is left of the output, waits for the tool to end and
tells how it ended, with its standard error in `Errors`.

```foundation
fn Finish(&self) Result<ToolEnd, Error>
```

###### `Next`

Waits for the next line the tool prints, without its line ending;
nothing once its output is closed and every line was taken.

```foundation
fn Next(&self) Option<String>
```

### Enums

#### `Access`

Tells how a file or device is opened.

```foundation
enum Access
```

Variants:

- `Read`

  Open for reading only.
- `ReadWrite`

  Open for reading and writing.

#### `Error`

Tells why the kernel refused an operation.

```foundation
enum Error
```

Variants:

- `NotFound`

  The path or device does not exist.
- `Permission`

  The caller may not do this.
- `Busy`

  The target is in use.
- `Exists`

  The target already exists.
- `Invalid`

  An argument was not acceptable.
- `NoDevice`

  The device is not there or not ready.
- `NoMedium`

  The drive holds no medium.
- `Other(code i32)`

  Any other failure, with its errno value.

#### `InputKind`

The kinds of input device a descriptor can be cut off from.

```foundation
enum InputKind
```

Variants:

- `Event`

  An event device under /dev/input.
- `RawHID`

  A raw HID device.

#### `KeyPress`

What reading the next key press of an input device found.

```foundation
enum KeyPress
```

Variants:

- `Pressed(code u32)`

  A key went down.
- `Idle`

  Nothing waits to be read.
- `Gone`

  The device went away.

#### `KeyboardMode`

The ways a terminal keyboard can report keys.

```foundation
enum KeyboardMode
```

Variants:

- `Silent`

  Sends nothing, for a display that reads the input devices itself.
- `Text`

  Sends text.

#### `MapAccess`

Tells what a mapping may do with its memory.

```foundation
enum MapAccess
```

Variants:

- `Read`

  Reads only.
- `Write`

  Writes only.
- `ReadWrite`

  Reads and writes.

#### `MountStep`

Tells which stage of a mapped mount failed.

```foundation
enum MountStep
```

Variants:

- `Namespace`

  Making the user namespace that carries the mapping.
- `OpenNamespace`

  Opening that namespace.
- `OpenTree`

  Cloning the source tree with open_tree.
- `Idmap`

  Setting the mapping with mount_setattr.
- `Move`

  Moving the clone onto the target with move_mount.

### Functions

#### `Accept`

Takes one waiting connection from a listening descriptor.

```foundation
fn Accept(descriptor i32) Result<Accepted, Error>
```

#### `ActivateTerminal`

Asks for the screen to switch to a terminal.

```foundation
fn ActivateTerminal(descriptor i32, number i32) Result<void, Error>
```

#### `ActiveTerminal`

Returns the number of the terminal on screen.

```foundation
fn ActiveTerminal(descriptor i32) Result<i32, Error>
```

#### `AddEncryptionKey`

Adds a raw fscrypt key, at most 64 bytes, to the file system holding a
directory, and returns its 16-byte identifier. The error is the errno
value; `ErrorText` words it.

```foundation
fn AddEncryptionKey(directory String, key Bytes) Result<own Bytes, i32>
```

#### `AdoptOrphans`

Makes this process the parent of every descendant whose own parent
ends, so that it can collect them.

```foundation
fn AdoptOrphans() Result<void, Error>
```

#### `Alive`

Reports whether a process id names a process.

```foundation
fn Alive(process i32) bool
```

#### `AllowBroadcast`

Lets a UDP socket send to broadcast addresses.

```foundation
fn AllowBroadcast(descriptor i32) Result<void, Error>
```

#### `AnswerWithDescriptor`

Puts a copy of `source` into the calling process and answers the call
with the new descriptor number, as if the call had opened it.

```foundation
fn AnswerWithDescriptor(listener i32, id u64, source i32) Result<i32, Error>
```

#### `AppendFlag`

Writes at the end of the file.

```foundation
fn AppendFlag() i32
```

#### `BindInternet`

Binds a UDP socket the way `ListenInternet` binds a TCP one.

```foundation
fn BindInternet(where String) Result<i32, Error>
```

#### `BindLocal`

Binds a Unix datagram socket to a path or an abstract name and returns
the descriptor.

```foundation
fn BindLocal(path String) Result<i32, Error>
```

#### `BindMount`

Mount flag: make a directory tree visible at a second place.

```foundation
fn BindMount() u64
```

#### `BroadcastUevent`

Announces a device to the programs that listen through libudev. The
body holds `NAME=value` lines and the tags are listed with a NUL byte
after each. Nobody listening is not an error.

```foundation
fn BroadcastUevent(descriptor i32, body String, subsystem String, kind String, tags String) Result<void, Error>
```

#### `BtrfsDeviceReady`

Asks btrfs whether every device of the file system a block device
belongs to is present.

```foundation
fn BtrfsDeviceReady(node String) Result<bool, Error>
```

#### `CallStillWaiting`

Whether the call is still waiting for an answer. Data read from the caller
before this check may have changed if it is no longer waiting.

```foundation
fn CallStillWaiting(listener i32, id u64) bool
```

#### `ChangeAt`

Returns the change that starts at an offset of what was read from a
watcher, or nothing when no whole change is left there.

```foundation
fn ChangeAt(data Bytes, offset u64) Option<Change>
```

#### `ChangeDescriptorMode`

Sets the permission bits of the file behind a descriptor.

```foundation
fn ChangeDescriptorMode(descriptor i32, mode u32) Result<void, Error>
```

#### `ChangeDescriptorOwner`

Gives the file behind a descriptor to a user and a group; a negative
number keeps the one it has.

```foundation
fn ChangeDescriptorOwner(descriptor i32, user i64, group i64) Result<void, Error>
```

#### `ChangeDirectory`

Makes path the working directory of this process.

```foundation
fn ChangeDirectory(path String) Result<void, Error>
```

#### `ChangeLinkOwner`

Changes the owner and the group of a path itself: for a symbolic link,
the link and not what it points at. A value of -1 leaves that one as it
is.

```foundation
fn ChangeLinkOwner(path String, user i64, group i64) Result<void, Error>
```

#### `ChangeMode`

Sets the permission bits of a file.

```foundation
fn ChangeMode(path String, mode u32) Result<void, Error>
```

#### `ChangeOwner`

Changes the owner and the group of a file. A value of -1 leaves that one
as it is.

```foundation
fn ChangeOwner(path String, user i64, group i64) Result<void, Error>
```

#### `ChangeRoot`

Makes path the root directory of this process.

```foundation
fn ChangeRoot(path String) Result<void, Error>
```

#### `CharacterDevice`

Returns the numbers of the character device at a path, following
links; refuses anything that is not a character device.

```foundation
fn CharacterDevice(path String) Result<DeviceNumbers, Error>
```

#### `ClearImmutable`

Clears the immutable attribute of a file, which efivarfs sets on every
variable. A file that does not exist is reported as `NotFound`.

```foundation
fn ClearImmutable(path String) Result<void, Error>
```

#### `ClockMicroseconds`

Returns the time in microseconds since 1970 UTC, or 0 when the clock
cannot be read.

```foundation
fn ClockMicroseconds() u64
```

#### `CloseDescriptor`

Closes a descriptor opened by this package.

```foundation
fn CloseDescriptor(descriptor i32) void
```

#### `Collect`

Collects one given child if it has ended, without waiting. The result
has no process while the child still runs. Unlike `Reap` it leaves the
other children alone, for a program whose libraries wait for children
of their own.

```foundation
fn Collect(process i32) Result<Ended, Error>
```

#### `ConnectInternet`

Starts a TCP connection to a numeric `address:port` or
`[address]:port` and returns its descriptor at once. The descriptor
does not wait: watch it with `Poller.WatchWritable`, and once it is
writable `ConnectOutcome` tells whether the connection is up.

```foundation
fn ConnectInternet(where String) Result<i32, Error>
```

#### `ConnectLocal`

Connects to a Unix socket somebody listens on, at a path or an abstract
name, and returns the descriptor.

Reads and writes on it wait, but each gives up with `NothingYet` after
the given number of milliseconds; zero waits without limit.

```foundation
fn ConnectLocal(path String, milliseconds u64) Result<i32, Error>
```

#### `ConnectOutcome`

Tells how a connection started with `ConnectInternet` went.

```foundation
fn ConnectOutcome(descriptor i32) Result<void, Error>
```

#### `ContinueCall`

Lets the call run as the kernel would have run it.

```foundation
fn ContinueCall(listener i32, id u64) Result<void, Error>
```

#### `ControlTerminalSwitches`

Has the kernel announce switches away from and onto a terminal with
the given signals and wait for `ReleaseTerminal` before it goes on.

```foundation
fn ControlTerminalSwitches(descriptor i32, release i32, acquire i32) Result<void, Error>
```

#### `CopyFile`

Copies the bytes of a file into another, which is created or emptied
first and given a mode.

```foundation
fn CopyFile(from String, to String, mode u32) Result<void, Error>
```

#### `CopySome`

Copies up to limit bytes from one open file to the other and returns
how many went across; none means the first one ended. Calling it in a
loop copies a large file while telling how far it got.

```foundation
fn CopySome(from i32, to i32, limit u64) Result<u64, Error>
```

#### `CreateFlag`

Creates the file when it is missing.

```foundation
fn CreateFlag() i32
```

#### `CreateNew`

Creates a file that must not exist yet, open to read and write, with the
given permission bits less the process mask.

```foundation
fn CreateNew(path String, mode u32) Result<i32, Error>
```

#### `Created`

Event: a file was created in a watched directory.

```foundation
fn Created() u32
```

#### `DenyDumping`

Keeps this process out of core dumps and stops processes of the same
user from attaching to it or reading its memory.

```foundation
fn DenyDumping() Result<void, Error>
```

#### `DenySetGroups`

Turns off setgroups in the user namespace of `process`, as the kernel
requires before an unprivileged process writes a group map.

```foundation
fn DenySetGroups(process u32) Result<void, Error>
```

#### `Describe`

Describes an error in a few words for a log line.

```foundation
fn Describe(error Error) String
```

#### `DescriptorDevice`

Returns the device number of the file system that holds the file behind
a descriptor, as the kernel encodes it in st_dev.

```foundation
fn DescriptorDevice(descriptor i32) Result<u64, Error>
```

#### `DescriptorSize`

Returns the size in bytes of the file behind a descriptor.

```foundation
fn DescriptorSize(descriptor i32) Result<u64, Error>
```

#### `DescriptorStatus`

Reports on the file behind a descriptor.

```foundation
fn DescriptorStatus(descriptor i32) Result<DescriptorFacts, Error>
```

#### `Detach`

Unmount flag: detach now and clean up when the mount is no longer busy.

```foundation
fn Detach() i32
```

#### `DirectoryFlag`

Opens only a directory.

```foundation
fn DirectoryFlag() i32
```

#### `DoNotWait`

Makes reads of a descriptor return at once when nothing is there.

```foundation
fn DoNotWait(descriptor i32) Result<void, Error>
```

#### `DoWait`

Makes reads and writes of a descriptor wait again, undoing
`DoNotWait`.

```foundation
fn DoWait(descriptor i32) Result<void, Error>
```

#### `Duplicate`

Returns a second descriptor for the same open file, above the standard
three and closed in programs this one starts.

```foundation
fn Duplicate(descriptor i32) Result<i32, Error>
```

#### `DuplicateOnto`

Makes target refer to the same open file as source, closing what target
referred to before; the copy stays open across Execute.

```foundation
fn DuplicateOnto(source i32, target i32) Result<void, Error>
```

#### `EffectiveUser`

Returns the numeric id of the user whose rights this process has, which
differs from `User` in a set-user-ID program.

```foundation
fn EffectiveUser() u32
```

#### `Empty`

Empties the file behind a descriptor and goes back to its start.

```foundation
fn Empty(descriptor i32) Result<void, Error>
```

#### `EncodeUevent`

Returns the message `BroadcastUevent` sends, for a program that wants
to look at it.

```foundation
fn EncodeUevent(body String, subsystem String, kind String, tags String) Result<own Bytes, Error>
```

#### `End`

Ends a process at once and takes its memory back without waiting for it
to be collected.

```foundation
fn End(process i32) Result<void, Error>
```

#### `EndWithParent`

Asks the kernel to send `number` to this process when the thread that
started it ends, so it does not outlive the program that made it.

```foundation
fn EndWithParent(number i32) Result<void, Error>
```

#### `EnterNamespace`

Joins the namespace open at `descriptor`; `kind` is one namespace flag,
or 0 to accept any kind.

```foundation
fn EnterNamespace(descriptor i32, kind u64) Result<void, Error>
```

#### `Environment`

Returns the environment of this program as it is now, as
`Tool.Environment` takes it: `NAME=value` entries with a NUL byte after
each. Bytes that are not UTF-8 read as `?`.

```foundation
fn Environment() String
```

#### `ErrorNumber`

Returns the errno value of an error, for a protocol that carries it.
`Permission` stands for both EPERM and EACCES and returns EACCES.

```foundation
fn ErrorNumber(error Error) i32
```

#### `ErrorText`

Returns the text the C library and Go give an errno value, such as
`no such file or directory` for 2, or `errno` and the number for one
it does not know. Use it where a message has to read exactly like the
one a program written with those tools prints.

```foundation
fn ErrorText(code i32) String
```

#### `EvalSymlinks`

Returns a path with every symbolic link in it followed, as Go's
filepath.EvalSymlinks does: a relative path stays relative, every name
on the way must exist, and failures are worded as Go words them.

```foundation
fn EvalSymlinks(path String) Result<String, String>
```

#### `ExclusiveFlag`

Fails when the file is already there, with CreateFlag.

```foundation
fn ExclusiveFlag() i32
```

#### `Execute`

Replaces this process with a program.

`arguments` is the whole argument vector, program name first, with a NUL
byte after every entry. The call returns only when it failed.

```foundation
fn Execute(path String, arguments String) Error
```

#### `ExecuteWith`

Replaces this program like Execute, with `environment` as the whole
environment of the new one: `NAME=value` entries with a NUL byte after each.

```foundation
fn ExecuteWith(path String, arguments String, environment String) Error
```

#### `ExitNow`

Ends this process at once with `status`, without running anything else.

```foundation
fn ExitNow(status i32) void
```

#### `FailCall`

Makes the call fail with the error number, such as 1 for EPERM.

```foundation
fn FailCall(listener i32, id u64, code i32) Result<void, Error>
```

#### `FilesystemMagic`

Returns the magic number of the file system that holds path.

```foundation
fn FilesystemMagic(path String) Result<u64, Error>
```

#### `FindProgram`

Returns the file a program name stands for: the first one in PATH that
can be run, or the name itself when it holds a slash. Nothing when
there is none.

```foundation
fn FindProgram(name String) String
```

#### `ForbidNewPrivileges`

Forbids this process and its children from gaining privileges through
set-user-ID programs or file capabilities, as Landlock and seccomp require.

```foundation
fn ForbidNewPrivileges() Result<void, Error>
```

#### `Fork`

Splits this process in two. The parent gets the child's process id; the
child gets 0 and should only make system calls before it runs a program
or ends with ExitNow.

```foundation
fn Fork() Result<i32, Error>
```

#### `FreeSpace`

Returns the bytes an unprivileged process may still write under a path.

```foundation
fn FreeSpace(path String) Result<u64, Error>
```

#### `GroupId`

Returns the real group id of this process.

```foundation
fn GroupId() u32
```

#### `HardLink`

Gives the file at source a second name, path, on the same file system.

```foundation
fn HardLink(source String, path String) Result<void, Error>
```

#### `HoldTermination`

Keeps SIGTERM and SIGINT from ending the process until a task waits for
them.

Call it at the start of `main`, before the first `spawn`: threads created
later inherit the blocked signals, so only `WaitTermination` sees them.

```foundation
fn HoldTermination() bool
```

#### `HostName`

Returns the name the kernel knows this machine by, or nothing when it
cannot be read.

```foundation
fn HostName() String
```

#### `IdlePriority`

Makes this process the last to get the processor and the disk, for work
that must not slow anything else down.

```foundation
fn IdlePriority() void
```

#### `IgnoreBrokenPipes`

Makes a write to a pipe or socket nobody reads any more fail with
errno 32, EPIPE, instead of ending the process with SIGPIPE. It holds for
the whole process.

```foundation
fn IgnoreBrokenPipes() bool
```

#### `IgnoreSignal`

Discards signal `number` for the whole process instead of taking its
default action. SIGKILL and SIGSTOP cannot be ignored.

```foundation
fn IgnoreSignal(number i32) bool
```

#### `InputName`

Returns the name an input device reports, with bytes outside ASCII
turned into question marks.

```foundation
fn InputName(descriptor i32) Result<String, Error>
```

#### `InterfaceAddresses`

Lists the IPv4 and IPv6 addresses of the network interfaces that are
up, in the order the kernel gives them.

```foundation
fn InterfaceAddresses() Result<own Queue<InterfaceAddress>, Error>
```

#### `InterfaceHolding`

Names the interface that holds an address, written with or without a
port, or nothing when none does. An IPv4 address matches its IPv6
mapped form.

```foundation
fn InterfaceHolding(address String) String
```

#### `InterfaceReaching`

Names the first interface whose network holds an address, written
with or without a port, or nothing when none does.

```foundation
fn InterfaceReaching(address String) String
```

#### `InterfaceUp`

Turns the network interface called name on, as `ip link set <name> up`
does. An interface already on is left as it is.

```foundation
fn InterfaceUp(name String) Result<void, Error>
```

#### `InvokedAs`

Returns the name this program was started under, as its caller wrote
it. A program installed under several names tells by it which one was
meant.

```foundation
fn InvokedAs() String
```

#### `IsTerminal`

Reports whether `descriptor` is open on a terminal.

```foundation
fn IsTerminal(descriptor i32) bool
```

#### `JoinGenericGroup`

Opens a netlink socket that hears one multicast group of a generic
netlink family, such as the `event` group of `thermal`. The socket does
not block; read it with `ReceiveKernelMessage`.

```foundation
fn JoinGenericGroup(family String, group String) Result<i32, Error>
```

#### `JoinProcessGroup`

Moves a process into a process group; zero for both means the calling
process leads a new group of its own.

```foundation
fn JoinProcessGroup(process i32, group i32) Result<void, Error>
```

#### `KeepCapabilities`

Keeps every capability this process holds across the next program it
runs, by making them inheritable and ambient. A process that created a
user namespace and runs as an id other than 0 inside it needs this, or
the program it starts there loses its capabilities.

```foundation
fn KeepCapabilities() Result<void, Error>
```

#### `KeepCtrlAltDel`

Makes Ctrl+Alt+Del send a signal to the first process instead of
restarting the machine at once.

```foundation
fn KeepCtrlAltDel() Result<void, Error>
```

#### `KernelLog`

Returns the end of the kernel log, at most limit bytes, as ASCII.

```foundation
fn KernelLog(limit u64) String
```

#### `KernelName`

Returns the name of the running kernel, as `uname -s` prints it.

```foundation
fn KernelName() String
```

#### `KernelRelease`

Returns the release of the running kernel, as `uname -r` prints it.

```foundation
fn KernelRelease() String
```

#### `KernelVersion`

Returns the build of the running kernel, as `uname -v` prints it.

```foundation
fn KernelVersion() String
```

#### `LandlockExecute`

Landlock right: run a file.

```foundation
fn LandlockExecute() u64
```

#### `LandlockFileRights`

Every file right the given Landlock ABI version can enforce.

```foundation
fn LandlockFileRights(version i32) u64
```

#### `LandlockReadDirectory`

Landlock right: list a directory.

```foundation
fn LandlockReadDirectory() u64
```

#### `LandlockReadFile`

Landlock right: open a file for reading.

```foundation
fn LandlockReadFile() u64
```

#### `LandlockReadOnly`

Landlock rights to run, read and list, with no way to change anything.

```foundation
fn LandlockReadOnly() u64
```

#### `LandlockVersion`

The Landlock ABI version of the running kernel; NotSupported when it has none.

```foundation
fn LandlockVersion() Result<i32, Error>
```

#### `LandlockWriteFile`

Landlock right: open a file for writing.

```foundation
fn LandlockWriteFile() u64
```

#### `LinkStatus`

Reports on the path itself, without following a final symbolic link.

```foundation
fn LinkStatus(path String) Result<FileStatus, Error>
```

#### `Listen`

Starts taking connections on a stream socket somebody else bound, such
as the one Android's init hands a service, which init leaves for the
service to listen on. The descriptor keeps waiting the way it was made.

```foundation
fn Listen(descriptor i32) Result<void, Error>
```

#### `ListenInternet`

Listens for TCP connections on `host:port`, `[address]:port` or, for
every address of the machine, `:port`, and returns the descriptor.

```foundation
fn ListenInternet(where String) Result<i32, Error>
```

#### `ListenLocal`

Listens for connections on a Unix socket at a path, or on an abstract
name written with a leading `@`, and returns the descriptor.

The descriptor does not wait: `Accept` reports `NothingYet` when nobody is
connecting, so watch it with a `Poller`.

```foundation
fn ListenLocal(path String) Result<i32, Error>
```

#### `ListenLocalPackets`

Listens on a Unix socket that carries whole messages in order, at a
path or an abstract name, and returns the descriptor. It does not
wait, like the one of `ListenLocal`.

```foundation
fn ListenLocalPackets(path String) Result<i32, Error>
```

#### `ListenUevents`

Opens the socket the kernel announces devices on and returns its
descriptor. It does not wait: watch it with a `Poller` and take the
events with `NextUevent`.

```foundation
fn ListenUevents() Result<i32, Error>
```

#### `LoadModule`

Loads a kernel module from its file.

A module that is already loaded is reported as `Exists`.

```foundation
fn LoadModule(path String, parameters String) Result<void, Error>
```

#### `LocalAddress`

Returns the address and port a socket is bound to, as `a.b.c.d:port`
or `[address]:port`. An IPv4 address seen through an IPv6 socket is
written as IPv4.

```foundation
fn LocalAddress(descriptor i32) Result<String, Error>
```

#### `LocalDatagram`

Opens a Unix datagram socket bound to a path of its own and connected to
the path of a peer, as control sockets of daemons expect.

```foundation
fn LocalDatagram(path String, peer String) Result<own Socket, Error>
```

#### `LocalDatagramTo`

Opens a Unix datagram socket with no name of its own, connected to the
path of a peer that only listens.

```foundation
fn LocalDatagramTo(peer String) Result<own Socket, Error>
```

#### `LocalStamp`

Returns the time, in seconds since 1970 UTC, a local date and clock stand
for. A day past the end of its month, or a month past December, counts
on into the next.

```foundation
fn LocalStamp(year i64, month i64, day i64, hour i64, minute i64, second i64) Result<i64, Error>
```

#### `LocalTimeOf`

Breaks a time, in seconds since 1970 UTC, down in the time zone of the
system.

```foundation
fn LocalTimeOf(seconds i64) Result<LocalTime, Error>
```

#### `LockDescriptor`

Takes an exclusive flock(2) lock on an open file, waiting for it. It
ends when the descriptor is closed.

```foundation
fn LockDescriptor(descriptor i32) Result<void, Error>
```

#### `LockMemory`

Keeps every page of this process in memory, now and later.

```foundation
fn LockMemory() Result<void, Error>
```

#### `LockMemoryOnDemand`

Keeps in memory every page of this process from the moment it is first
touched, without bringing in the pages it never uses.

```foundation
fn LockMemoryOnDemand() Result<void, Error>
```

#### `Machine`

Returns the hardware name of the machine, as `uname -m` prints it.

```foundation
fn Machine() String
```

#### `MakeBlockDevice`

Creates a block device node.

```foundation
fn MakeBlockDevice(path String, permissions u32, major u32, minor u32) Result<void, Error>
```

#### `MakeCharacterDevice`

Creates a character device node.

```foundation
fn MakeCharacterDevice(path String, permissions u32, major u32, minor u32) Result<void, Error>
```

#### `MakeDirectory`

Creates one directory with the given permission bits, less the ones the
process mask takes away.

```foundation
fn MakeDirectory(path String, mode u32) Result<void, Error>
```

#### `Map`

Maps `size` bytes of a descriptor from `offset` into memory.

```foundation
fn Map(descriptor i32, offset u64, size u64, access MapAccess) Result<own Mapping, Error>
```

#### `MapFile`

Maps a whole file of at most `limit` bytes for reading. An empty file
is refused as invalid, since there is nothing to map.

```foundation
fn MapFile(path String, limit u64) Result<own FileImage, Error>
```

#### `MaxRange`

Largest range `ReadRange` returns in one call.

```foundation
fn MaxRange() u64
```

#### `MemoryFile`

Makes an anonymous file that lives in memory, of the given size, and
returns its descriptor. The name only shows in `/proc`.

```foundation
fn MemoryFile(name String, size u64) Result<i32, Error>
```

#### `Modified`

Event: something was written to a watched file.

```foundation
fn Modified() u32
```

#### `ModifiedTime`

Returns when the file a path leads to was last changed, in nanoseconds
since 1970 began.

```foundation
fn ModifiedTime(path String) Result<i64, Error>
```

#### `MonotonicMicroseconds`

Returns the microseconds since the machine started, as the clock that
never goes back counts them.

```foundation
fn MonotonicMicroseconds() u64
```

#### `Mount`

Mounts a file system; empty `kind` and `data` are passed as absent.

```foundation
fn Mount(source String, target String, kind String, flags u64, data String) Result<void, Error>
```

#### `MountFlags`

Returns the options of the mount that holds path as mount flags: read
only, no set-user-ID, no devices, no programs and the access time rules.
A bind remount must repeat them, or the kernel refuses it.

```foundation
fn MountFlags(path String) Result<u64, Error>
```

#### `MountMapped`

Mounts a tree again at a target, not set-user-ID and without devices,
with its owners mapped: what belongs to insideUser and insideGroup at
the source belongs to user and group at the target. A child process
holds the user namespace of the mapping for the time of the call.

```foundation
fn MountMapped(source String, target String, insideUser u32, insideGroup u32, user u32, group u32) Result<void, MountFailure>
```

#### `MoveMount`

Mount flag: move a mount to another place.

```foundation
fn MoveMount() u64
```

#### `MovedIn`

Event: a file was moved into a watched directory.

```foundation
fn MovedIn() u32
```

#### `NVMeHealthLog`

Reads the 512 byte health log of an NVMe controller such as /dev/nvme0.

```foundation
fn NVMeHealthLog(controller String) Result<own Bytes, Error>
```

#### `NVMeIdentify`

Reads the 4096 byte Identify Controller page of an NVMe controller such
as /dev/nvme0.

```foundation
fn NVMeIdentify(controller String) Result<own Bytes, Error>
```

#### `NewCgroupNamespace`

Namespace flag: a new cgroup namespace rooted at the current cgroup.

```foundation
fn NewCgroupNamespace() u64
```

#### `NewHostNameNamespace`

Namespace flag: a new host name namespace.

```foundation
fn NewHostNameNamespace() u64
```

#### `NewIpcNamespace`

Namespace flag: a new System V IPC namespace.

```foundation
fn NewIpcNamespace() u64
```

#### `NewLandlockRules`

Starts a ruleset that restricts the file rights in handled and allows them
only where Allow grants them.

```foundation
fn NewLandlockRules(handled u64) Result<LandlockRules, Error>
```

#### `NewMountNamespace`

Namespace flag: a new mount namespace.

```foundation
fn NewMountNamespace() u64
```

#### `NewNetworkNamespace`

Namespace flag: a new network namespace.

```foundation
fn NewNetworkNamespace() u64
```

#### `NewPoller`

Creates a poller that watches nothing yet.

```foundation
fn NewPoller() Result<own Poller, Error>
```

#### `NewProcessNamespace`

Namespace flag: a new process id namespace for the children started next.

```foundation
fn NewProcessNamespace() u64
```

#### `NewProgram`

Describes a program that starts in the caller's own surroundings, with
no standard streams.

```foundation
fn NewProgram(path String, arguments String) Program
```

#### `NewScratch`

Allocates zeroed memory of a size; zero is refused.

```foundation
fn NewScratch(size u64) Result<own Scratch, Error>
```

#### `NewSeccompFilter`

Starts an empty filter that allows every call.

```foundation
fn NewSeccompFilter() SeccompFilter
```

#### `NewTool`

Describes a tool that reads nothing, may print a megabyte and may run
for as long as it takes.

```foundation
fn NewTool(program String, arguments String) Tool
```

#### `NewUserNamespace`

Namespace flag: a new user namespace.

```foundation
fn NewUserNamespace() u64
```

#### `NewWatcher`

Opens a watcher of files and directories and returns its descriptor.
Reads of it never wait; give it to a `Poller` to learn when to read.

```foundation
fn NewWatcher() Result<i32, Error>
```

#### `NextKeyPress`

Reads the events of an input device opened without waiting until a
key goes down or none is left.

```foundation
fn NextKeyPress(descriptor i32) KeyPress
```

#### `NextSeccompNotice`

Waits for the next call handed to the listener. NotFound means the call
went away before it was read; the listener is still good.

```foundation
fn NextSeccompNotice(listener i32) Result<SeccompNotice, Error>
```

#### `NextSignal`

Takes one signal that arrived on a watch, without waiting.

```foundation
fn NextSignal(descriptor i32) Result<Arrived, Error>
```

#### `NextSwitch`

Reads the next switch change of a device opened with `OpenSwitches`.
Other events are skipped; an error means the device went away.

```foundation
fn NextSwitch(descriptor i32) Result<SwitchChange, Error>
```

#### `NextUevent`

Takes one event the kernel sent: `action@path`, then `NAME=value`
lines, a NUL byte after each. Messages that do not come from the
kernel are passed over. `NothingYet` tells the error of an empty
socket.

```foundation
fn NextUevent(descriptor i32) Result<String, Error>
```

#### `NoAccessTime`

Mount flag: no access times are written.

```foundation
fn NoAccessTime() u64
```

#### `NoDevices`

Mount flag: do not interpret device nodes.

```foundation
fn NoDevices() u64
```

#### `NoExecute`

Mount flag: do not allow programs to run.

```foundation
fn NoExecute() u64
```

#### `NoFollowFlag`

Fails on a final symbolic link instead of following it.

```foundation
fn NoFollowFlag() i32
```

#### `NoSetUser`

Mount flag: ignore set-user-ID bits.

```foundation
fn NoSetUser() u64
```

#### `NothingYet`

Reports whether an error means that nothing is there to read yet.

```foundation
fn NothingYet(error Error) bool
```

#### `Open`

Opens a file or device.

```foundation
fn Open(path String, access Access) Result<own File, Error>
```

#### `OpenDirectory`

Opens a directory and returns its descriptor, as `Program.Cgroup` takes.

```foundation
fn OpenDirectory(path String) Result<i32, Error>
```

#### `OpenFile`

Opens a file with open(2) flags, the ones above or-ed together, and a
mode for a file it creates, less the process mask. The descriptor is
closed in programs this one starts.

```foundation
fn OpenFile(path String, flags i32, mode u32) Result<i32, Error>
```

#### `OpenInput`

Opens an input device node; `writable` asks for the access remapping needs.

```foundation
fn OpenInput(path String, writable bool) Result<i32, Error>
```

#### `OpenLibrary`

Loads a shared library by path or by soname, resolving all its symbols at
once. A library that cannot be found or loaded is NotFound.

```foundation
fn OpenLibrary(path String) Result<Library, Error>
```

#### `OpenLibraryForOthers`

Loads a shared library as OpenLibrary does and also lets the libraries
loaded after it use its symbols, as a plugin that another library loads
by name expects.

```foundation
fn OpenLibraryForOthers(path String) Result<Library, Error>
```

#### `OpenProcess`

Opens a descriptor that refers to the process, for TakeDescriptor.

```foundation
fn OpenProcess(process i32) Result<i32, Error>
```

#### `OpenPseudoTerminal`

Opens a pseudo-terminal. Both descriptors close on exec; give `Device`
to a program as its standard streams and set `ControllingTerminal`.

```foundation
fn OpenPseudoTerminal() Result<TerminalPair, Error>
```

#### `OpenRoot`

Opens a directory as a Root.

```foundation
fn OpenRoot(path String) Result<Root, Error>
```

#### `OpenSwitches`

Opens an input device and tells which switches it has and how they
stand. A device that has none is an error.

```foundation
fn OpenSwitches(path String) Result<Switches, Error>
```

#### `OpenTerminal`

Opens a virtual terminal, `/dev/tty0` being the one on screen, without
making it the controlling terminal.

```foundation
fn OpenTerminal(number i32) Result<i32, Error>
```

#### `OpenTerminalPath`

Opens the terminal at `path` for reading and writing without making it the
controlling terminal. The descriptor stays open across exec, so it can be
handed to a program as its standard streams.

```foundation
fn OpenTerminalPath(path String) Result<i32, Error>
```

#### `OpenToAppend`

Opens a file to add to its end, creating it, and returns its descriptor.

```foundation
fn OpenToAppend(path String) Result<i32, Error>
```

#### `OpenToInspect`

Opens a file to read it without following a final symbolic link,
without waiting on a device or a pipe and without taking a terminal, so
that a path someone else chose can be looked at safely before reading.

```foundation
fn OpenToInspect(path String) Result<i32, Error>
```

#### `OpenToRead`

Opens a file to read and returns its descriptor.

```foundation
fn OpenToRead(path String) Result<i32, Error>
```

#### `OpenToReplace`

Opens a file to write it anew, emptied or created, and returns its
descriptor.

```foundation
fn OpenToReplace(path String) Result<i32, Error>
```

#### `OpenToUpdate`

Opens a file or device to read and write and returns its descriptor.

```foundation
fn OpenToUpdate(path String) Result<i32, Error>
```

#### `OpenToWrite`

Opens a file or device that is already there to write to it, and returns
its descriptor.

```foundation
fn OpenToWrite(path String) Result<i32, Error>
```

#### `Owner`

Returns the owner and the group of the file a path leads to.

```foundation
fn Owner(path String) Result<Ownership, Error>
```

#### `PacketSocket`

Opens a socket that sends and receives IPv4 packets, without their link
header, on one network interface.

```foundation
fn PacketSocket(interfaceIndex i32) Result<own Socket, Error>
```

#### `ParentProcess`

Returns the id of the process that started this one.

```foundation
fn ParentProcess() u32
```

#### `Pause`

Stops this thread for the given number of milliseconds.

It does not suspend a task: use it only where nothing else has to run.

```foundation
fn Pause(milliseconds u64) void
```

#### `PeerUser`

Returns the user at the other end of a connected Unix socket, given the
runtime handle of the connection (`net.ConnectionRuntimeHandle`).

```foundation
fn PeerUser(handle u64) Result<u32, Error>
```

#### `PermanentAddress`

Returns the address a network card was made with, as six hex pairs
joined by colons; the empty text when the card has none.

```foundation
fn PermanentAddress(name String) Result<String, Error>
```

#### `Pipe`

Creates a pipe. Neither end is handed to a started program unless it is
named in the `Program`.

```foundation
fn Pipe() Result<PipeEnds, Error>
```

#### `PivotRoot`

Makes `newRoot` the root of this mount namespace and leaves the old root
mounted at `oldRoot`, which must be a directory below `newRoot`.

```foundation
fn PivotRoot(newRoot String, oldRoot String) Result<void, Error>
```

#### `PowerOff`

Powers the machine off without returning when it succeeds.

```foundation
fn PowerOff() Result<void, Error>
```

#### `Private`

Mount flag: changes stay inside this mount namespace.

```foundation
fn Private() u64
```

#### `Process`

Returns the id of this process.

```foundation
fn Process() u32
```

#### `ProcessGroup`

Returns the process group a process belongs to.

```foundation
fn ProcessGroup(process i32) Result<i32, Error>
```

#### `Processors`

Counts the processors this program may run on, as Go's `runtime.NumCPU`
does: at least one.

```foundation
fn Processors() u64
```

#### `RandomBytes`

Fills `count` bytes from the kernel's random source and returns them.

```foundation
fn RandomBytes(count u64) Result<own Bytes, Error>
```

#### `ReadAt`

Reads from a place in a file, at most limit bytes, without moving where
the next plain read starts. No bytes and no error mean the file ends
there.

```foundation
fn ReadAt(descriptor i32, offset u64, limit u64) Result<own Bytes, Error>
```

#### `ReadAxis`

Reads the range of an absolute axis of an input device opened with `OpenInput`.

```foundation
fn ReadAxis(descriptor i32, axis u32) Result<AxisRange, Error>
```

#### `ReadLink`

Returns where a symbolic link points, as written in the link.

```foundation
fn ReadLink(path String) Result<String, Error>
```

#### `ReadOnly`

Mount flag: do not allow writes.

```foundation
fn ReadOnly() u64
```

#### `ReadOnlyFlag`

Opens to read only.

```foundation
fn ReadOnlyFlag() i32
```

#### `ReadProcessMemory`

Reads `length` bytes at `address` in another process's memory.

```foundation
fn ReadProcessMemory(process i32, address u64, length u64) Result<own Bytes, Error>
```

#### `ReadProcessText`

Reads a NUL-terminated string at `address` in another process's memory,
at most `limit` bytes long. Fails when no NUL comes within the limit.

```foundation
fn ReadProcessText(process i32, address u64, limit u64) Result<String, Error>
```

#### `ReadRange`

Reads up to length bytes of a file or device starting at offset.

Fewer bytes come back when the file ends first.

```foundation
fn ReadRange(path String, offset u64, length u64) Result<own Bytes, Error>
```

#### `ReadSome`

Reads what a descriptor has, at most limit bytes. No bytes and no error
mean the stream ended; `NothingYet` tells the error of an empty one.

```foundation
fn ReadSome(descriptor i32, limit u64) Result<own Bytes, Error>
```

#### `ReadWithDescriptor`

Reads up to limit bytes from a Unix socket and takes the descriptor
that came with them into `passed`, which is -1 when none came. The
caller closes it.

```foundation
fn ReadWithDescriptor(descriptor i32, limit u64, &passed i32) Result<own Bytes, Error>
```

#### `ReadWithDescriptors`

Reads at most limit bytes from a Unix socket with every descriptor
that came along, at most 28 of them, as a stream of messages that each
carry descriptors needs.

```foundation
fn ReadWithDescriptors(descriptor i32, limit u64) Result<own Carried, Error>
```

#### `ReadWriteFlag`

Opens to read and write.

```foundation
fn ReadWriteFlag() i32
```

#### `Reap`

Collects one child that has ended, without waiting. The result has no
process when none has ended or none is left.

```foundation
fn Reap() Result<Ended, Error>
```

#### `ReceiveDatagram`

Receives one datagram of at most limit bytes. Descriptors sent along
with it are closed.

```foundation
fn ReceiveDatagram(descriptor i32, limit u64) Result<Datagram, Error>
```

#### `ReceiveFrom`

Receives one datagram of at most limit bytes and its sender.

```foundation
fn ReceiveFrom(descriptor i32, limit u64) Result<Received, Error>
```

#### `ReceiveKernelMessage`

Takes the next message waiting on a netlink socket that does not block,
at most `limit` bytes of it.

```foundation
fn ReceiveKernelMessage(descriptor i32, limit u64) Result<own KernelMessage, Error>
```

#### `ReceiveLocalFrom`

Receives one datagram of at most limit bytes on a Unix datagram socket,
with where it came from, to answer it with `SendLocalTo`.

```foundation
fn ReceiveLocalFrom(descriptor i32, limit u64) Result<LocalReceived, Error>
```

#### `Recursive`

Mount flag: apply the change to every mount below the target too.

```foundation
fn Recursive() u64
```

#### `ReleaseTerminal`

Lets a switch announced by `ControlTerminalSwitches` go on: away from
the terminal when `release` is set, onto it otherwise.

```foundation
fn ReleaseTerminal(descriptor i32, release bool) Result<void, Error>
```

#### `ReloadZone`

Reads the time zone of the system again, after it was changed while
this program runs.

```foundation
fn ReloadZone() void
```

#### `RemoteAddress`

Returns the address and port of the other end of a connected socket,
written as `LocalAddress` writes.

```foundation
fn RemoteAddress(descriptor i32) Result<String, Error>
```

#### `Remount`

Mount flag: change the options of an existing mount.

```foundation
fn Remount() u64
```

#### `RemoveEmptyDirectory`

Removes a directory that holds nothing. One that holds something, or
that a file system is mounted on, is left as it is and reported.

```foundation
fn RemoveEmptyDirectory(path String) Result<void, Error>
```

#### `RemoveEncryptionKey`

Removes the fscrypt key with a 16-byte identifier from the file system
holding a directory. The error is the errno value.

```foundation
fn RemoveEncryptionKey(directory String, identifier Bytes) Result<void, i32>
```

#### `RemovePath`

Removes a file or an empty directory, as Go's os.Remove does.

```foundation
fn RemovePath(path String) Result<void, Error>
```

#### `Rename`

Gives a file or directory a new path, replacing a file already there.

```foundation
fn Rename(from String, to String) Result<void, Error>
```

#### `RenameInterface`

Gives a network interface another name.

```foundation
fn RenameInterface(from String, to String) Result<void, Error>
```

#### `RequestTermination`

Asks this process to end, waking a pending `WaitTermination`.

```foundation
fn RequestTermination() bool
```

#### `ResetTerminal`

Puts a terminal back into the line mode a shell expects, as `stty sane`
does: canonical input with echo, signal keys and the usual control
characters, CR read as NL and NL written as CR NL. Input not yet read is
dropped.

```foundation
fn ResetTerminal(descriptor i32) Result<void, Error>
```

#### `Resize`

Sets the size of a file to the given number of bytes.

```foundation
fn Resize(descriptor i32, size u64) Result<void, Error>
```

#### `ResolvePath`

Returns the absolute path a path leads to once every symbolic link on the
way is followed. The file must exist.

```foundation
fn ResolvePath(path String) Result<String, Error>
```

#### `Restart`

Restarts the machine without returning when it succeeds.

```foundation
fn Restart() Result<void, Error>
```

#### `ReturnFromCall`

Makes the call return a value without running it.

```foundation
fn ReturnFromCall(listener i32, id u64, value i64) Result<void, Error>
```

#### `RevokeInput`

Cuts a descriptor off its input device for good, so that whoever holds
it reads nothing more.

```foundation
fn RevokeInput(descriptor i32, kind InputKind) Result<void, Error>
```

#### `RouteSocket`

Opens a route netlink socket, to configure addresses and routes.

```foundation
fn RouteSocket() Result<own Socket, Error>
```

#### `RunAttached`

Runs a program on this process's own terminal and waits for it to end.

`arguments` is the whole argument vector, program name first, with a NUL
byte after every entry. The result is the exit status, or 128 plus the
signal that ended the program.

```foundation
fn RunAttached(path String, arguments String) Result<i32, Error>
```

#### `RunFed`

Runs a program, writes input to its standard input and collects what it
prints, at most limit bytes.

`arguments` is the whole argument vector, program name first, with a NUL
byte after every entry. The input is at most 4096 bytes.

```foundation
fn RunFed(path String, arguments String, input Bytes, limit u64) Result<Finished, Error>
```

#### `RunTool`

Runs a tool, writes its input, keeps what it prints and waits for it
to end. A tool that cannot be started is an error, not an exit status.

It stops this thread until the tool ends or runs out of time.

```foundation
fn RunTool(tool Tool) Result<ToolEnd, Error>
```

#### `SameContent`

Reports whether two files hold the same bytes.

```foundation
fn SameContent(first String, second String) Result<bool, Error>
```

#### `SameFile`

Reports whether two paths name the same file: one file system and one
file number.

```foundation
fn SameFile(left String, right String) bool
```

#### `SeccompListener`

Seccomp flag: return a listener descriptor that receives the calls the
filter hands over. Not allowed together with SeccompSynchronize.

```foundation
fn SeccompListener() u64
```

#### `SeccompSynchronize`

Seccomp flag: apply the filter to every thread of the process.

```foundation
fn SeccompSynchronize() u64
```

#### `SeekToEnd`

Moves to the end of what a descriptor holds, so the next read returns
only what arrives from now on.

```foundation
fn SeekToEnd(descriptor i32) Result<void, Error>
```

#### `SelfDeleted`

Event: the watched file or directory itself was deleted.

```foundation
fn SelfDeleted() u32
```

#### `SendLocalTo`

Sends one datagram from a Unix datagram socket to a path, or to an
abstract name written with a leading `@`, as a socket bound with
`BindLocal` answers whoever wrote to it.

```foundation
fn SendLocalTo(descriptor i32, path String, data Bytes) Result<void, Error>
```

#### `SendTo`

Sends one datagram to a numeric `address:port` or `[address]:port`.

```foundation
fn SendTo(descriptor i32, where String, data Bytes) Result<void, Error>
```

#### `SetClock`

Sets the clock of the system to a time since 1970 UTC.

```foundation
fn SetClock(seconds i64, nanoseconds i64) Result<void, Error>
```

#### `SetEncryptionPolicy`

Sets a version 2 fscrypt policy on an empty directory: AES-256-XTS for
contents, AES-256-CTS for names, names padded to 16 bytes, with the key
with a 16-byte identifier. The error is the errno value.

```foundation
fn SetEncryptionPolicy(directory String, identifier Bytes) Result<void, i32>
```

#### `SetEnvironment`

Gives a variable of the environment a value, for this program and the
ones it starts.

```foundation
fn SetEnvironment(name String, value String) Result<void, Error>
```

#### `SetGraphicsMaster`

Makes a graphics card descriptor the master of its card, or stops it
being so.

```foundation
fn SetGraphicsMaster(descriptor i32, master bool) Result<void, Error>
```

#### `SetHostName`

Gives the machine a name in the kernel. It lasts until the next boot.

```foundation
fn SetHostName(name String) Result<void, Error>
```

#### `SetIOPriority`

Gives one thread an I/O scheduling class (1 realtime, 2 best effort,
3 idle) and a level within it.

```foundation
fn SetIOPriority(thread i32, class u32, level u32) Result<void, Error>
```

#### `SetKeyCode`

Makes a scan code of an input device produce another key code.

```foundation
fn SetKeyCode(descriptor i32, scancode u32, code u32) Result<void, Error>
```

#### `SetKeyboardMode`

Chooses how the keyboard of a terminal reports keys.

```foundation
fn SetKeyboardMode(descriptor i32, mode KeyboardMode) Result<void, Error>
```

#### `SetNice`

Gives a thread the ordinary policy and a nice level; the threads it
starts do not inherit the policy.

```foundation
fn SetNice(thread i32, nice i32) Result<void, Error>
```

#### `SetRealtime`

Gives a thread the round-robin realtime policy at a priority; the
threads it starts do not inherit it.

```foundation
fn SetRealtime(thread i32, priority i32) Result<void, Error>
```

#### `SetTerminalGraphics`

Stops a terminal drawing text, or lets it draw again.

```foundation
fn SetTerminalGraphics(descriptor i32, graphics bool) Result<void, Error>
```

#### `SetTerminalSize`

Tells a terminal its size in cells and in pixels; the foreground
programs get `SIGWINCH`.

```foundation
fn SetTerminalSize(descriptor i32, columns u16, rows u16, width u16, height u16) Result<void, Error>
```

#### `Signal`

Sends a signal to a process, or to a process group when the id is
negative. Signal zero only checks that the target is there.

```foundation
fn Signal(process i32, number i32) Result<void, Error>
```

#### `SignalNumber`

Returns the number of the signal named `name`, as the kernel headers
write it with or without its `SIG` prefix, such as `SIGTERM` or `TERM`,
or None for a name Linux does not give a standard signal.

```foundation
fn SignalNumber(name String) Option<i32>
```

#### `SignalText`

Returns the name the C library and Go give a signal, such as `killed`
for 9, or `signal` and the number for one they do not name.

```foundation
fn SignalText(number i32) String
```

#### `SocketPair`

Creates a connected pair of Unix stream sockets, as a test stands in
for a server with.

```foundation
fn SocketPair() Result<SocketEnds, Error>
```

#### `SpaceOf`

Returns the room of the file system that holds a path.

```foundation
fn SpaceOf(path String) Result<Space, Error>
```

#### `StandardStreams`

Points standard input, output and error at a device such as the console.

```foundation
fn StandardStreams(path String) Result<void, Error>
```

#### `Start`

Starts a program and returns its process id. A program that cannot be
run, a directory that cannot be entered or an identity that cannot be
taken is reported here, not as an exit status.

```foundation
fn Start(program Program) Result<i32, Error>
```

#### `StartToolLines`

Starts a tool so that its output can be taken line by line with
`ToolLines.Next`. The tool reads nothing; `Input`, `Timeout` and
`Split` are not used, and `Limit` bounds the standard error kept.

```foundation
fn StartToolLines(tool Tool) Result<own ToolLines, Error>
```

#### `Status`

Reports on the file a path leads to, following symbolic links.

```foundation
fn Status(path String) Result<FileStatus, Error>
```

#### `Subdirectories`

Returns the names of the directories inside a directory, a NUL byte
after each, in the order the kernel lists them. It asks the kernel for
the kind of each entry along with its name, so a large directory costs
one pass. Symbolic links are not followed, and a name that is not UTF-8
is left out.

```foundation
fn Subdirectories(path String) Result<String, Error>
```

#### `SymbolicLink`

Creates a symbolic link at path that points to target.

```foundation
fn SymbolicLink(target String, path String) Result<void, Error>
```

#### `Sync`

Writes every cached change to its device.

```foundation
fn Sync() void
```

#### `SyncData`

Waits until the content written through a descriptor has reached the
disk.

```foundation
fn SyncData(descriptor i32) Result<void, Error>
```

#### `SyncDescriptor`

Waits until what was written to an open file, and what describes the
file, is on the device.

```foundation
fn SyncDescriptor(descriptor i32) Result<void, Error>
```

#### `SyncFilesystem`

Writes every cached change of the file system an open file is on to its
device, and waits until that is done.

```foundation
fn SyncFilesystem(descriptor i32) Result<void, Error>
```

#### `SyncPath`

Waits until the file or directory at path has reached the disk.

```foundation
fn SyncPath(path String) Result<void, Error>
```

#### `SyscallNumber`

The number of a system call on this machine, by its kernel name; None when
this architecture has no such call.

```foundation
fn SyscallNumber(name String) Option<u32>
```

#### `TakeDescriptor`

Gets a copy of another process's descriptor through its process descriptor.

```foundation
fn TakeDescriptor(processDescriptor i32, descriptor i32) Result<i32, Error>
```

#### `TerminalForeground`

Returns the process group in the foreground of a terminal.

```foundation
fn TerminalForeground(descriptor i32) Result<i32, Error>
```

#### `TerminalSize`

Reads the terminal size last set by the terminal emulator.

```foundation
fn TerminalSize(descriptor i32) Result<TerminalDimensions, Error>
```

#### `TimedOut`

Reports whether an error means that nothing arrived in time.

```foundation
fn TimedOut(error Error) bool
```

#### `Trim`

Tells the file system mounted at path to discard the free blocks in a
byte range, skipping free runs shorter than minimum.

```foundation
fn Trim(path String, start u64, length u64, minimum u64) Result<void, Error>
```

#### `TruncateFlag`

Empties the file.

```foundation
fn TruncateFlag() i32
```

#### `TryLockDescriptor`

Tries to take an exclusive flock(2) lock on an open file without waiting.
It reports false when another descriptor holds the lock.

```foundation
fn TryLockDescriptor(descriptor i32) Result<bool, Error>
```

#### `UTCStamp`

Returns the time, in seconds since 1970 UTC, a date and clock in UTC
stand for.

```foundation
fn UTCStamp(year i64, month i64, day i64, hour i64, minute i64, second i64) Result<i64, Error>
```

#### `UTCTimeOf`

Breaks a time, in seconds since 1970 UTC, down in UTC. `Offset` is 0.

```foundation
fn UTCTimeOf(seconds i64) Result<LocalTime, Error>
```

#### `UeventSender`

Opens a socket to announce devices to libudev clients with.

```foundation
fn UeventSender() Result<i32, Error>
```

#### `Unmount`

Unmounts the file system at target.

```foundation
fn Unmount(target String, flags i32) Result<void, Error>
```

#### `Unshare`

Moves this process into new namespaces, the flags added together. A new
process id namespace takes effect for the children started afterwards.

```foundation
fn Unshare(flags u64) Result<void, Error>
```

#### `User`

Returns the numeric id of the user running this process.

```foundation
fn User() u32
```

#### `UserId`

Returns the real user id of this process.

```foundation
fn UserId() u32
```

#### `WaitFor`

Waits for one child to end and collects it.

It stops this thread until then: use it only where nothing else has to
run.

```foundation
fn WaitFor(process i32) Result<Ended, Error>
```

#### `WaitTermination`

Waits until the process is asked to end and returns the signal number.

A negative value reports that waiting failed.

```foundation
task WaitTermination() i32
```

#### `WantSenders`

Asks a Unix datagram socket to name the sender of every datagram.

```foundation
fn WantSenders(descriptor i32) Result<void, Error>
```

#### `WatchDevices`

Watches the events of the devices of some subsystems. Each line of
`matches` names a subsystem and, after a space, may name a device
type: `power_supply`, or `usb usb_device`. No line watches them all.

```foundation
fn WatchDevices(matches String) Result<DeviceWatch, Error>
```

#### `WatchPath`

Starts watching a path for the given events, added together, and
returns the number that names the watch in each `Change`.

```foundation
fn WatchPath(watcher i32, path String, events u32) Result<i32, Error>
```

#### `WatchSignals`

Holds back the listed signals, numbers between spaces, for the whole
process, and returns a descriptor that is ready to read when one arrives.

Call it at the start of `main`, before the first `spawn`: threads created
later inherit the blocked signals, so only `NextSignal` sees them.

```foundation
fn WatchSignals(numbers String) Result<i32, Error>
```

#### `Writable`

Reports whether this program may write a file.

```foundation
fn Writable(path String) bool
```

#### `WriteAll`

Writes all of some bytes to a descriptor, taking as many writes as it
needs. A descriptor that takes nothing fails with `.Invalid`.

```foundation
fn WriteAll(descriptor i32, data Bytes) Result<void, Error>
```

#### `WriteAxis`

Changes the range of an absolute axis of an input device.

```foundation
fn WriteAxis(descriptor i32, axis u32, range AxisRange) Result<void, Error>
```

#### `WriteIdMap`

Maps ids of a user namespace. `process` names the namespace by a process
inside it, `map` is "uid_map" or "gid_map", and `lines` holds one
`inside outside count` triple per line. Group maps written by an
unprivileged process need `DenySetGroups` first.

```foundation
fn WriteIdMap(process u32, map String, lines String) Result<void, Error>
```

#### `WriteOnlyFlag`

Opens to write only.

```foundation
fn WriteOnlyFlag() i32
```

#### `WriteRange`

Writes the bytes at an offset of a file, creating the file when it does
not exist and leaving the rest of it alone.

```foundation
fn WriteRange(path String, offset u64, data Bytes) Result<void, Error>
```

#### `WriteSome`

Writes bytes to a descriptor and returns how many it took.

```foundation
fn WriteSome(descriptor i32, data Bytes) Result<u64, Error>
```

#### `WriteWhole`

Creates or truncates a file and writes the bytes with a single write, as
file systems such as efivarfs require.

```foundation
fn WriteWhole(path String, data Bytes) Result<void, Error>
```

#### `WriteWithDescriptor`

Writes bytes to a Unix socket and hands a descriptor over with them:
the other side receives a descriptor of its own for the same open
file. Returns how many bytes the socket took; the descriptor went
with the first of them. The caller still owns `passed`.

```foundation
fn WriteWithDescriptor(descriptor i32, data Bytes, passed i32) Result<u64, Error>
```

#### `WriteWithDescriptors`

Writes bytes to a Unix socket and hands every descriptor in `passed`
over with them, in that order, at most 28: the other side receives
descriptors of its own for the same open files. Returns how many bytes
the socket took; the descriptors went with the first of them. The
caller still owns and closes the descriptors it passed.

```foundation
fn WriteWithDescriptors(descriptor i32, data Bytes, $passed own Queue<i32>) Result<u64, Error>
```

#### `ZoneName`

Returns the abbreviation of the time zone of the system in force at a
time, such as `CET` or `CEST`, or nothing when it cannot be told.

```foundation
fn ZoneName(seconds i64) String
```
