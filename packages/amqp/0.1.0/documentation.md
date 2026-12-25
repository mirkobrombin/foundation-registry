# Foundation API Reference

## Package `amqp`

### Types

#### `Binding`

A bond between a queue and an exchange.

```foundation
struct Binding
```

Fields:

- `Queue String`

  Holds the name of the queue.
- `Exchange String`

  Holds the name of the exchange.
- `Key String`

  Holds the key, whose meaning depends on the exchange.
- `Arguments Vec<Field>`

  Holds the values that an exchange of the kind `Headers` compares.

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
  takes them the client stops reading. Dropping it ends the client.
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

  Holds the port, which is 5672 most of the time, and 5671 with TLS.
- `Secure Option<Config>`

  Holds the TLS settings, or nothing for a connection without TLS.
- `User String`

  Holds the user.
- `Password String`

  Holds the password.
- `Space String`

  Holds the virtual host, a space of its own for queues and exchanges.
- `Name String`

  Holds a name for this client, which the server shows to those who look
  after it.
- `Silence Duration`

  Holds after how long without a word each side may think that the other
  is gone. The server may want less. It is a minute unless changed, and
  counts in whole seconds.
- `Timeout Duration`

  Holds how long to wait for a connection, 30 seconds unless changed.

##### Methods

###### `Copy`

Returns another one with the same contents.

```foundation
fn Copy(self) Config
```

#### `ConsumerConfig`

Who gets messages out of a queue, and how.

```foundation
struct ConsumerConfig
```

Fields:

- `Queue String`

  Holds the name of the queue.
- `Ahead u64`

  Holds how many messages may be in work at once. The server sends no
  more until some of them are done.
- `IsAlone bool`

  Tells that nobody else may take messages out of the queue.
- `IsCareless bool`

  Tells that a message counts as done as soon as it is sent. When the
  program fails, it is lost.
- `Arguments Vec<Field>`

  Holds more settings, such as `x-priority`.

#### `Delivery`

A message for a consumer. It must be confirmed.

```foundation
struct Delivery
```

Fields:

- `Message Message`

  Holds the message.
- `Consumer u64`

  Holds the number of the consumer.
- `IsAgain bool`

  Tells that somebody had it before and did not finish.

##### Methods

###### `Copy`

Returns another one with the same contents.

```foundation
fn Copy(self) Delivery
```

#### `Ending`

Which consumer has ended, and why.

```foundation
struct Ending
```

Fields:

- `Consumer u64`

  Holds the number of the consumer.
- `Reason String`

  Holds the reason, for people.

#### `ExchangeConfig`

An exchange, which gives messages to queues.

```foundation
struct ExchangeConfig
```

Fields:

- `Name String`

  Holds the name.
- `Kind Kind`

  Tells how it chooses the queues.
- `IsKept bool`

  Tells that it is there again when the server starts again.
- `IsPassing bool`

  Tells that it ends with its last queue.
- `IsInner bool`

  Tells that programs cannot publish to it, but other exchanges can.
- `Arguments Vec<Field>`

  Holds more settings, such as `alternate-exchange`.

#### `Field`

A name and a value.

```foundation
struct Field
```

Fields:

- `Name String`

  Holds the name, up to 255 bytes.
- `Value Value`

  Holds the value.

##### Methods

###### `Copy`

Returns another one with the same contents.

```foundation
fn Copy(self) Field
```

#### `Handle`

Asks things from several tasks, which share the connection.

```foundation
struct Handle
```

##### Methods

###### `Again`

Gives a message back to its queue, for the next consumer.

```foundation
fn Again(self, delivery Delivery) Task<Result<void, Error>>
```

###### `Bind`

Lets an exchange give messages to a queue.

```foundation
fn Bind(self, binding Binding) Task<Result<u64, Error>>
```

###### `Cancel`

Ends a consumer. The messages that it has can still be confirmed.

```foundation
fn Cancel(self, consumer u64) Task<Result<void, Error>>
```

###### `Clone`

Returns another handle to the same client, for another task.

```foundation
fn Clone(self) Handle
```

###### `Consume`

Asks for the messages of a queue, which come as events. Returns the
number of the consumer, which its messages carry.

```foundation
fn Consume(self, config ConsumerConfig) Task<Result<u64, Error>>
```

###### `Done`

Tells that a message was worked on, so that the queue forgets it.

```foundation
fn Done(self, delivery Delivery) Task<Result<void, Error>>
```

###### `DropExchange`

Removes an exchange.

```foundation
fn DropExchange(self, name String) Task<Result<u64, Error>>
```

###### `DropQueue`

Removes a queue with its messages. Tells how many there were.

```foundation
fn DropQueue(self, name String) Task<Result<u64, Error>>
```

###### `MakeExchange`

Makes an exchange. When there is one with this name and the same
settings, that is fine too.

```foundation
fn MakeExchange(self, config ExchangeConfig) Task<Result<u64, Error>>
```

###### `MakeQueue`

Makes a queue. When there is one with this name and the same settings,
that is fine too.

```foundation
fn MakeQueue(self, config QueueConfig) Task<Result<QueueInfo, Error>>
```

###### `Never`

Tells that a message cannot be worked on. The queue drops it, or gives
it to the exchange for such messages if it has one.

```foundation
fn Never(self, delivery Delivery) Task<Result<void, Error>>
```

###### `Publish`

Publishes a message. It is done when the server has taken it, which for
a kept message in a kept queue means that it is on the disk.

```foundation
fn Publish(self, message Message) Task<Result<void, Error>>
```

###### `Purge`

Removes the messages that wait in a queue. Tells how many there were.

```foundation
fn Purge(self, queue String) Task<Result<u64, Error>>
```

###### `QueueOf`

Tells what a queue holds.

```foundation
fn QueueOf(self, name String) Task<Result<QueueInfo, Error>>
```

###### `Unbind`

Ends what `Bind` has begun.

```foundation
fn Unbind(self, binding Binding) Task<Result<u64, Error>>
```

#### `Message`

A message to or from the server.

```foundation
struct Message
```

Fields:

- `Exchange String`

  Holds the exchange that gives it to the queues. The one without a name
  gives it to the queue that has the key as its name.
- `Key String`

  Holds the key by which the exchange chooses the queues.
- `MustArrive bool`

  Tells that `Publish` fails with `Unrouted` when no queue takes it.
- `Data Octets`

  Holds the bytes.
- `IsKept bool`

  Tells that a lasting queue keeps it when the server starts again.
- `Type String`

  Holds what the bytes are, such as `application/json`, or nothing.
- `Encoding String`

  Holds how the bytes are packed, such as `gzip`, or nothing.
- `Headers Vec<Field>`

  Holds names and values of the program.
- `Priority u64`

  Holds how urgent it is, for queues that look at it.
- `Token String`

  Holds a sign that an answer repeats, or nothing.
- `ReplyTo String`

  Holds the queue for answers, or nothing.
- `Expires Duration`

  Holds after how long the queue drops it, or zero for never. It counts in
  thousandths of a second.
- `Id String`

  Holds an id, or nothing.
- `Time u64`

  Holds when it was made, in seconds since the start of 1970, or 0.
- `Kind String`

  Holds what kind of message it is, or nothing.
- `User String`

  Holds the user who sent it. The server checks it, unless it is empty.
- `Program String`

  Holds the name of the program that sent it, or nothing.

##### Methods

###### `Copy`

Returns another one with the same contents.

```foundation
fn Copy(self) Message
```

#### `QueueConfig`

A queue, which holds messages until somebody has worked on them.

```foundation
struct QueueConfig
```

Fields:

- `Name String`

  Holds the name. When it is empty, the client makes one.
- `IsKept bool`

  Tells that the queue is there again when the server starts again.
- `IsOwn bool`

  Tells that only this client uses the queue. It ends with the
  connection, and comes back empty with the next one.
- `IsPassing bool`

  Tells that the queue ends with its last consumer.
- `Arguments Vec<Field>`

  Holds more settings, such as `x-message-ttl`.

#### `QueueInfo`

What a queue holds.

```foundation
struct QueueInfo
```

Fields:

- `Name String`

  Holds the name.
- `Messages u64`

  Holds how many messages wait for a consumer.
- `Consumers u64`

  Holds how many consumers there are.

#### `Running`

The tasks behind a client.

```foundation
struct Running
```

##### Methods

###### `Wait`

Waits until all handles are gone and the server knows all that was
confirmed.

```foundation
fn Wait($self) Task<void>
```

### Enums

#### `Error`

Why something was not done.

```foundation
enum Error
```

Variants:

- `Refused(reason String)`

  The server has refused it. Holds what it said.
- `Unrouted`

  No queue takes the message, and it must arrive.
- `Old`

  The connection was lost since the message came, so it went back to its
  queue and will come again.
- `Network(reason Error)`

  The connection could not be made, or was lost. After `Publish` nobody
  knows whether the message has arrived.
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

- `Arrived(delivery Delivery)`

  Holds a message for a consumer.
- `Ended(ending Ending)`

  A consumer gets no more messages, because its queue is gone or the
  server did not like something.
- `Problem(reason String)`

  Something that was there before could not be made again after a new
  connection.
- `Lost(reason String)`

  The connection is lost, and the client tries to get it back. All
  messages that were not done go back to their queues.
- `Back`

  The connection is there again. The queues, the exchanges and the
  consumers that this client has made come back too.

#### `Kind`

How an exchange chooses the queues for a message.

```foundation
enum Kind
```

Variants:

- `Direct`

  It takes the queues that are bound with the key of the message.
- `Fanout`

  It takes all queues.
- `Topic`

  It takes the queues whose key fits. There `*` stands for one part
  between dots, and `#` for any number of them.
- `Headers`

  It takes the queues whose arguments fit the headers.
- `Other(name String)`

  A kind that a plugin of the server has.

#### `Value`

A value in the headers of a message, or among the arguments of a queue.

```foundation
enum Value
```

Variants:

- `Nothing`

  There is no value.
- `Flag(value bool)`

  Holds yes or no.
- `Integer(value i64)`

  Holds a whole number.
- `Real(value f64)`

  Holds a number with a fraction.
- `Words(value String)`

  Holds words.
- `Data(value Octets)`

  Holds bytes.
- `Time(value u64)`

  Holds seconds since the start of 1970.
- `List(values Vec<Value>)`

  Holds several values.
- `Table(fields Vec<Field>)`

  Holds values with names.

### Functions

#### `At`

Makes settings for a server without TLS, with the user `guest` that a new
server knows.

```foundation
fn At(host String) Config
```

#### `CopyValue`

Returns another value with the same contents.

```foundation
fn CopyValue(value Value) Value
```

#### `FromAddress`

Reads settings from an address, such as `amqp://user:word@host:5672/space`,
or `amqps://` with TLS. Without a space it is `/`.

```foundation
fn FromAddress(address String) Option<Config>
```

#### `Lookup`

Returns the value with a name out of a list of them.

```foundation
fn Lookup(fields Vec<Field>, name String) Option<Value>
```

#### `NewBinding`

Makes a bond between a queue and an exchange.

```foundation
fn NewBinding(queue String, exchange String, key String) Binding
```

#### `NewConsumer`

Makes settings for a consumer that confirms each message, with up to 20 in
work.

```foundation
fn NewConsumer(queue String) ConsumerConfig
```

#### `NewExchange`

Makes settings for an exchange that is kept.

```foundation
fn NewExchange(name String, kind Kind) ExchangeConfig
```

#### `NewMessage`

Makes a message for an exchange, which is kept. Its other fields can be set
afterwards.

```foundation
fn NewMessage(exchange String, key String, data Octets) Message
```

#### `NewQueue`

Makes settings for a queue that is kept.

```foundation
fn NewQueue(name String) QueueConfig
```

#### `Open`

Connects to a server. Later on the client connects again by itself.

```foundation
fn Open(config Config) Task<Result<Client, Error>>
```

#### `OwnQueue`

Makes settings for a queue of this client alone, with a name that the client
makes.

```foundation
fn OwnQueue() QueueConfig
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

#### `ToQueue`

Makes a message for one queue, which must be there.

```foundation
fn ToQueue(queue String, data Octets) Message
```
