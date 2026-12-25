# Foundation API Reference

## Package `scram`

### Types

#### `Client`

The side that knows the password. It sends `First`, gives what comes back
to `Answer` and sends the result, and gives what comes then to `Check`.

```foundation
struct Client
```

##### Methods

###### `Answer`

Takes the first message of the server, and returns the second one of
the client. Fails when the server makes no sense, or asks for so many
rounds that it would only keep the client busy.

```foundation
fn Answer(&self, message String) Result<String, String>
```

###### `Check`

Takes the last message of the server. Only when this is well does the
server know the password too.

```foundation
fn Check(self, message String) Result<void, String>
```

###### `First`

Returns the first message.

```foundation
fn First(self) String
```

#### `Link`

What a login is bound to.

```foundation
struct Link
```

Fields:

- `Name String`

  Names the way, such as `tls-server-end-point`.
- `Data Octets`

  Holds what both sides know about the connection. For the way above it
  is the digest of the certificate of the server.

#### `Secret`

What a server keeps of a password. Who reads it can neither log in with it
nor see the password, but can start to guess.

```foundation
struct Secret
```

Fields:

- `Digest Digest`

  Names the digest.
- `Salt Octets`

  Holds the salt.
- `Rounds u64`

  Holds how many rounds it takes to make the key.
- `StoredKey Octets`

  Holds what checks the client.
- `ServerKey Octets`

  Holds what shows the client that the server knows the password too.

##### Methods

###### `Copy`

Returns another one with the same contents.

```foundation
fn Copy(self) Secret
```

###### `Fits`

Reports whether a password is the right one, for when it comes in
another way.

```foundation
fn Fits(self, password String) bool
```

###### `Text`

Writes the secret as PostgreSQL does, to keep it.

```foundation
fn Text(self) String
```

#### `Server`

The side that keeps the secret. It gives the first message of the client to
`Start`, looks up the secret of the `User`, and sends the result of
`Challenge`. Then it gives the next message to `Finish`.

```foundation
struct Server
```

Fields:

- `User String`

  Holds the name that the client gave. It may be empty.

##### Methods

###### `Challenge`

Returns the message that asks the client for its proof. For a user that
is not known give `Decoy`, so that nobody can find out names.

```foundation
fn Challenge(&self, secret Secret) String
```

###### `Finish`

Checks the proof, and returns the last message for the client. When it
fails the client may be told `e=invalid-proof`.

```foundation
fn Finish(self, secret Secret, message String) Result<String, String>
```

### Enums

#### `Binding`

Binds a login to the TLS connection below it, so that nobody can stand
between the two sides.

```foundation
enum Binding
```

Variants:

- `None`

  The client cannot bind.
- `Unoffered`

  The client could bind, but the server has not offered it. When the
  server did, it notices that somebody has changed the offer.
- `Bound(link Link)`

  Binds with data of the connection.

### Functions

#### `BindCertificate`

Binds a login to the certificate of the server in the way
`tls-server-end-point` of RFC 5929. `certificate` holds its bytes in DER,
as the TLS connection gives them. Returns `None` for certificates that the
standard has no rule for, such as those signed with Ed25519.

```foundation
fn BindCertificate(certificate Octets) Binding
```

#### `Decoy`

Makes a secret that no password fits, for a name that is not known. The
same name and key give the same one, as a real user would have. The key
must stay secret and may be any bytes.

```foundation
fn Decoy(digest Digest, user String, key Octets, rounds u64) Secret
```

#### `NewClient`

Starts a login. Databases that know the name in another way want it empty.

```foundation
fn NewClient(digest Digest, user String, password String, binding Binding) Client
```

#### `NewSecret`

Makes the secret of a new password with a random salt. The standards ask
for 4096 rounds or more. Each login costs the client as many.

```foundation
fn NewSecret(digest Digest, password String, rounds u64) Secret
```

#### `ParseSecret`

Reads a secret that `Text` or PostgreSQL has written.

```foundation
fn ParseSecret(value String) Option<Secret>
```

#### `Prepare`

Brings a password into the form that both sides use, with SASLprep of RFC
4013: `ª` becomes `a`, and signs that nobody sees go away. Returns nothing
when it has signs that a password must not have, or mixes directions of
writing in a wrong way. Clients and servers then take it as it is.

```foundation
fn Prepare(password String) Option<String>
```

#### `Start`

Reads the first message of a client. `binding` is `Bound` when the server
has offered that, and `None` otherwise.

```foundation
fn Start(message String, binding Binding) Result<Server, String>
```
