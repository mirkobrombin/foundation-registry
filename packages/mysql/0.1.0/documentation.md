# Foundation API Reference

## Package `mysql`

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

  Holds the port, which is 3306 most of the time.
- `User String`

  Holds the user.
- `Password String`

  Holds the password, or nothing when there is none.
- `Database String`

  Holds the database, or nothing for none.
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
or name more, such as `ISOLATION LEVEL SERIALIZABLE, READ ONLY`.
Statements that change tables or users end it at once, and so do some
errors; then it takes no more.

```foundation
fn Begin(self, mode String) Task<Result<own Transaction, Error>>
```

###### `Clone`

Returns another handle to the same client, for another task.

```foundation
fn Clone(self) Handle
```

###### `Execute`

Asks a statement and returns what it has done.

```foundation
fn Execute(self, sql String, values Values) Task<Result<Outcome, Error>>
```

###### `Flow`

Asks a statement and returns its rows piece by piece, for answers that
are large. The server waits when nobody takes them.

```foundation
fn Flow(self, sql String, values Values) Flow
```

###### `Query`

Asks a statement and returns its rows, those of the first answer when a
procedure has several. Each `?` in the statement stands for a value.

```foundation
fn Query(self, sql String, values Values) Task<Result<Table, Error>>
```

###### `Script`

Asks one or several statements without values, such as those that make
tables, and drops their rows. When one fails, those before it are done.

```foundation
fn Script(self, sql String) Task<Result<void, Error>>
```

#### `Outcome`

What a statement has done.

```foundation
struct Outcome
```

Fields:

- `Count u64`

  Counts the rows that it has touched. An `UPDATE` counts those that it
  has found, even when they were like that before.
- `LastId u64`

  Holds the number that the server has given to the first new row, or 0.

#### `Problem`

What the server says about something that failed.

```foundation
struct Problem
```

Fields:

- `Number u64`

  Holds the number of the problem, such as 1062 for a key that is there
  already.
- `State String`

  Holds the five signs that other databases know too, such as `23000`.
- `Message String`

  Holds the message for people.

##### Methods

###### `Copy`

Returns another one with the same contents.

```foundation
fn Copy(self) Problem
```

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

Makes everything final. Statements that have failed
do not count, so look at what each one says.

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

#### `Part`

What a statement brings, piece by piece.

```foundation
enum Part
```

Variants:

- `Rows(table Table)`

  Holds some rows. Every piece has the same columns, and the first one
  comes even when there are no rows.
- `Next`

  Tells that what follows belongs to the next answer, whose columns may
  be others. Procedures and scripts have several.
- `Done(outcome Outcome)`

  Tells that all went well. This is the last piece.
- `Failed(error Error)`

  Tells what went wrong. This is the last piece.

### Functions

#### `At`

Returns settings for a server on the usual port, with TLS unless it is on
this machine, and with ten connections at most.

```foundation
fn At(host String, user String, password String) Config
```

#### `FromAddress`

Reads settings from an address, such as
`mysql://user:word@host:3306/base?ssl-mode=VERIFY_IDENTITY`. Without
`ssl-mode` there is TLS unless the server is on this machine. `REQUIRED`
takes any certificate, as other clients do.

```foundation
fn FromAddress(address String) Option<Config>
```

#### `Number`

Returns the number of a problem of the server, or zero for other errors.

```foundation
fn Number(error Error) u64
```

#### `Open`

Makes a client. It connects when the first statement comes. Dropping it ends
all connections at once.

```foundation
fn Open(config Config) own Client
```

#### `Reason`

Returns an error in words.

```foundation
fn Reason(error Error) String
```
