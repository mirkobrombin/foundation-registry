# Foundation API Reference

## Package `smtp`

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
- `Identity Option<Identity>`

  Holds who logs in, or nothing for servers that do not ask.
- `Name String`

  Holds the name of this machine, as the server shall know it.
- `Timeout Duration`

  Holds how long each step may take.
- `Patience Duration`

  Holds how long the server may take to accept a whole message.

##### Methods

###### `Copy`

Returns the same settings once more.

```foundation
fn Copy(self) Config
```

#### `Delivery`

What came of a message, and the session to go on with.

```foundation
struct Delivery
```

Fields:

- `Session own Session`

  Holds the session for the next message.
- `Outcome Result<Report, Error>`

  Holds a report, or why the server did not take the message.

#### `Refusal`

Somebody who does not get a message.

```foundation
struct Refusal
```

Fields:

- `Mail String`

  Holds the address.
- `Reply Reply`

  Holds what the server says about it.

##### Methods

###### `Copy`

Returns another one with the same contents.

```foundation
fn Copy(self) Refusal
```

#### `Reply`

What a server answers.

```foundation
struct Reply
```

Fields:

- `Code u64`

  Holds the number. From 400 on it is a refusal: below 500 it may work
  later, else it will not.
- `Status String`

  Holds the finer number, such as `5.1.1`, or nothing.
- `Text String`

  Holds the words. There may be several lines.

##### Methods

###### `Copy`

Returns another one with the same contents.

```foundation
fn Copy(self) Reply
```

###### `IsForNow`

Tells that the server refuses, but that it may work later.

```foundation
fn IsForNow(self) bool
```

#### `Report`

What became of a message that the server took.

```foundation
struct Report
```

Fields:

- `Reply Reply`

  Holds what the server said. Many name the message in it.
- `Refused Vec<Refusal>`

  Holds those who do not get it although others do.

#### `Session`

A connection to a server that has let the client in. Every step takes the
session and gives it back when the connection still works.

```foundation
struct Session
```

##### Methods

###### `Close`

Says goodbye and ends the connection.

```foundation
fn Close($self) Task<void>
```

###### `IsSecure`

Tells whether TLS protects the connection.

```foundation
fn IsSecure(self) bool
```

###### `Limit`

Returns the most bytes that a message may have, or 0 when the server
does not say.

```foundation
fn Limit(self) u64
```

###### `Send`

Sends a letter to all its recipients.

```foundation
fn Send($self, letter Letter) Task<Result<own Delivery, Error>>
```

###### `SendRaw`

Sends a message that is written already. `from` may be empty for reports
about mail that did not arrive, so that nobody reports about them.

```foundation
fn SendRaw($self, from String, to Vec<String>, data Octets) Task<Result<own Delivery, Error>>
```

### Enums

#### `Error`

Why something did not work.

```foundation
enum Error
```

Variants:

- `Refused(reply Reply)`

  The server refused the message, or all who should get it.
- `Network(reason Error)`

  The connection failed. When this happens at the end of a message, the
  server may have taken it or not.
- `Login(reason String)`

  The server does not let the client in, for the reason given.
- `Unprotected`

  The server cannot protect the connection.
- `Protocol`

  What came is not what a server of this kind says.
- `Unusable(reason String)`

  The message cannot be sent, for the reason given.

#### `Protection`

How the connection to the server is protected.

```foundation
enum Protection
```

Variants:

- `Direct`

  TLS starts right away, most often on port 465.
- `Upgrade`

  The connection starts in the clear and must change to TLS before
  anything else, most often on port 587. A server that cannot is refused.
- `Attempt`

  Like `Upgrade`, but goes on in the clear when the server cannot. Servers
  that pass mail to each other on port 25 do this. Somebody in between can
  prevent TLS.
- `None`

  There is no TLS. This is for servers on the same machine.

### Functions

#### `At`

Returns the settings for a server where mail is handed in: port 587, with
TLS and the usual checks.

```foundation
fn At(host String) Config
```

#### `Open`

Connects to a server, protects the connection and logs in.

```foundation
fn Open($config Config) Task<Result<own Session, Error>>
```

#### `PlainAt`

Returns the settings for a server without TLS, on port 25.

```foundation
fn PlainAt(host String) Config
```

#### `Reason`

Returns an error in words.

```foundation
fn Reason(error Error) String
```

#### `SecureAt`

Returns the settings for a server with TLS from the start, on port 465.

```foundation
fn SecureAt(host String) Config
```

#### `Send`

Connects, sends one letter and ends the connection.

```foundation
fn Send($config Config, letter Letter) Task<Result<Report, Error>>
```
