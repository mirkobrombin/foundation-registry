# Foundation API Reference

## Package `linux`

### Types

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

#### `Socket`

A datagram socket of a kind the standard library does not open: a Unix
one, a packet one bound to an interface, or a route netlink one. It is
closed when its owner goes away.

```foundation
struct Socket
```

##### Methods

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

### Functions

#### `BindMount`

Mount flag: make a directory tree visible at a second place.

```foundation
fn BindMount() u64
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

#### `ClearImmutable`

Clears the immutable attribute of a file, which efivarfs sets on every
variable. A file that does not exist is reported as `NotFound`.

```foundation
fn ClearImmutable(path String) Result<void, Error>
```

#### `Describe`

Describes an error in a few words for a log line.

```foundation
fn Describe(error Error) String
```

#### `Detach`

Unmount flag: detach now and clean up when the mount is no longer busy.

```foundation
fn Detach() i32
```

#### `Execute`

Replaces this process with a program.

`arguments` is the whole argument vector, program name first, with a NUL
byte after every entry. The call returns only when it failed.

```foundation
fn Execute(path String, arguments String) Error
```

#### `FilesystemMagic`

Returns the magic number of the file system that holds path.

```foundation
fn FilesystemMagic(path String) Result<u64, Error>
```

#### `FreeSpace`

Returns the bytes an unprivileged process may still write under a path.

```foundation
fn FreeSpace(path String) Result<u64, Error>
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

#### `KernelLog`

Returns the end of the kernel log, at most limit bytes, as ASCII.

```foundation
fn KernelLog(limit u64) String
```

#### `KernelRelease`

Returns the release of the running kernel, as `uname -r` prints it.

```foundation
fn KernelRelease() String
```

#### `LinkStatus`

Reports on the path itself, without following a final symbolic link.

```foundation
fn LinkStatus(path String) Result<FileStatus, Error>
```

#### `LoadModule`

Loads a kernel module from its file.

A module that is already loaded is reported as `Exists`.

```foundation
fn LoadModule(path String, parameters String) Result<void, Error>
```

#### `LocalDatagram`

Opens a Unix datagram socket bound to a path of its own and connected to
the path of a peer, as control sockets of daemons expect.

```foundation
fn LocalDatagram(path String, peer String) Result<own Socket, Error>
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

#### `MaxRange`

Largest range `ReadRange` returns in one call.

```foundation
fn MaxRange() u64
```

#### `Mount`

Mounts a file system; empty `kind` and `data` are passed as absent.

```foundation
fn Mount(source String, target String, kind String, flags u64, data String) Result<void, Error>
```

#### `MoveMount`

Mount flag: move a mount to another place.

```foundation
fn MoveMount() u64
```

#### `NVMeHealthLog`

Reads the 512 byte health log of an NVMe controller such as /dev/nvme0.

```foundation
fn NVMeHealthLog(controller String) Result<own Bytes, Error>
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

#### `NoSetUser`

Mount flag: ignore set-user-ID bits.

```foundation
fn NoSetUser() u64
```

#### `Open`

Opens a file or device.

```foundation
fn Open(path String, access Access) Result<own File, Error>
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

#### `PowerOff`

Powers the machine off without returning when it succeeds.

```foundation
fn PowerOff() Result<void, Error>
```

#### `Process`

Returns the id of this process.

```foundation
fn Process() u32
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

#### `ReadRange`

Reads up to length bytes of a file or device starting at offset.

Fewer bytes come back when the file ends first.

```foundation
fn ReadRange(path String, offset u64, length u64) Result<own Bytes, Error>
```

#### `Remount`

Mount flag: change the options of an existing mount.

```foundation
fn Remount() u64
```

#### `RequestTermination`

Asks this process to end, waking a pending `WaitTermination`.

```foundation
fn RequestTermination() bool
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

#### `SameFile`

Reports whether two paths name the same file: one file system and one
file number.

```foundation
fn SameFile(left String, right String) bool
```

#### `StandardStreams`

Points standard input, output and error at a device such as the console.

```foundation
fn StandardStreams(path String) Result<void, Error>
```

#### `Status`

Reports on the file a path leads to, following symbolic links.

```foundation
fn Status(path String) Result<FileStatus, Error>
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

#### `SyncPath`

Waits until the file or directory at path has reached the disk.

```foundation
fn SyncPath(path String) Result<void, Error>
```

#### `TimedOut`

Reports whether an error means that nothing arrived in time.

```foundation
fn TimedOut(error Error) bool
```

#### `Unmount`

Unmounts the file system at target.

```foundation
fn Unmount(target String, flags i32) Result<void, Error>
```

#### `User`

Returns the numeric id of the user running this process.

```foundation
fn User() u32
```

#### `WaitTermination`

Waits until the process is asked to end and returns the signal number.

A negative value reports that waiting failed.

```foundation
task WaitTermination() i32
```

#### `WriteRange`

Writes the bytes at an offset of a file, creating the file when it does
not exist and leaving the rest of it alone.

```foundation
fn WriteRange(path String, offset u64, data Bytes) Result<void, Error>
```

#### `WriteWhole`

Creates or truncates a file and writes the bytes with a single write, as
file systems such as efivarfs require.

```foundation
fn WriteWhole(path String, data Bytes) Result<void, Error>
```
