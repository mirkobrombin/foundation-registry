# Foundation API Reference

## Package `redis`

### Types

#### `Client`

A client with one connection. It connects when the first command comes, and
again when the connection was lost. Commands of several tasks go out without
waiting for each other.

```foundation
struct Client
```

Fields:

- `Handle Handle`

  Sends commands. Give other tasks a clone of it.

#### `Command`

A command with what belongs to it.

```foundation
struct Command
```

##### Methods

###### `Data`

Returns the command with some bytes added.

```foundation
fn Data(self, data Octets) Command
```

###### `Integer`

Returns the command with a whole number added.

```foundation
fn Integer(self, value i64) Command
```

###### `Real`

Returns the command with a number added that may have a fraction.

```foundation
fn Real(self, value f64) Command
```

###### `Text`

Returns the command with some text added. Nothing in it has a special
meaning.

```foundation
fn Text(self, words String) Command
```

###### `Waiting`

Returns the command as one that the server may take any time to answer,
such as `BLPOP`. Commands after it wait too, so give it a client of its
own.

```foundation
fn Waiting(self) Command
```

#### `Config`

Which server to use, and how.

```foundation
struct Config
```

Fields:

- `Host String`

  Holds the name or the address of the server.
- `Port u64`

  Holds the port, which is 6379 most of the time.
- `User String`

  Holds the user, or nothing for the usual one.
- `Password String`

  Holds the password, or nothing when there is none.
- `Database u64`

  Holds the number of the database.
- `Secure Option<Config>`

  Holds the settings of TLS, when it is wanted.
- `Timeout Duration`

  Holds how long connecting, and each answer, may take.

##### Methods

###### `Copy`

Returns the same settings once more.

```foundation
fn Copy(self) Config
```

#### `Handle`

Sends commands for several tasks over one connection.

```foundation
struct Handle
```

##### Methods

###### `Batch`

Sends commands at once, without waiting between them. Each one has its
own answer, which may be a `Fault`.

```foundation
fn Batch(self, commands Vec<Command>) Task<Result<Vec<Value>, Error>>
```

###### `Clone`

Returns another handle to the same client, for another task.

```foundation
fn Clone(self) Handle
```

###### `Delete`

Removes a key, and tells whether it was there.

```foundation
fn Delete(self, key String) Task<Result<bool, Error>>
```

###### `Do`

Sends a command and waits for the answer.

```foundation
fn Do(self, $command Command) Task<Result<Value, Error>>
```

###### `Get`

Returns what a key holds, or nothing.

```foundation
fn Get(self, key String) Task<Result<Option<Octets>, Error>>
```

###### `Increase`

Tells the server a number to add to the one under a key, and returns the
sum.

```foundation
fn Increase(self, key String, by i64) Task<Result<i64, Error>>
```

###### `Set`

Puts bytes under a key.

```foundation
fn Set(self, key String, value Octets) Task<Result<void, Error>>
```

###### `SetFor`

Puts bytes under a key that goes away after some time.

```foundation
fn SetFor(self, key String, value Octets, life Duration) Task<Result<void, Error>>
```

###### `Together`

Sends commands that the server does all together, with nothing of others
in between, or not at all when one of them is not a command.

```foundation
fn Together(self, commands Vec<Command>) Task<Result<Vec<Value>, Error>>
```

#### `Message`

What somebody published.

```foundation
struct Message
```

Fields:

- `Channel String`

  Holds the channel.
- `Pattern String`

  Holds the pattern that found the channel, or nothing.
- `Data Octets`

  Holds the bytes.

#### `Subscription`

Listens to channels over a connection of its own.

```foundation
struct Subscription
```

Fields:

- `Events Receiver<Event>`

  Gives what comes, in order. When nobody takes it the server waits, and
  may end the connection after a while.
- `Listening Task<void>`

  Holds the task that listens. It ends when this is dropped.

#### `Topics`

Channels to listen to.

```foundation
struct Topics
```

##### Methods

###### `Channel`

Adds a channel.

```foundation
fn Channel(&self, name String) void
```

###### `Pattern`

Adds all channels that fit a pattern, such as `news.*`.

```foundation
fn Pattern(&self, pattern String) void
```

### Enums

#### `Error`

Tells why a command has no answer.

```foundation
enum Error
```

Variants:

- `Server(reason String)`

  The server refused it, for the reason given.
- `Network(reason Error)`

  The connection failed. The command may have been done or not.
- `Protocol`

  What came is not what a server of this kind says.
- `Unusable`

  The address is not one of a server, or the client is gone.

#### `Event`

What a subscription brings.

```foundation
enum Event
```

Variants:

- `Published(message Message)`

  Holds what somebody published.
- `Gap`

  The connection was lost and is there again. What was published in
  between is gone.

#### `Value`

What a server answers.

```foundation
enum Value
```

Variants:

- `Null`

  There is nothing, such as for a key that does not exist.
- `Bool(value bool)`

  Is true or false.
- `Integer(value i64)`

  Is a whole number.
- `Real(value f64)`

  Is a number with a fraction, such as a score.
- `Data(value Octets)`

  Is any bytes, or a word such as `OK`.
- `List(items Vec<Value>)`

  Holds values in a row, also those of a set.
- `Map(items Vec<Value>)`

  Holds keys and values in turn.
- `Fault(reason String)`

  Tells what went wrong with one of several commands.

### Functions

#### `At`

Returns settings for a server on the usual port, without a password.

```foundation
fn At(host String) Config
```

#### `FromAddress`

Reads settings from an address, such as `redis://user:word@host:6379/0`.
With `rediss` there is TLS.

```foundation
fn FromAddress(address String) Option<Config>
```

#### `NewTopics`

Starts without channels.

```foundation
fn NewTopics() Topics
```

#### `Of`

Starts a command, such as `SET`. What belongs to it follows in a chain:
`Of("SET").Text(key).Data(value)`.

```foundation
fn Of(name String) Command
```

#### `Open`

Makes a client. Dropping it ends the connection.

```foundation
fn Open($config Config) Client
```

#### `Reason`

Returns an error in words.

```foundation
fn Reason(error Error) String
```

#### `Subscribe`

Connects and subscribes. The subscription lives through lost connections
until it is dropped.

```foundation
fn Subscribe(config Config, topics Topics) Task<Result<Subscription, Error>>
```
