# Foundation API Reference

## Package `kafka`

### Types

#### `Batch`

Records of one partition that came for a group.

```foundation
struct Batch
```

Fields:

- `Topic String`

  Holds the topic.
- `Partition u64`

  Holds the partition.
- `Records Vec<Record>`

  Holds the records in order. There is at least one.
- `Behind i64`

  Counts the records that come after these for now.

#### `Client`

A client of one cluster. It connects to each broker when there is something
to ask, and again when a connection was lost.

```foundation
struct Client
```

Fields:

- `Handle Handle`

  Works with the brokers. Give other tasks a clone of it.

##### Methods

###### `Close`

Ends the client when what was sent has arrived. Other tasks cannot use
their handles any more.

```foundation
fn Close($self) Task<void>
```

#### `Config`

Which brokers to use, and how.

```foundation
struct Config
```

Fields:

- `Brokers Vec<String>`

  Holds brokers to start with, such as `localhost:9092`. The others are
  found through them.
- `Name String`

  Holds the name that the brokers write into their logs.
- `Login Option<Identity>`

  Holds the name and the password, or nothing.
- `Secure Option<Config>`

  Holds the settings of TLS, when it is wanted. The name in them is
  replaced by that of each broker.
- `Timeout Duration`

  Holds how long connecting, and each answer, may take.
- `Packing Packing`

  Holds how records are packed before they are sent.

##### Methods

###### `AddBroker`

Adds a broker to start with.

```foundation
fn AddBroker(&self, address String) void
```

###### `Copy`

Returns the same settings once more.

```foundation
fn Copy(self) Config
```

#### `Group`

Reads topics together with the other members of a group.

```foundation
struct Group
```

Fields:

- `Events Receiver<Event>`

  Gives records and troubles. When nobody takes them, no more are read.
- `Member Member`

  Says how far the group has come. Give other tasks a clone of it.
- `Running Task<void>`

  Holds the task that is in the group. It ends when this is dropped.

#### `Handle`

Works with the brokers for several tasks.

```foundation
struct Handle
```

##### Methods

###### `Clone`

Returns another handle to the same client, for another task.

```foundation
fn Clone(self) Handle
```

###### `CreateTopic`

Makes a topic. Each partition is kept by as many brokers as there are
copies.

```foundation
fn CreateTopic(self, name String, partitions u64, copies u64) Task<Result<void, Error>>
```

###### `CreateTopicWith`

Makes a topic with settings of its own.

```foundation
fn CreateTopicWith(self, name String, partitions u64, copies u64, settings Vec<Setting>) Task<Result<void, Error>>
```

###### `DeleteTopic`

Removes a topic with all that it holds.

```foundation
fn DeleteTopic(self, name String) Task<Result<void, Error>>
```

###### `Fetch`

Returns the records of a partition from an offset on. When there are
none it waits for some as long as given.

```foundation
fn Fetch(self, topic String, partition u64, offset i64, patience Duration) Task<Result<Piece, Error>>
```

###### `Offset`

Returns the offset to read a partition from.

```foundation
fn Offset(self, topic String, partition u64, from From) Task<Result<i64, Error>>
```

###### `Send`

Sends a record and waits until all brokers that keep it have it. Records
of several tasks go out together. To keep the order of two records, wait
for the first one or use `SendAll`.

```foundation
fn Send(self, $message Message) Task<Result<Place, Error>>
```

###### `SendAll`

Sends records at once. Those for the same partition keep their order.
Returns where each one is. After an error some may be there and some
not.

```foundation
fn SendAll(self, $messages Vec<Message>) Task<Result<Vec<Place>, Error>>
```

###### `Topics`

Returns all topics that the user may see.

```foundation
fn Topics(self) Task<Result<Vec<Topic>, Error>>
```

#### `Header`

A name and a value that go with a record.

```foundation
struct Header
```

Fields:

- `Name String`

  Holds the name.
- `Value Octets`

  Holds the value.

##### Methods

###### `Copy`

Returns another one with the same contents.

```foundation
fn Copy(self) Header
```

#### `Member`

Says how far a group has come.

```foundation
struct Member
```

##### Methods

###### `Clone`

Returns another one for the same group, for another task.

```foundation
fn Clone(self) Member
```

###### `Commit`

Tells the group that the work on a batch, and on all before it of the
same partition, is done. Whoever reads the partition next goes on after
it. It fails with code 22 when the partition went to another member in
the meantime, who then gets the records too.

```foundation
fn Commit(self, batch Batch) Task<Result<void, Error>>
```

###### `Leave`

Leaves the group, so that others take over at once. No more events
come.

```foundation
fn Leave(self) Task<Result<void, Error>>
```

#### `Message`

A record to send.

```foundation
struct Message
```

Fields:

- `Topic String`

  Holds the topic.
- `Partition Option<u64>`

  Holds the partition, or nothing to choose it by the key. Records with
  the same key go to the same one, and there they keep their order.
- `Key Option<Octets>`

  Holds the key, or nothing.
- `Value Option<Octets>`

  Holds the value. A record with a key and without a value removes what
  the key had in topics that keep only the last ones.
- `Headers Vec<Header>`

  Holds names and values that go with it.
- `Time i64`

  Holds the time in thousandths of a second since 1970, or zero for now.

##### Methods

###### `AddHeader`

Adds a name and a value.

```foundation
fn AddHeader(&self, name String, value String) void
```

###### `Copy`

Returns another one with the same contents.

```foundation
fn Copy(self) Message
```

#### `Piece`

Records of one partition.

```foundation
struct Piece
```

Fields:

- `Records Vec<Record>`

  Holds the records in order. There may be none.
- `Next i64`

  Holds the offset to go on from.
- `End i64`

  Holds the offset after the last record of the partition. The distance to
  `Next` tells how far behind a reader is.

#### `Place`

Where a record is.

```foundation
struct Place
```

Fields:

- `Partition u64`

  Holds the partition.
- `Offset i64`

  Holds the offset, or -1 when the broker had the record already and does
  not say where.

#### `Record`

A record that a topic holds.

```foundation
struct Record
```

Fields:

- `Topic String`

  Holds the topic.
- `Partition u64`

  Holds the partition.
- `Offset i64`

  Holds the place in the partition. Later records have higher ones, but
  some may be left out.
- `Time i64`

  Holds the time in thousandths of a second since 1970.
- `Key Option<Octets>`

  Holds the key, or nothing.
- `Value Option<Octets>`

  Holds the value, or nothing.
- `Headers Vec<Header>`

  Holds names and values that came with it.

##### Methods

###### `Copy`

Returns another one with the same contents.

```foundation
fn Copy(self) Record
```

###### `Header`

Returns the first header with a name.

```foundation
fn Header(self, name String) Option<Octets>
```

###### `KeyText`

Returns the key as text, or nothing when it is none.

```foundation
fn KeyText(self) Option<String>
```

###### `Text`

Returns the value as text, or nothing when it is none.

```foundation
fn Text(self) Option<String>
```

#### `Refusal`

What a broker says when it does not do something.

```foundation
struct Refusal
```

Fields:

- `Code i64`

  Holds the number that Kafka gives to the reason, such as 3 for a topic
  that is not there.
- `Reason String`

  Holds the reason for people.

#### `Rules`

How to read topics together with others.

```foundation
struct Rules
```

Fields:

- `Name String`

  Holds the name of the group. Each record goes to one of its members.
- `Topics Vec<String>`

  Holds the topics to read.
- `From From`

  Tells where to start in a partition for which the group has committed
  nothing yet.
- `Silence Duration`

  Holds how long a member may be silent until the others take over its
  partitions. Brokers allow from 6 seconds to 30 minutes.

#### `Setting`

A setting of a topic, such as `retention.ms`.

```foundation
struct Setting
```

Fields:

- `Name String`

  Holds the name.
- `Value String`

  Holds the value.

#### `Topic`

A topic, and how many partitions it has.

```foundation
struct Topic
```

Fields:

- `Name String`

  Holds the name.
- `Partitions u64`

  Counts the partitions.
- `IsInternal bool`

  Tells that Kafka itself keeps things there.

### Enums

#### `Error`

Tells why something did not work.

```foundation
enum Error
```

Variants:

- `Refused(refusal Refusal)`

  A broker does not do it.
- `Network(reason Error)`

  The connection failed. It may have been done or not.
- `Protocol(reason String)`

  What came is not what a broker says.
- `Unusable(reason String)`

  The settings cannot work, for the reason given.
- `Gone`

  The client is gone.

#### `Event`

What a group brings.

```foundation
enum Event
```

Variants:

- `Records(batch Batch)`

  Holds records to work on. Commit the batch when that is done.
- `Trouble(error Error)`

  Something does not work. The group keeps trying.

#### `From`

A place to read a partition from.

```foundation
enum From
```

Variants:

- `Oldest`

  The oldest record that is still there.
- `Newest`

  Only what comes from now on.
- `Time(moment i64)`

  The first record of a time or later, in thousandths of a second since
  1970.

#### `Packing`

Tells how records are packed.

```foundation
enum Packing
```

Variants:

- `None`

  Not at all.
- `Gzip`

  With gzip, which old programs know.
- `Snappy`

  With Snappy, which is fast and saves little.
- `LZ4`

  With LZ4, which is fast too.
- `Zstd`

  With Zstandard, which saves the most.

### Functions

#### `At`

Returns settings for one broker, such as `localhost:9092`, without a
password.

```foundation
fn At(address String) Config
```

#### `Code`

Returns the number of a refusal, or zero for other errors.

```foundation
fn Code(error Error) i64
```

#### `Compacted`

Settings with which a topic keeps only the last record of each key.

```foundation
fn Compacted() Vec<Setting>
```

#### `Data`

Makes a record out of bytes.

```foundation
fn Data(topic String, key Octets, value Octets) Message
```

#### `GroupFor`

Returns rules for a group that starts with the oldest records.

```foundation
fn GroupFor(name String, topic String) Rules
```

#### `Join`

Joins a group. It stays in it through lost connections until `Leave`, or
until it is dropped.

```foundation
fn Join($config Config, $rules Rules) Group
```

#### `Open`

Makes a client. Dropping it ends all of its connections.

```foundation
fn Open($config Config) own Client
```

#### `Reason`

Returns an error in words.

```foundation
fn Reason(error Error) String
```

#### `Text`

Makes a record out of texts. An empty key is none.

```foundation
fn Text(topic String, key String, value String) Message
```
