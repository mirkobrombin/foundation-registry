# Foundation API Reference

## Package `sqlite`

### Types

#### `Client`

Uses one database with several connections, each on a thread of its own, so
that no task ever waits for the disk. One connection writes, for SQLite lets
only one write at a time, and the others read.

```foundation
struct Client
```

Fields:

- `Handle Handle`

  Asks statements. Give other tasks a clone of it.

##### Methods

###### `Close`

Lets the statements that were asked come to their end, and closes the
database. It waits until all clones of the handle are gone.

```foundation
fn Close($self) Task<void>
```

#### `Config`

Tells where a database is and how to use it.

```foundation
struct Config
```

Fields:

- `Path String`

  Holds the path of the file, or `:memory:` for a database that ends with
  its connection.
- `IsReadOnly bool`

  Tells whether nothing may be written.
- `Creates bool`

  Tells whether a file that is not there is made.
- `ChecksKeys bool`

  Tells whether tables may point to rows that are not there. SQLite allows
  that on its own, for old programs.
- `HasLog bool`

  Tells whether the file has a log beside it, so that reading and writing
  do not wait for each other. That does not work over a network.
- `Patience Duration`

  Tells how long to wait for others who are writing.
- `Limit Duration`

  Tells how long a statement may take. Zero is for no limit.
- `Readers usize`

  Counts the connections of a client that only read.

##### Methods

###### `Copy`

Returns another one with the same contents.

```foundation
fn Copy(self) Config
```

#### `Connection`

One connection to a database. It waits for the disk and for others, so a
program with other things to do meanwhile uses a `Client`.

```foundation
struct Connection
```

##### Methods

###### `Atomically`

Does several things all together or not at all: when `work` returns an
error, everything is taken back. It may stand within another one.

```foundation
fn Atomically(&self, work fn(&Connection) Result<void, Error>) Result<void, Error>
```

###### `CopyFrom`

Fills this database with a copy of a file. What was in it is gone. With
a database in memory this is the way to work on a copy.

```foundation
fn CopyFrom(&self, path String) Result<void, Error>
```

###### `CopyTo`

Copies the whole database to a file, also while others use it. What was
in the file is gone. This is the way to make a backup.

```foundation
fn CopyTo(&self, path String) Result<void, Error>
```

###### `Define`

Defines a function that statements can call. It gets as many values as
`count` says, or any number for -1. When it returns a text as an error,
the statement fails with it. `isPure` promises that it only computes
something from its values: the same ones always give the same result and
nothing else happens. Only such a function can stand in an index, a view
or a trigger.

```foundation
fn Define(&self, name String, count i32, isPure bool, $work fn(Values) Result<Value, String>) Result<void, Error>
```

###### `Each`

Asks a statement and hands over its rows, some of them at a time, so
that they need not fit in memory. It stops when `visit` returns false.

```foundation
fn Each(&self, sql String, values Values, visit fn(Table) bool) Result<void, Error>
```

###### `Execute`

Asks a statement and returns how many rows it has added, changed or
taken out.

```foundation
fn Execute(&self, sql String, values Values) Result<u64, Error>
```

###### `IsBusy`

Tells whether a transaction is open.

```foundation
fn IsBusy(self) bool
```

###### `LastId`

Returns the number of the row that was added last.

```foundation
fn LastId(self) i64
```

###### `Query`

Asks a statement and returns its rows. `?` in it stands for the next
value, `?1` or `$1` for the first one and `?2` or `$2` for the second.

```foundation
fn Query(&self, sql String, values Values) Result<Table, Error>
```

###### `Script`

Asks several statements without values, such as those that make tables,
and drops their rows. When one fails, those before it are done, unless
all of it is within `Atomically`.

```foundation
fn Script(&self, sql String) Result<void, Error>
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

Starts a transaction. All others who want to write wait until it ends,
also those with the client that it is from.

```foundation
fn Begin(self) Task<Result<own Transaction, Error>>
```

###### `Clone`

Returns another handle to the same client, for another task.

```foundation
fn Clone(self) Handle
```

###### `CopyTo`

Copies the whole database to a file, also while others use it. What was
in the file is gone. This is the way to make a backup.

```foundation
fn CopyTo(self, path String) Task<Result<void, Error>>
```

###### `Execute`

Asks a statement and returns how many rows it has added, changed or
taken out.

```foundation
fn Execute(self, sql String, values Values) Task<Result<u64, Error>>
```

###### `Flow`

Asks a statement and returns its rows piece by piece, for answers that
are large. The connection waits when nobody takes them.

```foundation
fn Flow(self, sql String, values Values) Flow
```

###### `Query`

Asks a statement and returns its rows. `?` in it stands for the next
value, `?1` or `$1` for the first one and `?2` or `$2` for the second.

```foundation
fn Query(self, sql String, values Values) Task<Result<Table, Error>>
```

###### `Script`

Asks several statements without values, such as those that make tables,
and drops their rows. When one fails, those before it are done, unless
the handle is that of a transaction.

```foundation
fn Script(self, sql String) Task<Result<void, Error>>
```

#### `Problem`

Says what the database refused.

```foundation
struct Problem
```

Fields:

- `Code String`

  Holds the name of the reason, such as `SQLITE_CONSTRAINT_UNIQUE`.
- `Message String`

  Says it in words.
- `At Option<usize>`

  Counts the bytes of the statement before what is wrong, if that is
  known.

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

Makes everything final.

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

- `Refused(problem Problem)`

  The database refused it.
- `Unusable(reason String)`

  The statement cannot be asked, for the reason given.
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
- `Done(count u64)`

  Tells that all went well, and how many rows were touched. This is the
  last piece.
- `Failed(error Error)`

  Tells what went wrong. This is the last piece.

### Functions

#### `At`

Makes the settings for a database in a file. The file is made when it is not
there, pointers between tables are checked, there is a log, four connections
read, and whoever wants to write waits up to five seconds.

```foundation
fn At(path String) Config
```

#### `Code`

Returns the code of what the database refused, or an empty text for other
errors.

```foundation
fn Code(error Error) String
```

#### `Connect`

Opens a database. When it cannot be opened, or is none at all, the error
says why.

```foundation
fn Connect(config Config) Result<own Connection, Error>
```

#### `InMemory`

Makes the settings for a database in memory. It ends with its connection.

```foundation
fn InMemory() Config
```

#### `IsBusy`

Tells whether others held the database for too long. The same may work a
little later.

```foundation
fn IsBusy(error Error) bool
```

#### `IsConstraint`

Tells whether the values break a rule of the tables, such as `UNIQUE`.

```foundation
fn IsConstraint(error Error) bool
```

#### `Open`

Makes a client. It opens the database when the first statement comes, so
what is wrong with the database is told then.

```foundation
fn Open(config Config) own Client
```

#### `Reason`

Returns an error in words.

```foundation
fn Reason(error Error) String
```
