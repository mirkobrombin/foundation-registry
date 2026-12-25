# Foundation API Reference

## Package `postgres`

### Types

#### `Client`

Speaks to one server over several connections. Each statement or transaction
takes one that is free, or opens another up to the limit.

```foundation
struct Client
```

Fields:

- `Handle Handle`

  Asks statements. Give other tasks a clone of it.

##### Methods

###### `Close`

Lets the statements that were asked come to their end, and says goodbye
to the server. It waits until all clones of the handle are gone.

```foundation
fn Close($self) Task<void>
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

  Holds the port, which is 5432 most of the time.
- `User String`

  Holds the user.
- `Password String`

  Holds the password, or nothing when there is none.
- `Database String`

  Holds the database, or nothing for the one named like the user.
- `Application String`

  Holds a name for this program, which the server shows in its lists.
- `Secure Option<Config>`

  Holds the settings of TLS, when it is wanted.
- `Connections usize`

  Holds how many connections there may be at once.
- `Timeout Duration`

  Holds how long it may take to connect and to log in.
- `Patience Duration`

  Holds how long the server may be silent while a statement runs. Then it
  is told to stop.
- `IdleTime Duration`

  Holds how long a connection stays open without work.

##### Methods

###### `Copy`

Returns the same settings once more.

```foundation
fn Copy(self) Config
```

#### `Flow`

The answer to a statement, piece by piece.

```foundation
struct Flow
```

Fields:

- `Parts Receiver<Part>`

  Gives the pieces, in order. When it ends without `Done` or `Failed`, the
  client is gone. Dropping it stops the statement.
- `Sending Task<void>`

  Holds the task that sends the statement. Keep it as long as `Parts`.

#### `Handle`

Asks statements for several tasks, which share the connections.

```foundation
struct Handle
```

##### Methods

###### `Begin`

Starts a transaction with a connection of its own. `mode` may be empty,
or name more, such as `ISOLATION LEVEL SERIALIZABLE`.

```foundation
fn Begin(self, mode String) Task<Result<own Transaction, Error>>
```

###### `Clone`

Returns another handle to the same client, for another task.

```foundation
fn Clone(self) Handle
```

###### `CopyFrom`

Asks a `COPY ... FROM STDIN` with rows that come through a channel.

```foundation
fn CopyFrom(self, sql String, $feed Receiver<Feed>) Flow
```

###### `CopyIn`

Asks a `COPY ... FROM STDIN` with rows that are all there, and returns
how many there were. This is the quickest way to add many.

```foundation
fn CopyIn(self, sql String, data Octets) Task<Result<u64, Error>>
```

###### `CopyOut`

Asks a `COPY ... TO STDOUT`, whose bytes come piece by piece.

```foundation
fn CopyOut(self, sql String) Flow
```

###### `Execute`

Asks a statement and returns how many rows it has touched.

```foundation
fn Execute(self, sql String, values Values) Task<Result<u64, Error>>
```

###### `Flow`

Asks a statement and returns its rows piece by piece, for answers that
are large. The server waits when nobody takes them.

```foundation
fn Flow(self, sql String, values Values) Flow
```

###### `Notify`

Sends a message to all who listen to a channel.

```foundation
fn Notify(self, channel String, payload String) Task<Result<void, Error>>
```

###### `Query`

Asks a statement and returns its rows. `$1` in the statement stands for
the first value, `$2` for the second. The server finds out what types
the values must have; where it cannot, write `$1::int`.

```foundation
fn Query(self, sql String, values Values) Task<Result<Table, Error>>
```

###### `Script`

Asks one or several statements without values, such as those that make
tables, and drops their rows. When one fails, none is done.

```foundation
fn Script(self, sql String) Task<Result<void, Error>>
```

#### `Notice`

A message that `Notify`, or `NOTIFY` in a statement, has sent.

```foundation
struct Notice
```

Fields:

- `Channel String`

  Holds the channel.
- `Payload String`

  Holds what was sent with it.
- `Process u64`

  Holds the number of the connection that sent it.

#### `Problem`

What the server says about something that failed.

```foundation
struct Problem
```

Fields:

- `Severity String`

  Holds how bad it is: `ERROR` ends the statement, `FATAL` the
  connection.
- `Code String`

  Holds the five signs that name the kind of problem, such as `23505` for
  a key that is there already.
- `Message String`

  Holds the message for people.
- `Detail String`

  Holds more about it, or an empty text, as all below.
- `Hint String`

  Holds what could be done about it.
- `Position String`

  Holds the place in the statement, counted in signs from one.
- `Table String`

  Holds the name of the table that it is about.
- `Column String`

  Holds the name of the column.
- `Constraint String`

  Holds the name of the rule that was broken, such as a unique index.

##### Methods

###### `Copy`

Returns another one with the same contents.

```foundation
fn Copy(self) Problem
```

#### `Subscription`

Listens to channels over a connection of its own.

```foundation
struct Subscription
```

Fields:

- `Events Receiver<Event>`

  Gives what comes, in order.
- `Listening Task<void>`

  Holds the task that listens. It ends when this is dropped.

#### `Transaction`

Statements that are done all together or not at all. Dropping it before
`Commit` takes everything back.

```foundation
struct Transaction
```

Fields:

- `Handle Handle`

  Asks the statements. They wait for each other.

##### Methods

###### `Commit`

Makes everything final. Fails when a statement had failed, and then
nothing is done.

```foundation
fn Commit($self) Task<Result<void, Error>>
```

###### `Rollback`

Takes everything back.

```foundation
fn Rollback($self) Task<Result<void, Error>>
```

### Enums

#### `Error`

Tells why a statement has no answer.

```foundation
enum Error
```

Variants:

- `Server(problem Problem)`

  The server refused it.
- `Network(reason Error)`

  The connection failed. The statement may have been done or not.
- `Login(reason String)`

  The server does not let the client in, for the reason given.
- `Protocol`

  What came is not what a server of this kind says.
- `Unusable(reason String)`

  The statement cannot be sent, for the reason given.
- `Gone`

  The client is gone.

#### `Event`

What a subscription brings.

```foundation
enum Event
```

Variants:

- `Arrived(notice Notice)`

  Holds what somebody sent.
- `Gap`

  The connection was lost and is there again. What was sent in between is
  gone.

#### `Feed`

What goes into a `COPY ... FROM STDIN`, piece by piece.

```foundation
enum Feed
```

Variants:

- `Data(data Octets)`

  Holds bytes. Rows may be cut anywhere.
- `End`

  Tells that all rows were sent. When the sender is dropped before it,
  the server forgets the rows.

#### `Part`

What a statement brings, piece by piece.

```foundation
enum Part
```

Variants:

- `Rows(table Table)`

  Holds some rows. Every piece has the same columns, and the first one
  comes even when there are no rows.
- `Data(data Octets)`

  Holds bytes of a `COPY ... TO STDOUT`.
- `Done(count u64)`

  Tells that all went well, and how many rows were touched. This is the
  last piece.
- `Failed(error Error)`

  Tells what went wrong. This is the last piece.

### Functions

#### `At`

Returns settings for a server on the usual port, with TLS unless it is on
this machine, and with ten connections at most.

```foundation
fn At(host String, user String, password String) Config
```

#### `Code`

Returns the code of a problem of the server, or an empty text for other
errors.

```foundation
fn Code(error Error) String
```

#### `FromAddress`

Reads settings from an address, such as
`postgres://user:word@host:5432/base?sslmode=verify-full`. Without
`sslmode` there is TLS unless the server is on this machine. `require`
takes any certificate, as other clients do.

```foundation
fn FromAddress(address String) Option<Config>
```

#### `Open`

Makes a client. It connects when the first statement comes. Dropping it ends
all connections at once.

```foundation
fn Open(config Config) own Client
```

#### `Quoted`

Writes the name of a table, a column or a channel so that it can stand in a
statement, whatever signs it has.

```foundation
fn Quoted(name String) String
```

#### `Reason`

Returns an error in words.

```foundation
fn Reason(error Error) String
```

#### `Subscribe`

Connects and listens to some channels. The subscription lives through lost
connections until it is dropped.

```foundation
fn Subscribe(config Config, channels Vec<String>) Task<Result<Subscription, Error>>
```
