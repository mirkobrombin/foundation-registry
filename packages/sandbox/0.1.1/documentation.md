# Foundation API Reference

## Package `sandbox`

### Types

#### `Sandbox`

A program to run with a file system of its own, built step by step in
the order the steps were added, the way bubblewrap builds one.

The program always gets a new user and mount namespace; Run leaves the
namespaces of the calling program as they were. The user and group ids
map to themselves, so files keep their owners. The program runs with no
capabilities and cannot gain privileges through set-user-ID files.

```foundation
struct Sandbox
```

##### Methods

###### `Bind`

Shows a host file or directory, writable as on the host.

```foundation
fn Bind(&self, source String, target String) void
```

###### `ChangeDirectory`

Starts the program in this directory instead of /.

```foundation
fn ChangeDirectory(&self, path String) void
```

###### `ClearEnvironment`

Starts the program with only the variables SetVariable gives it.

```foundation
fn ClearEnvironment(&self) void
```

###### `Dev`

Mounts a minimal device tree: null, zero, full, random, urandom and
tty from the host, a private pts instance with its ptmx, shm, and the
fd, stdin, stdout, stderr and core links.

```foundation
fn Dev(&self, path String) void
```

###### `Directory`

Creates a directory, and the ones above it.

```foundation
fn Directory(&self, path String) void
```

###### `EndWithParent`

Kills the sandbox when the program that called Run ends.

```foundation
fn EndWithParent(&self) void
```

###### `KeepDescriptor`

Passes an open descriptor to the program under the same number, even
one that is closed when a program starts.

```foundation
fn KeepDescriptor(&self, descriptor i32) void
```

###### `Proc`

Mounts the process file system of the program's process ids.

```foundation
fn Proc(&self, path String) void
```

###### `ReadOnlyBind`

Shows a host file or directory, and every mount below it, read-only.

```foundation
fn ReadOnlyBind(&self, source String, target String) void
```

###### `ReadOnlyBindIfPresent`

Like ReadOnlyBind, skipped when the host has nothing at source.

```foundation
fn ReadOnlyBindIfPresent(&self, source String, target String) void
```

###### `Run`

Runs `program` with `arguments`, the name it sees first, inside the
sandbox, and waits for it. Returns its exit status, 128 plus the
signal that ended it, or 1 when the sandbox could not be built, after
printing why on standard error.

```foundation
fn Run(self, program String, arguments List) Result<i32, String>
```

###### `SetVariable`

Gives a variable of the program's environment a value.

```foundation
fn SetVariable(&self, name String, value String) void
```

###### `Symlink`

Creates a symbolic link at path pointing to target.

```foundation
fn Symlink(&self, target String, path String) void
```

###### `Tmpfs`

Mounts an empty file system in memory.

```foundation
fn Tmpfs(&self, path String) void
```

###### `UnsetVariable`

Leaves a variable out of the program's environment.

```foundation
fn UnsetVariable(&self, name String) void
```

###### `UnshareIpc`

Gives the program its own System V IPC objects and POSIX message
queues.

```foundation
fn UnshareIpc(&self) void
```

###### `UnshareNet`

Gives the program a network of its own, with only a loopback
interface, which is up.

```foundation
fn UnshareNet(&self) void
```

###### `UnsharePid`

Gives the program process ids of its own: it sees only the processes
it starts, under an init that collects them.

```foundation
fn UnsharePid(&self) void
```

### Functions

#### `New`

An empty sandbox: run as it is, it shows the program nothing but an empty
root directory.

```foundation
fn New() Sandbox
```
