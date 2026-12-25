# Foundation API Reference

## Package `keeper`

### Types

#### `Due`

An answer, and who waits for it.

```foundation
struct Due<A>
```

Fields:

- `Reply Sender<A>`

  Holds who waits. Its channel must have room for the answer.
- `Answer A`

  Holds the answer.

#### `Fresh`

A new connection, and what the other side has said.

```foundation
struct Fresh<W>
```

Fields:

- `Line own Stream`

  Holds the connection.
- `Word W`

  Holds what the other side has said.

#### `Kept`

A connection that is kept.

```foundation
struct Kept<J, E>
```

Fields:

- `Jobs Sender<J>`

  Takes jobs. Give other tasks a clone of it. The connection ends when all
  clones are gone, so whoever waits for an answer should hold one.
- `Events Receiver<E>`

  Gives the events, in order. When nobody takes them, nothing more is read
  and the other side has to wait. Dropping it ends the connection.
- `Running own Running`

  Holds the tasks behind it. Keep it as long as you need them.

#### `Running`

The tasks behind a connection.

```foundation
struct Running
```

##### Methods

###### `Wait`

Waits until all jobs are gone and the other side was told goodbye.
Events that nobody has taken by then are dropped.

```foundation
fn Wait($self) Task<void>
```

#### `Terms`

How a connection is kept.

```foundation
struct Terms
```

Fields:

- `Silence Duration`

  Holds the longest silence of either side, or zero for any.
- `Patience Duration`

  Holds how long to wait for an answer to `Ask`.
- `Room usize`

  Holds how many events from the other side may wait for the reader.

#### `Verdict`

What to do after a lost connection.

```foundation
struct Verdict<E>
```

Fields:

- `Event E`

  Holds what the reader is told.
- `IsLast bool`

  Tells to give up instead of connecting again.

### Enums

#### `Loss`

Why a connection is lost.

```foundation
enum Loss
```

Variants:

- `Line(reason Error)`

  The connection itself has failed or was silent for too long.
- `Talk(reason String)`

  `Read` found that it cannot go on. Holds what it said.

### Contracts

#### `Talk`

What a protocol does with a connection that is kept for it. It holds all it
knows, and never waits: bytes for the other side go into `out`, and events
and answers stay in it until they are asked for.

`J` is a job that somebody asks for, `E` an event for the reader, `A` an
answer for somebody who waits, and `W` what the other side says when a
connection starts.

```foundation
contract Talk<J, E, A, W>
```

Methods:

##### `Answer`

Gives the next answer for somebody who waits.

```foundation
fn Answer(&self) Option<Due<A>>
```

##### `Ask`

Asks the other side whether it is still there. Any bytes count as an
answer.

```foundation
fn Ask(&self, &out Octets) void
```

##### `Connect`

Connects again, and goes through all that comes before the first job.

```foundation
fn Connect(self) Task<Result<Fresh<W>, String>>
```

##### `Event`

Gives the next event for the reader.

```foundation
fn Event(&self) Option<E>
```

##### `IsBusy`

Tells that somebody waits for an answer of the other side. Then reading
goes on even without room for events, for it may be the reader who
waits. The events that are too many stay here until they are asked for.

```foundation
fn IsBusy(self) bool
```

##### `Leave`

Says goodbye, when nobody needs the connection any more. The other side
then ends the connection, and has five seconds to do so. Without a
goodbye the connection ends at once.

```foundation
fn Leave(&self, &out Octets) void
```

##### `Lost`

Tells that the connection is lost. Returns what to do.

```foundation
fn Lost(&self, loss Loss) Verdict<E>
```

##### `Read`

Takes in what has come, as long as it is whole and no more than `room`
events wait here. Returns why the connection cannot go on, or nothing.

```foundation
fn Read(&self, &line Stream, room usize, &out Octets) Option<String>
```

##### `Resume`

Goes on with a new connection. Returns the event that tells it.

```foundation
fn Resume(&self, $word W, &out Octets) E
```

##### `Start`

Starts a job.

```foundation
fn Start(&self, $job J, &out Octets) void
```

##### `Terms`

Returns how the connection shall be kept. It may change.

```foundation
fn Terms(self) Terms
```

##### `Written`

Tells that all bytes so far were written, or why they were not.

```foundation
fn Written(&self, fault Option<Error>) void
```

### Functions

#### `Keep`

Keeps a connection for a protocol. `hello` holds bytes to send first.

```foundation
fn Keep<S transferable Talk<J, E, A, W>, J transferable, E transferable, A transferable, W transferable>($talk S, $line own Stream, $hello Octets) Kept<J, E>
```

#### `Reason`

Tells why a connection is lost, for people.

```foundation
fn Reason(loss Loss) String
```
