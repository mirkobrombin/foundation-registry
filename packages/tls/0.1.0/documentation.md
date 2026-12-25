# Foundation API Reference

## Package `tls`

### Types

#### `Config`

How one side of a connection behaves.

```foundation
struct Config
```

Fields:

- `ServerName String`

  Holds the name or the address that the certificate of the server must
  have. A server leaves it empty.
- `Protocols Vec<String>`

  Holds the protocols that may be spoken, the best one first, such as `h2`.
- `Roots String`

  Holds the certificates that are trusted, as PEM. When it is empty a
  client trusts those of the system, and a server asks for none.
- `Certificate String`

  Holds the own certificate and those between it and a root, as PEM.
- `Key String`

  Holds the private key of the own certificate, as PEM.
- `IsUnchecked bool`

  Whether a client takes any certificate. Then anybody in between can read
  and change everything, so this is only for tests.

##### Methods

###### `Copy`

Returns the same settings once more.

```foundation
fn Copy(self) Config
```

#### `Session`

One side of a connection. It never touches the network: give `Receive` what
comes from there, and send what `Output` returns.

```foundation
struct Session
```

##### Methods

###### `Cipher`

Returns the name of the cipher.

```foundation
fn Cipher(self) String
```

###### `Close`

Tells the other side that nothing more comes. Send what `Output` has.

```foundation
fn Close(&self) void
```

###### `Input`

Returns what the other side has said since the last time.

```foundation
fn Input(&self) Octets
```

###### `IsClosed`

Tells whether the other side said that nothing more comes. A connection
that ends without this may have been cut by somebody in between.

```foundation
fn IsClosed(self) bool
```

###### `IsReady`

Tells whether the handshake is done, and the other side is who it should
be.

```foundation
fn IsReady(self) bool
```

###### `Output`

Returns the bytes that must go to the network, and forgets them.

```foundation
fn Output(&self) Octets
```

###### `PeerCertificate`

Returns the certificate of the other side in DER, or nothing.

```foundation
fn PeerCertificate(self) Octets
```

###### `Protocol`

Returns the protocol that both sides chose, or nothing.

```foundation
fn Protocol(self) String
```

###### `Receive`

Takes bytes from the network. Afterwards there may be something in
`Output` and in `Input`. An error ends the session: send what `Output`
still has, which tells the other side, and close the connection.

```foundation
fn Receive(&self, data Octets) Result<void, String>
```

###### `Send`

Encrypts data into `Output`. The session must be ready.

```foundation
fn Send(&self, data Octets) Result<void, String>
```

###### `Version`

Returns the version, such as `TLSv1.3`.

```foundation
fn Version(self) String
```

### Functions

#### `As`

Returns the usual settings of a server.

```foundation
fn As(certificate String, key String) Config
```

#### `NewClient`

Starts the side of a client. `Output` has the first message right away.

```foundation
fn NewClient(config Config) Result<own Session, String>
```

#### `NewServer`

Starts the side of a server, which needs a certificate and its key.

```foundation
fn NewServer(config Config) Result<own Session, String>
```

#### `To`

Returns the usual settings of a client: the server must show a certificate
for its name that an authority known to the system has signed.

```foundation
fn To(serverName String) Config
```
