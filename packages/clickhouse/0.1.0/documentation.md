# Foundation API Reference

## Package `clickhouse`

### Types

#### `Client`

Asks a server over connections that it keeps.

```foundation
struct Client
```

Fields:

- `Handle Handle`

  Asks the server.

##### Methods

###### `Close`

Closes the connections. It waits until all clones of the handle are gone.

```foundation
fn Close($self) Task<void>
```

#### `Config`

Tells which server to ask and who asks.

```foundation
struct Config
```

Fields:

- `Address String`

  Holds the address, such as `https://example.com:8443`.
- `User String`

  Holds the name of the user.
- `Password String`

  Holds the password. Use an address with `https` unless the server is on
  this machine, for it goes with every question.
- `Database String`

  Holds the database whose tables need no name in front of theirs.
- `Web Config`

  Tells how to connect. A question whose answer takes longer to start than
  the patience in here fails, so the usual settings wait ten minutes.

##### Methods

###### `Copy`

Returns the same settings again.

```foundation
fn Copy(self) Config
```

#### `Flow`

Rows that come piece by piece.

```foundation
struct Flow
```

Fields:

- `Pieces Receiver<Piece>`

  Gives the pieces, in order. Dropping it ends the question when there is
  more to come.
- `Reading Task<void>`

  Holds the task that reads the answer. Keep it as long as `Pieces`.

#### `Handle`

Asks a server, any number of questions at the same time. Give each task a
clone of it.

```foundation
struct Handle
```

##### Methods

###### `Clone`

Returns another handle to the same server.

```foundation
fn Clone(self) Handle
```

###### `Flow`

Asks something and gives the rows as they come, however many there are.

```foundation
fn Flow(self, $question Question) Flow
```

###### `In`

Returns a handle to another database of the same server.

```foundation
fn In(self, database String) Handle
```

###### `Insert`

Adds rows to a table. The names of the columns tell where the values go,
and columns that are not named get their usual values. The server likes
many rows at once more than one after the other.

Lists, maps and tuples are texts such as `['a','b']`. Their columns need
the type in `Type`, as in the tables that `Query` returns.

```foundation
fn Insert(self, table String, $values Table) Task<Result<void, Error>>
```

###### `Query`

Asks something and waits for all rows. Words that give no rows, such as
`CREATE TABLE`, return a table without columns.

```foundation
fn Query(self, $question Question) Task<Result<Table, Error>>
```

#### `Question`

What to ask a server.

```foundation
struct Question
```

Fields:

- `SQL String`

  Holds the words in SQL. Leave `FORMAT` out of them.

##### Methods

###### `Copy`

Returns the same question again.

```foundation
fn Copy(self) Question
```

###### `Setting`

Changes a setting for this question, such as `max_execution_time`. A
`session_id` lets several questions share temporary tables, and a
`query_id` is the name under which the server knows this one.

```foundation
fn Setting(self, name String, value String) Question
```

###### `With`

Gives a value for a place such as `{name:String}`. Values from outside
belong here and never into the words.

```foundation
fn With(self, name String, value Value) Question
```

#### `Refusal`

What the server says when it does not do something.

```foundation
struct Refusal
```

Fields:

- `Code u64`

  Holds the number, such as 60 for a table that is not there. It is zero
  when something before the server refuses.
- `Name String`

  Holds the name of the number, such as `UNKNOWN_TABLE`, or nothing.
- `Message String`

  Holds the reason for people.

### Enums

#### `Error`

Tells why something did not work.

```foundation
enum Error
```

Variants:

- `Refused(refusal Refusal)`

  The server does not do it.
- `Network(error Error)`

  The server was not reached, or left early.
- `Damaged(reason String)`

  The server does not answer as it should, for the reason given.

#### `Piece`

A piece of an answer.

```foundation
enum Piece
```

Variants:

- `Rows(table Table)`

  Holds some rows. The first piece comes even without any, to tell the
  columns.
- `End`

  Tells that all has come. This is the last piece.
- `Failed(error Error)`

  Tells what went wrong. This is the last piece, and the rows before it
  are not all.

### Functions

#### `Ask`

Asks something in SQL.

```foundation
fn Ask(sql String) Question
```

#### `At`

Returns the usual settings for a server: the user and the database called
`default`, without a password.

```foundation
fn At(address String) Config
```

#### `Open`

Makes a client. It connects when there is something to ask, so a wrong
password only shows then.

```foundation
fn Open(config Config) own Client
```

#### `Reason`

Returns an error in words.

```foundation
fn Reason(error Error) String
```
