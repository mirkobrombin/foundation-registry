# Foundation API Reference

## Package `imap`

### Types

#### `Config`

How to reach a server.

```foundation
struct Config
```

Fields:

- `Host String`

  Holds the name or the address of the server.
- `Port u64`

  Holds the port.
- `Protection Protection`

  Tells how the connection is protected.
- `Secure Config`

  Holds the settings of TLS.
- `Identity Identity`

  Holds who logs in.
- `Timeout Duration`

  Holds how long each step may take.
- `Limit usize`

  Holds the most bytes that one answer may have. A message with more ends
  the connection.

#### `Folder`

A folder on the server.

```foundation
struct Folder
```

Fields:

- `Name String`

  Holds its whole name.
- `Separator String`

  Holds the sign between the names of folders within each other, such as
  `/`, or nothing.
- `Marks Vec<String>`

  Holds what the server says about it, such as `\Sent` or `\Trash`.

##### Methods

###### `Is`

Tells whether it has a mark. Capital letters do not matter.

```foundation
fn Is(self, mark String) bool
```

###### `IsUsable`

Tells that it can hold messages, and is not only there for others.

```foundation
fn IsUsable(self) bool
```

#### `Message`

A message in a folder.

```foundation
struct Message
```

Fields:

- `Uid u64`

  Holds the number that names it in this folder for good.
- `Marks Vec<String>`

  Holds its marks, such as `\Seen`.
- `Size u64`

  Holds how many bytes the whole message has.
- `Date Option<Stamp>`

  Holds when it came.
- `Data Octets`

  Holds as much of the message as was asked for.

##### Methods

###### `Is`

Tells whether it has a mark. Capital letters do not matter.

```foundation
fn Is(self, mark String) bool
```

###### `Read`

Reads the bytes as a message.

```foundation
fn Read(self) Part
```

#### `News`

What has changed in a folder.

```foundation
struct News
```

Fields:

- `HasArrived bool`

  Tells that messages have come.
- `HasLeft bool`

  Tells that messages are gone.
- `HasChanged bool`

  Tells that marks have changed.

##### Methods

###### `IsQuiet`

Tells that nothing has happened.

```foundation
fn IsQuiet(self) bool
```

#### `Query`

What to look for. Every condition that is added must hold.

```foundation
struct Query
```

##### Methods

###### `After`

Wants messages with this uid or a later one. The server always returns
the last message too, even when its uid is lower.

```foundation
fn After(&self, uid u64) void
```

###### `Before`

Wants messages that came before this day.

```foundation
fn Before(&self, day Date) void
```

###### `From`

Wants words in the sender.

```foundation
fn From(&self, words String) void
```

###### `Header`

Wants words in a header, or only the header when there are no words.

```foundation
fn Header(&self, name String, words String) void
```

###### `Larger`

Wants messages with more bytes than this.

```foundation
fn Larger(&self, size u64) void
```

###### `Marked`

Wants messages with a mark, such as `\Flagged` or a word of your own.
Fails for a mark that cannot exist.

```foundation
fn Marked(&self, mark String) bool
```

###### `Since`

Wants messages that came on this day or later.

```foundation
fn Since(&self, day Date) void
```

###### `Subject`

Wants words in the subject.

```foundation
fn Subject(&self, words String) void
```

###### `Text`

Wants words anywhere in the message.

```foundation
fn Text(&self, words String) void
```

###### `To`

Wants words in those who get it.

```foundation
fn To(&self, words String) void
```

###### `Unmarked`

Wants messages without a mark. Fails for a mark that cannot exist.

```foundation
fn Unmarked(&self, mark String) bool
```

###### `Unseen`

Wants messages that nobody has read.

```foundation
fn Unseen(&self) void
```

#### `Reply`

What came of a step, and the session to go on with.

```foundation
struct Reply<T>
```

Fields:

- `Session own Session`

  Holds the session for the next step.
- `Outcome Result<T, Error>`

  Holds what was asked for, or why the server did not do it.

#### `Session`

A connection to a server that has let the client in. Every step takes the
session and gives it back when the connection still works.

```foundation
struct Session
```

##### Methods

###### `Append`

Puts a message into a folder, with marks such as `\Seen`. Returns its
uid, or 0 when the server does not say.

```foundation
fn Append($self, folder String, data Octets, marks Vec<String>) Task<Result<own Reply<u64>, Error>>
```

###### `Can`

Tells whether the server can do something, such as `IDLE` or `MOVE`.

```foundation
fn Can(self, ability String) bool
```

###### `Close`

Says goodbye and ends the connection.

```foundation
fn Close($self) Task<void>
```

###### `Copy`

Copies messages into another folder.

```foundation
fn Copy($self, uids Vec<u64>, folder String) Task<Result<own Reply<bool>, Error>>
```

###### `Create`

Makes a folder.

```foundation
fn Create($self, name String) Task<Result<own Reply<bool>, Error>>
```

###### `Delete`

Removes messages for good.

```foundation
fn Delete($self, uids Vec<u64>) Task<Result<own Reply<bool>, Error>>
```

###### `Examine`

Opens a folder only to read. Nothing changes there.

```foundation
fn Examine($self, name String) Task<Result<own Reply<State>, Error>>
```

###### `Fetch`

Gets messages by their uids. Those that are gone are missing.

```foundation
fn Fetch($self, uids Vec<u64>, detail Detail) Task<Result<own Reply<Vec<Message>>, Error>>
```

###### `Folders`

Lists all folders.

```foundation
fn Folders($self) Task<Result<own Reply<Vec<Folder>>, Error>>
```

###### `IsSecure`

Tells whether TLS protects the connection.

```foundation
fn IsSecure(self) bool
```

###### `Mark`

Adds marks to messages.

```foundation
fn Mark($self, uids Vec<u64>, marks Vec<String>) Task<Result<own Reply<bool>, Error>>
```

###### `Move`

Moves messages into another folder.

```foundation
fn Move($self, uids Vec<u64>, folder String) Task<Result<own Reply<bool>, Error>>
```

###### `Remove`

Removes a folder with all its messages.

```foundation
fn Remove($self, name String) Task<Result<own Reply<bool>, Error>>
```

###### `Rename`

Gives a folder another name.

```foundation
fn Rename($self, from String, to String) Task<Result<own Reply<bool>, Error>>
```

###### `Search`

Returns the uids of the messages that a query finds.

```foundation
fn Search($self, query Query) Task<Result<own Reply<Vec<u64>>, Error>>
```

###### `Select`

Opens a folder. What follows is about its messages.

```foundation
fn Select($self, name String) Task<Result<own Reply<State>, Error>>
```

###### `Status`

Tells what a folder holds, without opening it.

```foundation
fn Status($self, name String) Task<Result<own Reply<State>, Error>>
```

###### `Unmark`

Takes marks off messages.

```foundation
fn Unmark($self, uids Vec<u64>, marks Vec<String>) Task<Result<own Reply<bool>, Error>>
```

###### `Wait`

Waits until something changes in the open folder, or until the time is
over. Servers end the connection after half an hour of silence, so wait
for less and wait again.

```foundation
fn Wait($self, patience Duration) Task<Result<own Reply<News>, Error>>
```

#### `State`

What a folder holds.

```foundation
struct State
```

Fields:

- `Count u64`

  Holds how many messages there are.
- `Unseen u64`

  Holds how many of them nobody has read. A server says so for `Status`,
  but not for `Select`.
- `Next u64`

  Holds the uid that the next message will have.
- `Validity u64`

  Holds a number that changes when the uids no longer hold. Then all that
  is known about the folder must be read again.
- `IsReadOnly bool`

  Tells that nothing can be changed.

### Enums

#### `Detail`

How much of each message to get.

```foundation
enum Detail
```

Variants:

- `Summary`

  Marks, size and date.
- `Headers`

  Also the lines at the top.
- `Whole`

  Also the whole message. It does not count as read afterwards.

#### `Error`

Why something did not work.

```foundation
enum Error
```

Variants:

- `Refused(reason String)`

  The server refused it, for the reason given.
- `Network(reason Error)`

  The connection failed.
- `Login(reason String)`

  The server does not let the client in, for the reason given.
- `Unprotected`

  The server cannot protect the connection.
- `Gone(reason String)`

  The server has ended the connection, for the reason given.
- `Protocol`

  What came is not what a server of this kind says.
- `Unusable(reason String)`

  It cannot be asked of this server, for the reason given.

#### `Protection`

How the connection to the server is protected.

```foundation
enum Protection
```

Variants:

- `Direct`

  TLS starts right away, most often on port 993.
- `Upgrade`

  The connection starts in the clear and must change to TLS before
  anything else, most often on port 143. A server that cannot is refused.
- `None`

  There is no TLS. This is for servers on the same machine.

### Functions

#### `At`

Returns the settings for a server with TLS from the start and the usual
checks, on port 993.

```foundation
fn At(host String, identity Identity) Config
```

#### `NewQuery`

Makes a query that finds all messages.

```foundation
fn NewQuery() Query
```

#### `Open`

Connects to a server, protects the connection and logs in.

```foundation
fn Open($config Config) Task<Result<own Session, Error>>
```

#### `Reason`

Returns an error in words.

```foundation
fn Reason(error Error) String
```

#### `UpgradeAt`

Returns the settings for a server that changes to TLS, on port 143.

```foundation
fn UpgradeAt(host String, identity Identity) Config
```
