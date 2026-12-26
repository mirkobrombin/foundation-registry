# Foundation API Reference

## Package `ssh`

### Types

#### `Client`

A connection to a server, on which any number of programs can run at the
same time.

```foundation
struct Client
```

Fields:

- `Handle Handle`

  Starts programs.
- `Banner String`

  Holds what the server tells everyone who logs in, or nothing.
- `HostKey PublicKey`

  Holds the key of the server.

##### Methods

###### `Close`

Ends the connection. It waits until all clones of the handle are gone
and all sessions are over.

```foundation
fn Close($self) Task<void>
```

#### `Config`

Tells which server to use and how to log in.

```foundation
struct Config
```

Fields:

- `Host String`

  Holds the name or the address of the server.
- `Port u64`

  Holds the port, which is mostly 22.
- `User String`

  Holds the name of the user there.
- `Ways Vec<Way>`

  Holds the ways to log in. They are tried in order.
- `Hosts Hosts`

  Holds the servers that are known, mostly from `~/.ssh/known_hosts`.
  Others are refused.
- `Patience Duration`

  Holds how long the server may take for each step, and how long it may be
  silent afterwards until it is asked for a sign of life.

#### `Handle`

Starts programs on a server, any number at the same time. Give each task a
clone of it.

```foundation
struct Handle
```

##### Methods

###### `Clone`

Returns another handle to the same connection.

```foundation
fn Clone(self) Handle
```

###### `Connect`

Connects to another place from the server on, as the option `-L` of ssh
does. What comes from there is in the parts `Out`.

```foundation
fn Connect(self, host String, port u64) Task<Result<Session, Error>>
```

###### `Run`

Runs a program until it ends and returns its output. It reads the `Data`
of the program and nothing else.

```foundation
fn Run(self, $program Program) Task<Result<Output, Error>>
```

###### `Start`

Starts a program to speak with it while it runs.

```foundation
fn Start(self, $program Program) Task<Result<Session, Error>>
```

#### `Input`

Sends to a program.

```foundation
struct Input
```

##### Methods

###### `Clone`

Returns another way to send to the same program.

```foundation
fn Clone(self) Input
```

###### `Resize`

Tells the program that its terminal has another size.

```foundation
fn Resize(self, columns u64, rows u64) Task<Result<void, Error>>
```

###### `Signal`

Sends a signal to the program, such as `TERM` or `INT`.

```foundation
fn Signal(self, name String) Task<Result<void, Error>>
```

###### `Write`

Sends input. Wait for it, so that not too much piles up when the program
is slow.

```foundation
fn Write(self, $data Octets) Task<Result<void, Error>>
```

#### `Life`

Keeps a session open.

```foundation
struct Life
```

#### `Output`

All that came from a program.

```foundation
struct Output
```

Fields:

- `Exit Exit`

  Tells how it ended.
- `Out Octets`

  Holds its output.
- `Err Octets`

  Holds what it said about errors.

##### Methods

###### `IsFine`

Tells whether it ended with the number zero.

```foundation
fn IsFine(self) bool
```

###### `Text`

Returns the output as a text, or nothing when it is not UTF-8.

```foundation
fn Text(self) Option<String>
```

#### `Program`

Something that runs on the server.

```foundation
struct Program
```

Fields:

- `Command String`

  Holds the line for the shell of the user, or the name of a subsystem.
- `Variables Vec<Variable>`

  Holds the settings of its environment.
- `Terminal Option<Terminal>`

  Holds its terminal, if it needs one. Its output has no second half then.
- `Data Octets`

  Holds what it reads first.
- `Limit usize`

  Counts the bytes that `Run` takes from each half of its output.

#### `Session`

A program that runs, or a connection to another place.

```foundation
struct Session
```

Fields:

- `Parts Receiver<Part>`

  Gives what comes from it, in order. The server has to wait when nobody
  takes the parts.
- `Input Input`

  Sends to it. Without it and its clones, the program hears that no more
  input comes.
- `Life Life`

  Keep this as long as `Parts`. Without it the session ends, whatever the
  program does.

#### `Terminal`

The terminal that a program believes to have.

```foundation
struct Terminal
```

Fields:

- `Name String`

  Holds the name of its kind, such as `xterm-256color`.
- `Columns u64`

  Counts the signs in a line.
- `Rows u64`

  Counts the lines.

#### `Variable`

A setting in the environment of a program. Most servers take only few names,
such as those that start with `LC_`, and say nothing about the others.

```foundation
struct Variable
```

Fields:

- `Name String`

  Holds the name.
- `Value String`

  Holds the value.

### Enums

#### `Error`

Tells why something did not work.

```foundation
enum Error
```

Variants:

- `Network(error Error)`

  The connection failed.
- `Stranger(key PublicKey)`

  The server is not among the known ones. Compare the fingerprint of its
  key with that of the real one, add it to `Hosts`, and try again.
- `Changed(key PublicKey)`

  The server has another key than the known one, or one that nobody shall
  trust any more. Someone may stand in between.
- `Login(ways String)`

  The server takes none of the ways to log in. It names those that it
  would take, such as `publickey,password`.
- `Mismatch(purpose String)`

  Both sides have no method in common, for the purpose given.
- `Refused(reason String)`

  The server does not do what was asked, for the reason given.
- `Ended(reason String)`

  The server ended the connection, for the reason given.
- `Damaged(reason String)`

  The server does not speak SSH as it should, for the reason given.
- `TooLarge`

  There is more output than allowed.
- `Gone`

  The connection or the session is over.

#### `Exit`

Tells how a program ended.

```foundation
enum Exit
```

Variants:

- `Code(number u64)`

  It ended by itself with a number. Zero means that all is fine.
- `Signal(name String)`

  It was ended by a signal, such as `KILL`.
- `Silent`

  The server did not say. So it is with connections to other places.

#### `Part`

Something that comes from a program.

```foundation
enum Part
```

Variants:

- `Out(data Octets)`

  Holds a piece of its output.
- `Err(data Octets)`

  Holds a piece of what it says about errors.
- `End(exit Exit)`

  Tells how it ended. This is the last one.
- `Failed(error Error)`

  Tells why nothing more comes. This is the last one too.

#### `Way`

A way to show who one is.

```foundation
enum Way
```

Variants:

- `Password(words String)`

  A password. It also answers a server that asks for it in a dialogue.
- `Key(key PrivateKey)`

  A private key.
- `Agent(path String)`

  All keys of an agent, which signs without giving them away. Its socket
  is given, whose path is mostly in `SSH_AUTH_SOCK`.

### Functions

#### `Command`

Runs a line in the shell of the user. It takes up to 16 MiB of output
unless `Limit` says otherwise.

```foundation
fn Command(line String) Program
```

#### `Open`

Connects to a server, checks who it is, and logs in. When the server is not
known, this fails with `Stranger` before the server hears of any password.

```foundation
fn Open($config Config) Task<Result<own Client, Error>>
```

#### `Quoted`

Puts a word between quotes, so that the shell takes it as it is, whatever
is in it.

```foundation
fn Quoted(word String) String
```

#### `Reason`

Returns an error in words.

```foundation
fn Reason(error Error) String
```

#### `Shell`

Starts the shell of the user in a terminal.

```foundation
fn Shell(columns u64, rows u64) Program
```

#### `Subsystem`

Starts a service of the server by its name, such as `sftp`.

```foundation
fn Subsystem(name String) Program
```

#### `To`

Returns the settings for a server on the port 22 with half a minute of
patience. They still need ways to log in and the known servers.

```foundation
fn To(host String, user String) Config
```
