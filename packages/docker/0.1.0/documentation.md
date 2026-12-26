# Foundation API Reference

## Package `docker`

### Types

#### `Client`

Asks an engine over connections that it keeps.

```foundation
struct Client
```

Fields:

- `Handle Handle`

  Asks the engine.

##### Methods

###### `Close`

Closes the connections. It waits until all clones of the handle are gone.

```foundation
fn Close($self) Task<void>
```

#### `Config`

Tells where the engine listens.

```foundation
struct Config
```

Fields:

- `Address String`

  Holds the address, whose host does not matter for a socket.
- `Version String`

  Holds the version of the interface to speak, such as `1.44`, or nothing
  for the newest one that the engine knows.
- `Web Config`

  Tells how to connect. `Socket` holds the path of the socket.

##### Methods

###### `Copy`

Returns the same settings again.

```foundation
fn Copy(self) Config
```

#### `Container`

A container in a list.

```foundation
struct Container
```

Fields:

- `ID String`

  Holds the number of the container.
- `Name String`

  Holds the name.
- `Image String`

  Holds the image.
- `State String`

  Holds what it does: `created`, `running`, `paused`, `restarting`,
  `exited` or `dead`.
- `Status String`

  Holds the same for people, such as `Up 2 hours`.
- `Labels Map<String>`

  Holds the labels.
- `Made i64`

  Holds the second since 1970 when it was made.

#### `Details`

All that is told about one container.

```foundation
struct Details
```

Fields:

- `ID String`

  Holds the number of the container.
- `Name String`

  Holds the name.
- `Image String`

  Holds the image, as it was asked for.
- `State String`

  Holds what it does, such as `running` or `exited`, which Podman also
  calls `stopped`.
- `Health String`

  Holds the health that its image checks, such as `healthy`, or nothing.
- `Code i64`

  Holds the code that the command ended with.
- `Ports Vec<Port>`

  Holds the ports that others can reach.
- `Source String`

  Holds everything as the engine wrote it, in JSON.

##### Methods

###### `IsRunning`

Tells whether it runs.

```foundation
fn IsRunning(self) bool
```

###### `Outside`

Returns the port outside that leads to one inside.

```foundation
fn Outside(self, inside u64) Option<u64>
```

#### `Finished`

A command that ended.

```foundation
struct Finished
```

Fields:

- `Code i64`

  Holds its code, which is zero when all went well.
- `Out Octets`

  Holds the usual output.
- `Fault Octets`

  Holds the output for errors.

#### `Flow`

What a container says, piece by piece.

```foundation
struct Flow
```

Fields:

- `Pieces Receiver<Piece>`

  Gives the pieces, in order. Dropping it ends the connection.
- `Reading Task<void>`

  Holds the task that reads them. Keep it as long as `Pieces`.

#### `Handle`

Asks an engine, any number of things at the same time. Give each task a
clone of it. Containers are found by their names or their numbers.

```foundation
struct Handle
```

##### Methods

###### `Build`

Makes an image of an archive in the form of tar with a `Dockerfile`.

```foundation
fn Build(self, name String, $archive Octets) Task<Result<void, Error>>
```

###### `Clone`

Returns another handle to the same engine.

```foundation
fn Clone(self) Handle
```

###### `Containers`

Returns the containers that run, or all that are there. A label such as
`app` or `app=web` chooses some of them.

```foundation
fn Containers(self, isAll bool, label String) Task<Result<Vec<Container>, Error>>
```

###### `Do`

Asks for something that has no method of its own. The path is such as
`/networks/create`, and the body is JSON or empty.

```foundation
fn Do(self, method String, path String, body String) Task<Result<Response, Error>>
```

###### `Execute`

Runs a command within a container that runs, and returns what it said
and its code.

```foundation
fn Execute(self, name String, command [String]) Task<Result<Finished, Error>>
```

###### `Follow`

Gives what a container says piece by piece, from the start, and goes on
until it ends if that is wanted.

```foundation
fn Follow(self, name String, isLasting bool) Flow
```

###### `Get`

Returns a file or a folder of a container as an archive in the form of
tar.

```foundation
fn Get(self, name String, path String) Task<Result<Octets, Error>>
```

###### `Images`

Returns the images that are there.

```foundation
fn Images(self) Task<Result<Vec<Image>, Error>>
```

###### `Look`

Tells all about a container.

```foundation
fn Look(self, name String) Task<Result<Details, Error>>
```

###### `Make`

Makes a container and returns its number. The engine chooses a name when
there is none.

```foundation
fn Make(self, name String, plan Plan) Task<Result<String, Error>>
```

###### `Output`

Returns what a container has said so far.

```foundation
fn Output(self, name String) Task<Result<Output, Error>>
```

###### `Pull`

Gets an image such as `postgres:17` from its registry. Without a tag it
is the one called `latest`.

```foundation
fn Pull(self, image String, login Login) Task<Result<void, Error>>
```

###### `Put`

Unpacks an archive in the form of tar into a folder of a container.

```foundation
fn Put(self, name String, folder String, $archive Octets) Task<Result<void, Error>>
```

###### `Remove`

Removes a container with the volumes that have no name. One that runs is
ended before if that is wanted, and refused otherwise.

```foundation
fn Remove(self, name String, isForced bool) Task<Result<void, Error>>
```

###### `RemoveImage`

Removes an image, or only one of its names when it has several.

```foundation
fn RemoveImage(self, image String) Task<Result<void, Error>>
```

###### `Signal`

Sends a signal such as `SIGHUP`.

```foundation
fn Signal(self, name String, signal String) Task<Result<void, Error>>
```

###### `Start`

Starts a container. It is no error when it runs already.

```foundation
fn Start(self, name String) Task<Result<void, Error>>
```

###### `Stop`

Asks a container to end, and ends it after some seconds when it did not.

```foundation
fn Stop(self, name String, seconds u64) Task<Result<void, Error>>
```

###### `Version`

Returns what the engine tells about itself.

```foundation
fn Version(self) Task<Result<Version, Error>>
```

###### `Wait`

Waits until a container ends and returns the code of its command.

```foundation
fn Wait(self, name String) Task<Result<i64, Error>>
```

#### `Image`

An image on the machine of the engine.

```foundation
struct Image
```

Fields:

- `ID String`

  Holds the number of the image.
- `Names Vec<String>`

  Holds its names, such as `postgres:17`.
- `Size u64`

  Counts the bytes.
- `Made i64`

  Holds the second since 1970 when it was made.

#### `Login`

Who asks a registry of images.

```foundation
struct Login
```

Fields:

- `User String`

  Holds the name, or nothing for images that everybody can get.
- `Password String`

  Holds the password or a token.

#### `Mount`

A folder or a volume that a container sees.

```foundation
struct Mount
```

Fields:

- `Source String`

  Holds the path on the machine of the engine, or the name of a volume.
- `Target String`

  Holds the path in the container.
- `IsFixed bool`

  Tells that the container cannot change it.

##### Methods

###### `Copy`

Returns another one with the same contents.

```foundation
fn Copy(self) Mount
```

#### `Output`

All that a container or a command has said.

```foundation
struct Output
```

Fields:

- `Out Octets`

  Holds the usual output.
- `Fault Octets`

  Holds the output for errors. Containers with a terminal have none.

#### `Plan`

Tells what a container is made of and how it runs.

```foundation
struct Plan
```

Fields:

- `Image String`

  Holds the image, such as `postgres:17`.
- `Command Vec<String>`

  Holds the command with its arguments, or nothing for the one of the
  image.
- `Entry Vec<String>`

  Holds what runs the command, or nothing for that of the image.
- `Environment Map<String>`

  Holds the values of the environment.
- `Labels Map<String>`

  Holds labels, to find the container by later.
- `Folder String`

  Holds the folder where the command starts, or nothing.
- `User String`

  Holds the user who runs it, or nothing.
- `Mounts Vec<Mount>`

  Holds the folders and volumes that it sees.
- `Ports Vec<Port>`

  Holds the ports that others can reach.
- `Network String`

  Holds the network, such as `host`, `none` or a name, or nothing for the
  usual one.
- `Memory u64`

  Holds how many bytes of memory it may use, or zero.
- `Processors u64`

  Holds how much of the processors it may use in thousandths of one, or
  zero.
- `Restart String`

  Holds when to start it again: `always`, `unless-stopped`, `on-failure`
  or nothing.
- `IsRemoved bool`

  Tells that the engine removes it when it ends. Its output is lost then.

##### Methods

###### `AddMount`

Adds a folder or a volume.

```foundation
fn AddMount(&self, source String, target String) void
```

###### `Open`

Lets this machine, and only this one, reach a port. The engine takes any
free port outside, which `Look` tells once the container runs.

```foundation
fn Open(&self, inside u64) void
```

###### `Run`

Sets the command.

```foundation
fn Run(&self, command [String]) void
```

#### `Port`

A port of a container that others can reach.

```foundation
struct Port
```

Fields:

- `Inside u64`

  Holds the port in the container.
- `Outside u64`

  Holds the port on the machine of the engine, or zero for any free one.
- `Address String`

  Holds the address there, such as `127.0.0.1`. Nothing means all of them,
  which often is the whole network.
- `Kind String`

  Holds `tcp` or `udp`.

##### Methods

###### `Copy`

Returns another one with the same contents.

```foundation
fn Copy(self) Port
```

#### `Refusal`

What the engine says when it does not do something.

```foundation
struct Refusal
```

Fields:

- `Status u64`

  Holds the number of the answer. It is 404 when something is not there,
  409 when it is in the way of something, and zero when the work failed
  after a good start.
- `Reason String`

  Holds the reason for people.

#### `Version`

What an engine tells about itself.

```foundation
struct Version
```

Fields:

- `Number String`

  Holds the version of the engine, such as `28.3.0`.
- `Interface String`

  Holds the newest version of the interface that it speaks.
- `System String`

  Holds the system, such as `linux`.
- `Machine String`

  Holds the kind of the processor, such as `amd64`.

### Enums

#### `Error`

Tells why something did not work.

```foundation
enum Error
```

Variants:

- `Refused(refusal Refusal)`

  The engine does not do it.
- `Network(error Error)`

  The engine was not reached, or left early.
- `Damaged(reason String)`

  The engine does not answer as it should, for the reason given.

#### `Piece`

A piece of what a container says.

```foundation
enum Piece
```

Variants:

- `Out(data Octets)`

  Holds bytes that it wrote to its usual output.
- `Fault(data Octets)`

  Holds bytes that it wrote to its output for errors.
- `End`

  Tells that there is no more. This is the last piece.
- `Failed(error Error)`

  Tells what went wrong. This is the last piece.

### Functions

#### `At`

Returns the settings for an engine that listens on the network. Anybody who
can reach one without a check of its own can do anything on its machine.

```foundation
fn At(address String) Config
```

#### `From`

Plans a container that does what its image says.

```foundation
fn From(image String) Plan
```

#### `IsMissing`

Tells whether something is not there.

```foundation
fn IsMissing(error Error) bool
```

#### `Local`

Returns the settings for the engine on this machine. Podman listens at a
path of its own when its service runs.

```foundation
fn Local() Config
```

#### `Nobody`

Returns the login of nobody.

```foundation
fn Nobody() Login
```

#### `Open`

Makes a client. It connects when there is something to ask.

```foundation
fn Open(config Config) own Client
```

#### `Reason`

Returns an error in words.

```foundation
fn Reason(error Error) String
```

#### `Through`

Returns the settings for an engine that listens on a socket.

```foundation
fn Through(path String) Config
```
