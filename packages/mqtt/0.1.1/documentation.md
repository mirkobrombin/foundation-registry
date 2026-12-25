# Foundation API Reference

## Package `mqtt`

### Types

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
  takes them the client stops reading, and the server has to wait.
  Dropping it ends the client.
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

  Holds the port, which is 1883, or 8883 with TLS.
- `Secure Option<Config>`

  Holds the TLS settings, or nothing for a connection without TLS.
- `Client String`

  Names this client. No other client may have the same name. With nothing
  the server finds a name.
- `User String`

  Holds the user, or nothing.
- `Password String`

  Holds the password, or nothing.
- `IsOld bool`

  Speaks MQTT 3.1.1 instead of MQTT 5.
- `Keep Duration`

  Holds how long the server keeps the session after a lost connection,
  with what arrives in the meantime. Zero is for a session that ends with
  its connection. MQTT 3.1.1 knows only zero and without end.
- `KeepAlive Duration`

  Holds the longest silence, 60 seconds unless changed. When there is
  nothing to say, the client asks whether the server is still there. Zero
  is for never.
- `Will Option<Message>`

  Holds what the server publishes when this client is lost.
- `Largest u64`

  Holds the size of the largest message to take, 16 MiB unless changed.
- `Timeout Duration`

  Holds how long to wait for a connection and for the answers of the
  server, 30 seconds unless changed.

##### Methods

###### `Copy`

Returns another one with the same contents.

```foundation
fn Copy(self) Config
```

#### `Handle`

Asks things from several tasks, which share the connection.

```foundation
struct Handle
```

##### Methods

###### `Clone`

Returns another handle to the same client, for another task.

```foundation
fn Clone(self) Handle
```

###### `Publish`

Publishes a message. It is done when the server has the message, or,
for `AtMostOnce`, when it was sent. While the connection is lost it
waits, so stop the task when the message is no use any more.

```foundation
fn Publish(self, message Message) Task<Result<void, Error>>
```

###### `Subscribe`

Subscribes to all topics that belong to a filter. `+` stands for one
level of a topic, and a last `#` for all the rest. `quality` is the best
one that messages may come with.

```foundation
fn Subscribe(self, name String, quality Quality) Task<Result<void, Error>>
```

###### `Unsubscribe`

Ends a subscription. Messages that are on their way still come.

```foundation
fn Unsubscribe(self, name String) Task<Result<void, Error>>
```

#### `Message`

A message to or from the server. What follows after `IsRetained` needs
MQTT 5, and is left out with older servers.

```foundation
struct Message
```

Fields:

- `Topic String`

  Holds the topic, such as `house/kitchen/light`.
- `Data Octets`

  Holds the bytes.
- `Quality Quality`

  Holds how hard to try.
- `IsRetained bool`

  Asks the server to keep the message for those who subscribe later, or
  tells that this one was kept.
- `Type String`

  Holds the type of the contents, such as `application/json`, or nothing.
- `ReplyTo String`

  Holds the topic for answers, or nothing.
- `Key Octets`

  Holds bytes that tell which question an answer belongs to.
- `Expires u64`

  Holds after how many seconds nobody wants the message any more, or 0.
- `Pairs Vec<Pair>`

  Holds more names and values.

##### Methods

###### `Copy`

Returns another one with the same contents.

```foundation
fn Copy(self) Message
```

#### `Pair`

A name and a value that go along with a message.

```foundation
struct Pair
```

Fields:

- `Name String`

  Holds the name. Several pairs may have the same one.
- `Value String`

  Holds the value.

##### Methods

###### `Copy`

Returns another one with the same contents.

```foundation
fn Copy(self) Pair
```

#### `Refusal`

What the server says when it refuses something.

```foundation
struct Refusal
```

Fields:

- `Code u64`

  Holds the number, as in MQTT 5: 128 and more.
- `Message String`

  Says it in words.

#### `Running`

The tasks behind a client.

```foundation
struct Running
```

##### Methods

###### `Wait`

Waits until the client has said goodbye to the server. It does so when
all handles are gone and nobody waits for an answer.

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

- `Refused(refusal Refusal)`

  The server has refused it.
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
- `Lost(reason String)`

  The connection is lost, and the client tries to get it back.
- `Back(isKept bool)`

  The connection is there again, and so are the subscriptions. When the
  session was not kept, messages in between are gone.
- `Dropped(filter String)`

  The server did not give the subscription to this filter back.

#### `Quality`

How hard both sides try to deliver a message.

```foundation
enum Quality
```

Variants:

- `AtMostOnce`

  It may be lost.
- `AtLeastOnce`

  It may arrive twice.
- `ExactlyOnce`

  It arrives once, as long as the session lives.

### Functions

#### `At`

Makes settings for a server without TLS.

```foundation
fn At(host String) Config
```

#### `Fits`

Tells whether a topic belongs to a filter. `+` stands for one level and a
last `#` for all the rest. Useful to share what comes among several tasks.

```foundation
fn Fits(filter String, topic String) bool
```

#### `FromAddress`

Reads settings from an address, such as `mqtt://user:word@host:1883` or
`mqtts://host`.

```foundation
fn FromAddress(address String) Option<Config>
```

#### `NewMessage`

Makes a message that arrives at least once and is not kept. Its other fields
can be set afterwards.

```foundation
fn NewMessage(topic String, data Octets) Message
```

#### `Open`

Connects to a server. Later on the client connects again by itself.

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
