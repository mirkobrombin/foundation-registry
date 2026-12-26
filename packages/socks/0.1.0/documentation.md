# Foundation API Reference

## Package `socks`

### Types

#### `Guests`

Who may use a proxy.

```foundation
struct Guests
```

Fields:

- `Passwords Map<String>`

  Holds the password of every name. Without any, everybody may come in.

#### `Place`

Where a connection goes to or comes from.

```foundation
struct Place
```

Fields:

- `Host String`

  Holds a name or an address.
- `Port u64`

  Holds the port.

##### Methods

###### `Copy`

Returns another one with the same contents.

```foundation
fn Copy(self) Place
```

#### `Proxy`

A proxy that speaks SOCKS, version 5.

```foundation
struct Proxy
```

Fields:

- `Host String`

  Holds the name or the address of the proxy.
- `Port u64`

  Holds its port, which is mostly 1080.
- `User String`

  Holds the name to log in with, or nothing.
- `Password String`

  Holds the password. It goes over the network as it is, so use one only
  with a proxy on this machine or on a way that is safe.
- `Timeout Duration`

  Holds how long each step may take.

##### Methods

###### `Copy`

Returns another one with the same contents.

```foundation
fn Copy(self) Proxy
```

###### `Dial`

Connects to a host through the proxy. The stream that comes back leads
to the host, and can start TLS with it.

```foundation
fn Dial(self, host String, port u64) Task<Result<own Stream, Error>>
```

#### `Request`

Somebody who wants to be connected.

```foundation
struct Request
```

Fields:

- `Place Place`

  Holds where to.
- `User String`

  Holds the name that the client logged in with, or nothing.

##### Methods

###### `Allow`

Tells the client that the connection stands, and returns the stream to
it. What comes from there now is for the host.

```foundation
fn Allow($self) Task<Result<own Stream, Error>>
```

###### `Refuse`

Tells the client why not, and ends the connection.

```foundation
fn Refuse($self, $reason Refusal) Task<void>
```

### Enums

#### `Error`

Tells why there is no way through a proxy.

```foundation
enum Error
```

Variants:

- `BadHost`

  The host cannot be named, for it has more than 255 bytes or none.
- `Login`

  The proxy wants another way to log in, or does not know who asks.
- `Refused(reason Refusal)`

  The proxy refuses, for the reason given.
- `Protocol`

  The other side speaks something else.
- `Network(reason Error)`

  The network failed.

#### `Refusal`

Tells why a proxy refuses.

```foundation
enum Refusal
```

Variants:

- `Failure`

  The proxy failed itself.
- `Forbidden`

  Its rules do not allow the connection.
- `NoNetwork`

  No way leads to the network.
- `NoHost`

  No way leads to the host, or its name is not known.
- `Closed`

  The host refuses the connection.
- `Late`

  It took too long.
- `Command`

  The proxy cannot do what was asked.
- `Address`

  The proxy does not know this kind of address.

### Functions

#### `Accept`

Takes a client that has just connected, lets it in and reads where it wants
to go. Then connect to that place, and allow or refuse the request.

```foundation
fn Accept($line own Stream, $guests Guests) Task<Result<own Request, Error>>
```

#### `Anybody`

Returns guests without names: everybody may come in.

```foundation
fn Anybody() Guests
```

#### `At`

Returns a proxy that lets everybody in, with half a minute for each step.

```foundation
fn At(host String, port u64) Proxy
```

#### `Reason`

Returns an error in words.

```foundation
fn Reason(error Error) String
```
