# Foundation API Reference

## Package `nats`

### Types

#### `Bucket`

A store of keys and values that lives in a stream. Take one with
`Handle.Bucket`.

```foundation
struct Bucket
```

##### Methods

###### `Clone`

Returns another one for the same store, for another task.

```foundation
fn Clone(self) Bucket
```

###### `Delete`

Removes a key.

```foundation
fn Delete(self, key String) Task<Result<u64, Error>>
```

###### `Get`

Returns the value of a key, or nothing when there is none.

```foundation
fn Get(self, key String) Task<Result<Option<Entry>, Error>>
```

###### `Put`

Sets the value of a key. Returns its number.

```foundation
fn Put(self, key String, value Octets) Task<Result<u64, Error>>
```

###### `Replace`

Sets the value of a key only if its last value has this number, or if
there never was one and the number is 0. Otherwise the error has the
number 10071.

```foundation
fn Replace(self, key String, value Octets, last u64) Task<Result<u64, Error>>
```

#### `Client`

Speaks to one server over one connection, and gets it back when it is lost.

```foundation
struct Client
```

Fields:

- `Handle Handle`

  Asks things. Give other tasks a clone of it.
- `Events Receiver<Event>`

  Gives messages and news about the connection, in order. When nobody
  takes them the client stops reading, and the server may end the
  connection after a while. Dropping it ends the client.
- `Running own Running`

  Holds the tasks behind the client. Keep it as long as you need them.

#### `Config`

Where a server is, and how to speak to it.

```foundation
struct Config
```

Fields:

- `Host String`

  Holds the name or the address of the server.
- `Port u64`

  Holds the port, which is 4222 most of the time.
- `Secure Option<Config>`

  Holds the TLS settings, or nothing for a connection without TLS.
- `User String`

  Holds the user, or nothing.
- `Password String`

  Holds the password, or nothing.
- `Token String`

  Holds the token that some servers want instead of a user.
- `Name String`

  Holds a name for this client, which the server shows to those who look
  after it.
- `IsDeaf bool`

  Tells that messages of this client do not come back to it.
- `Silence Duration`

  Holds the longest silence. When there is nothing to say, the client asks
  whether the server is still there. It is a minute unless changed.
- `Timeout Duration`

  Holds how long to wait for a connection and for answers about it, 30
  seconds unless changed.

##### Methods

###### `Copy`

Returns another one with the same contents.

```foundation
fn Copy(self) Config
```

#### `ConsumerConfig`

A consumer, which knows what of a stream was worked on. Many clients may
share one.

```foundation
struct ConsumerConfig
```

Fields:

- `Name String`

  Holds the name, without dots and spaces.
- `Subject String`

  Holds the subject of the messages it wants, or nothing for all.
- `Start Start`

  Tells where it starts.
- `Patience Duration`

  Holds how long a client may work on a message before another one gets it.
- `MaxAttempts u64`

  Holds how often a message is given at most, or 0 for no limit.
- `MaxOpen u64`

  Holds how many messages may be in work at once.
- `Idle Duration`

  Holds when the server forgets the consumer that nobody uses, or zero
  for never.

#### `Delivery`

A message out of a stream. It must be confirmed.

```foundation
struct Delivery
```

Fields:

- `Message Message`

  Holds the message.
- `Sequence u64`

  Holds its number in the stream.
- `Attempt u64`

  Counts how often it was given, starting at 1.
- `Left u64`

  Holds how many messages wait behind it.

##### Methods

###### `Copy`

Returns another one with the same contents.

```foundation
fn Copy(self) Delivery
```

#### `Entry`

The value of a key.

```foundation
struct Entry
```

Fields:

- `Value Octets`

  Holds the bytes.
- `Number u64`

  Holds the number of the value, which grows with each change.

#### `Handle`

Asks things from several tasks, which share the connection.

```foundation
struct Handle
```

##### Methods

###### `Again`

Gives a message back, to be given again after some time.

```foundation
fn Again(self, delivery Delivery, after Duration) Task<Result<void, Error>>
```

###### `Bucket`

Returns a store of keys and values that is there already.

```foundation
fn Bucket(self, name String) Bucket
```

###### `ChangeStream`

Changes the settings of a stream.

```foundation
fn ChangeStream(self, config StreamConfig) Task<Result<StreamInfo, Error>>
```

###### `Clone`

Returns another handle to the same client, for another task.

```foundation
fn Clone(self) Handle
```

###### `Done`

Tells that a message was worked on, and waits until the server knows.

```foundation
fn Done(self, delivery Delivery) Task<Result<void, Error>>
```

###### `DropConsumer`

Removes a consumer.

```foundation
fn DropConsumer(self, stream String, name String) Task<Result<void, Error>>
```

###### `DropStream`

Removes a stream with all its messages.

```foundation
fn DropStream(self, name String) Task<Result<void, Error>>
```

###### `Fetch`

Takes messages for a consumer, `count` at most. It waits for the first
ones as long as `patience`, and not at all when that is zero. Confirm
each of them with `Done`.

```foundation
fn Fetch(self, stream String, consumer String, count usize, patience Duration) Task<Result<Vec<Delivery>, Error>>
```

###### `Flush`

Waits until the server has worked on all that was sent before. After it,
nobody can miss a subscription any more.

```foundation
fn Flush(self) Task<Result<void, Error>>
```

###### `MakeBucket`

Makes a store of keys and values, or changes it. It keeps the last value
of each key, for `age` or without end when that is zero.

```foundation
fn MakeBucket(self, name String, age Duration) Task<Result<Bucket, Error>>
```

###### `MakeConsumer`

Makes a consumer of a stream, or changes it.

```foundation
fn MakeConsumer(self, stream String, config ConsumerConfig) Task<Result<void, Error>>
```

###### `MakeStream`

Makes a stream. When there is one with this name and the same settings,
that is fine too.

```foundation
fn MakeStream(self, config StreamConfig) Task<Result<StreamInfo, Error>>
```

###### `Never`

Tells that a message will never be worked on. Nobody gets it again.

```foundation
fn Never(self, delivery Delivery) Task<Result<void, Error>>
```

###### `Publish`

Publishes a message to all who listen to its subject. It is done when
the message was sent; nobody tells whether it has arrived. While the
connection is lost it waits.

```foundation
fn Publish(self, message Message) Task<Result<void, Error>>
```

###### `Purge`

Removes all messages of a stream.

```foundation
fn Purge(self, stream String) Task<Result<void, Error>>
```

###### `Request`

Publishes a message and waits for one answer.

```foundation
fn Request(self, message Message, patience Duration) Task<Result<Message, Error>>
```

###### `Store`

Publishes a message and waits until a stream has it. A stream takes a
message with the same `id` only once within two minutes, so it is safe
to try again; an empty one is no id.

```foundation
fn Store(self, message Message, id String) Task<Result<Stored, Error>>
```

###### `StreamOf`

Tells what a stream holds.

```foundation
fn StreamOf(self, name String) Task<Result<StreamInfo, Error>>
```

###### `Subscribe`

Listens to a subject. `*` stands for one part of it, and a last `>` for
all the rest. Of those with the same `queue`, only one gets each
message; with an empty one, all do. Returns the number of the
subscription, which its messages carry.

```foundation
fn Subscribe(self, subject String, queue String) Task<Result<u64, Error>>
```

###### `Unsubscribe`

Ends a subscription. Messages that are on their way still come.

```foundation
fn Unsubscribe(self, subscription u64) Task<Result<void, Error>>
```

###### `Working`

Asks for more time to work on a message.

```foundation
fn Working(self, delivery Delivery) Task<Result<void, Error>>
```

#### `Header`

A name and a value that go along with a message.

```foundation
struct Header
```

Fields:

- `Name String`

  Holds the name. Several headers may have the same one.
- `Value String`

  Holds the value.

##### Methods

###### `Copy`

Returns another one with the same contents.

```foundation
fn Copy(self) Header
```

#### `Message`

A message to or from the server.

```foundation
struct Message
```

Fields:

- `Subject String`

  Holds the subject, such as `orders.new`.
- `ReplyTo String`

  Holds the subject for answers, or nothing.
- `Headers Vec<Header>`

  Holds the headers.
- `Data Octets`

  Holds the bytes.
- `Subscription u64`

  Holds the number of the subscription that it came by, or 0.

##### Methods

###### `Copy`

Returns another one with the same contents.

```foundation
fn Copy(self) Message
```

###### `Header`

Returns the first header of this name. Capital letters matter.

```foundation
fn Header(self, name String) Option<String>
```

#### `Problem`

What the server says about a stream or a consumer that cannot be.

```foundation
struct Problem
```

Fields:

- `Code u64`

  Holds the code in the manner of HTTP, such as 404.
- `Number u64`

  Holds the number of the problem, such as 10059 for an unknown stream.
- `Message String`

  Holds the message for people.

#### `Running`

The tasks behind a client.

```foundation
struct Running
```

##### Methods

###### `Wait`

Waits until all handles are gone and all was sent.

```foundation
fn Wait($self) Task<void>
```

#### `Stored`

What the server says about a message that a stream has taken.

```foundation
struct Stored
```

Fields:

- `Stream String`

  Holds the name of the stream.
- `Sequence u64`

  Holds the number of the message.
- `IsDuplicate bool`

  Tells that the stream has had a message with the same id before.

#### `StreamConfig`

A stream, which keeps the messages of some subjects.

```foundation
struct StreamConfig
```

Fields:

- `Name String`

  Holds the name, without dots and spaces.
- `Subjects Vec<String>`

  Holds the subjects, which may have wildcards.
- `Retention Retention`

  Tells how long messages stay.
- `IsInMemory bool`

  Tells that messages live in memory and not on a disk.
- `MaxMessages u64`

  Holds how many messages stay at most, or 0 for no limit.
- `MaxBytes u64`

  Holds how many bytes stay at most, or 0 for no limit.
- `MaxPerSubject u64`

  Holds how many messages of each subject stay at most, or 0 for no limit.
- `MaxAge Duration`

  Holds how old messages get, or zero for no limit.
- `RefusesNew bool`

  Tells that a full stream refuses new messages. Otherwise it drops the
  oldest.
- `Copies u64`

  Holds how many servers keep the stream.

#### `StreamInfo`

What a stream holds.

```foundation
struct StreamInfo
```

Fields:

- `Name String`

  Holds the name.
- `Messages u64`

  Holds how many messages there are.
- `Bytes u64`

  Holds how many bytes they take.
- `First u64`

  Holds the number of the first message.
- `Last u64`

  Holds the number of the last message.
- `Consumers u64`

  Holds how many consumers there are.

### Enums

#### `Error`

Why something was not done.

```foundation
enum Error
```

Variants:

- `Refused(reason String)`

  The server has refused it. Holds what it said.
- `Stream(problem Problem)`

  The server has a problem with a stream or a consumer.
- `Nobody`

  Nobody answers questions on this subject.
- `Late`

  No answer has come in time.
- `Network(reason Error)`

  The connection could not be made, or was lost.
- `Protocol`

  The server speaks something else.
- `Unusable(reason String)`

  It cannot be asked so. Holds what is wrong.
- `Gone`

  The client has ended.

#### `Event`

What the client tells its reader.

```foundation
enum Event
```

Variants:

- `Arrived(message Message)`

  Holds a message that belongs to a subscription.
- `Problem(reason String)`

  The server did not like something, such as a subject that this client
  must not use.
- `Lost(reason String)`

  The connection is lost, and the client tries to get it back.
- `Back`

  The connection is there again, and so are the subscriptions. Messages in
  between are gone, unless a stream has kept them.

#### `Retention`

How long a stream keeps its messages, besides its limits.

```foundation
enum Retention
```

Variants:

- `Limits`

  It keeps them until a limit is reached.
- `Interest`

  It keeps them until all consumers have worked on them.
- `Work`

  It keeps them until one consumer has worked on them.

#### `Start`

Which message of a stream comes first.

```foundation
enum Start
```

Variants:

- `First`

  The first that is there.
- `New`

  Only those that come from now on.
- `Last`

  The last one.
- `LastOfEach`

  The last one of each subject.
- `At(sequence u64)`

  The one with this number.

### Functions

#### `At`

Makes settings for a server without TLS.

```foundation
fn At(host String) Config
```

#### `FromAddress`

Reads settings from an address, such as `nats://user:word@host:4222`, or
`tls://token@host` with a token instead of a user.

```foundation
fn FromAddress(address String) Option<Config>
```

#### `NewConsumer`

Makes settings for a consumer that gets all messages, each until it is
confirmed. A client has 30 seconds to do so.

```foundation
fn NewConsumer(name String) ConsumerConfig
```

#### `NewMessage`

Makes a message without headers. Its other fields can be set afterwards.

```foundation
fn NewMessage(subject String, data Octets) Message
```

#### `NewStream`

Makes settings for a stream on a disk, without limits.

```foundation
fn NewStream(name String, subject String) StreamConfig
```

#### `Number`

Returns the number of a problem with a stream, or 0 for other errors.

```foundation
fn Number(error Error) u64
```

#### `Open`

Connects to a server. Later on the client connects again by itself, also to
other servers of the same cluster.

```foundation
fn Open(config Config) Task<Result<Client, Error>>
```

#### `Reason`

Tells why something was not done, for people.

```foundation
fn Reason(error Error) String
```

#### `SecureAt`

Makes settings for a server with TLS, whose certificate is checked.

```foundation
fn SecureAt(host String) Config
```
