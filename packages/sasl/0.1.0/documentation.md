# Foundation API Reference

## Package `sasl`

### Types

#### `Identity`

Who wants to log in.

```foundation
struct Identity
```

Fields:

- `User String`

  Holds the name of the user.
- `Password String`

  Holds the password, or nothing.
- `Token String`

  Holds a token from OAuth, or nothing. With it, there is no need for a
  password.
- `As String`

  Holds the user to act for, or nothing to act for oneself.

##### Methods

###### `Copy`

Returns another one with the same contents.

```foundation
fn Copy(self) Identity
```

#### `Line`

What is known about the connection.

```foundation
struct Line
```

Fields:

- `IsSecure bool`

  Tells that nobody can listen, as with TLS.
- `Certificate Octets`

  Holds the certificate of the server in DER, or nothing. With it, some
  ways to log in notice somebody in between.

#### `Login`

One login, step by step. The server and the client take turns; how their
words are packed depends on the protocol around it.

```foundation
struct Login
```

Fields:

- `Name String`

  Holds the name of the way that was chosen, such as `SCRAM-SHA-256`.

##### Methods

###### `Answer`

Returns the answer to what the server says.

```foundation
fn Answer(&self, challenge Octets) Result<Octets, String>
```

###### `Finish`

Call this when the server lets the client in. It fails when the server
should have shown that it knows the password too, and has not.

```foundation
fn Finish(self) Result<void, String>
```

###### `Start`

Returns what to say first, or nothing when the server has to begin.

```foundation
fn Start(&self) Option<Octets>
```

### Functions

#### `Choose`

Chooses the safest way to log in that both sides know. `offered` holds the
names that the server gives. Without TLS it never sends the password or a
token in the clear; it fails instead.

```foundation
fn Choose(offered Vec<String>, identity Identity, line Line) Result<Login, String>
```

#### `Pack`

Packs words in base64, as most protocols around it want them.

```foundation
fn Pack(data Octets) String
```

#### `Unpack`

Unpacks words in base64.

```foundation
fn Unpack(words String) Option<Octets>
```

#### `WithPassword`

Makes an identity with a password.

```foundation
fn WithPassword(user String, password String) Identity
```

#### `WithToken`

Makes an identity with a token from OAuth.

```foundation
fn WithToken(user String, token String) Identity
```
