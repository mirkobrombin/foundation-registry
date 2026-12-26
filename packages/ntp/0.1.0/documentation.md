# Foundation API Reference

## Package `ntp`

### Types

#### `Clock`

The right time, which goes on after it was read. It follows the steady
clock of the machine, so nobody changes it by setting the other one.

```foundation
struct Clock
```

Fields:

- `Server String`

  Holds the server that it comes from.
- `Stratum u64`

  Holds how many steps the server is away from the best clocks, which
  have the number 1.
- `Delay u64`

  Holds how many nanoseconds the way there and back took.
- `Doubt u64`

  Holds by how many nanoseconds the time may be off. A steady clock that
  goes wrong adds a little to it with each second.
- `Leap u64`

  Holds 1 when the last minute of this day has 61 seconds, 2 when it has
  59, and else 0.

##### Methods

###### `Copy`

Returns another one with the same contents.

```foundation
fn Copy(self) Clock
```

###### `Now`

Returns the time in nanoseconds since 1970.

```foundation
fn Now(self) u64
```

###### `Unix`

Returns the time in seconds since 1970.

```foundation
fn Unix(self) u64
```

#### `Config`

Whom to ask for the time, and how.

```foundation
struct Config
```

Fields:

- `Servers Vec<String>`

  Holds the names or addresses of the servers.
- `Port u64`

  Holds the port, which is 123.
- `Patience Duration`

  Holds how long to wait for each answer.
- `Samples u64`

  Holds how often to ask each server. The quickest answer counts, for it
  is the surest.

##### Methods

###### `Read`

Asks all servers at once. With more than one, most of them must agree,
so three find out when one is wrong. Those that do not answer do not
count.

```foundation
fn Read(self) Task<Result<Clock, Error>>
```

### Enums

#### `Error`

Tells why there is no time.

```foundation
enum Error
```

Variants:

- `NoServer`

  No server is set.
- `Unknown`

  The name of the server is not known.
- `Silent`

  No answer came in time.
- `Network`

  The network failed.
- `Useless`

  The server does not know the time itself, or says what cannot be.
- `Refused(code String)`

  The server does not want to be asked, with its code: `RATE` when it was
  asked too often, and `DENY` when it should not be asked again.
- `Disagreed`

  The servers do not agree, so nobody knows which of them is right.

### Functions

#### `From`

Returns the settings for some servers, with four questions to each and five
seconds for each answer.

```foundation
fn From(servers [String]) Config
```

#### `Reason`

Returns an error in words.

```foundation
fn Reason(error Error) String
```
