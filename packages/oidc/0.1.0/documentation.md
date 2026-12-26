# Foundation API Reference

## Package `oidc`

### Types

#### `Client`

Asks a server over connections that it keeps, and keeps its keys.

```foundation
struct Client
```

Fields:

- `Handle Handle`

  Asks the server.

##### Methods

###### `Close`

Closes the connections. It waits until all clones of the handle are gone.

```foundation
fn Close($self) Task<void>
```

#### `Config`

Holds what a server knows about this program.

```foundation
struct Config
```

Fields:

- `Provider Provider`

  Holds the server.
- `Id String`

  Holds the name that the server gave to this program.
- `Secret String`

  Holds the secret that belongs to it. It is empty for programs that
  cannot keep one, such as those on the computers of others.
- `Redirect String`

  Holds the address that people come back to after the login. The server
  has to know it.
- `Web Config`

  Tells how the server is reached.

##### Methods

###### `Copy`

Returns the same settings again.

```foundation
fn Copy(self) Config
```

#### `Handle`

Asks a server about people, any number of times at once. Give each task a
clone of it.

```foundation
struct Handle
```

Fields:

- `Tokens Handle`

  Asks for tokens in all the other ways, such as from another device. A
  proof that comes with one of them goes to `Check`.

##### Methods

###### `Begin`

Begins a login, as the function `Begin` does.

```foundation
fn Begin(self, scopes String) Login
```

###### `Check`

Checks a proof that came in another way, and tells who it is. When a
login of this program was before it, give its nonce, and else nothing.

```foundation
fn Check(self, proof String, nonce String) Task<Result<Person, Error>>
```

###### `CheckAccess`

Checks a token that somebody sent to this service, and tells who it is.
The audience is the name that the server gave to the service. Only some
servers give tokens that can be checked so. For the others there is
`Tokens.Introspect`.

```foundation
fn CheckAccess(self, token String, audience String) Task<Result<Person, Error>>
```

###### `Clone`

Returns another handle to the same server.

```foundation
fn Clone(self) Handle
```

###### `Details`

Asks the server for more about the person of a session, such as the
address for mail when the proof does not have it.

```foundation
fn Details(self, session Session) Task<Result<Person, Error>>
```

###### `End`

Ends a login with the address that the person came back to, and tells who
it is.

```foundation
fn End(self, $login Login, address String) Task<Result<Session, Error>>
```

###### `Leave`

Returns the address of the page that ends the login at the server too, or
nothing when it has none. The server sends the person to `back` then,
which it has to know.

```foundation
fn Leave(self, session Session, back String) Option<String>
```

###### `Refresh`

Gets new tokens for a session. The person stays the same.

```foundation
fn Refresh(self, $session Session) Task<Result<Session, Error>>
```

#### `Login`

A login that has begun. Keep it until the person comes back, in a place that
belongs to them, such as their session. All of it is needed then, and nobody
else may see `Verifier`.

```foundation
struct Login
```

Fields:

- `Address String`

  Holds the address of the page to send the person to.
- `State String`

  Holds what the person has to bring back.
- `Verifier String`

  Holds the secret that shows the server that the one who began the login
  is the one who ends it.
- `Nonce String`

  Holds what the proof has to repeat.

#### `Person`

Somebody whom a server knows.

```foundation
struct Person
```

Fields:

- `Issuer String`

  Holds the server that knows the person.
- `Subject String`

  Holds what the server calls the person. It never changes, so keep it
  together with `Issuer` to know the person again. An address for mail may
  go to somebody else one day.
- `Name String`

  Holds the name to show, or nothing.
- `Email String`

  Holds the address for mail, or nothing.
- `IsEmailProven bool`

  Tells whether the server has made sure that the address belongs to the
  person.
- `Raw String`

  Holds all that the server says, as JSON.

##### Methods

###### `Copy`

Returns the same person again.

```foundation
fn Copy(self) Person
```

###### `List`

Returns a list of texts, such as `groups`. A single text counts as a list
with one.

```foundation
fn List(self, name String) Vec<String>
```

###### `Text`

Returns another text that the server says, such as `picture`, or nothing.

```foundation
fn Text(self, name String) String
```

#### `Provider`

A server that knows people.

```foundation
struct Provider
```

Fields:

- `Issuer String`

  Holds the name of the server, which is an address. Each proof has to come
  from it.
- `Server Server`

  Holds the addresses for logins and tokens.
- `Proof Proof`

  Tells how the server wants a secret.
- `Keys String`

  Holds where the keys of the server are.
- `Details String`

  Holds where more is told about a person, or nothing.
- `Leave String`

  Holds the page that ends the login at the server too, or nothing.
- `IsNamed bool`

  Tells whether the server always says its name when a person comes back.

##### Methods

###### `Copy`

Returns the same settings again.

```foundation
fn Copy(self) Provider
```

#### `Session`

Somebody who has logged in.

```foundation
struct Session
```

Fields:

- `Person Person`

  Tells who it is.
- `Token Token`

  Holds the tokens for the services of the server. `Extra("id_token")` is
  the proof itself, which `Leave` wants.

### Enums

#### `Error`

Tells why nobody was let in.

```foundation
enum Error
```

Variants:

- `Login(error Error)`

  The login or the token did not work out.
- `Web(error Error)`

  The server could not be asked for its settings, its keys or the details
  of somebody.
- `Damaged(reason String)`

  The server gave an answer that makes no sense, for the reason given.
- `Untrusted(reason String)`

  What came does not prove who somebody is, for the reason given. Nobody
  may be let in with it.
- `Gone`

  The client was closed.

### Functions

#### `Begin`

Begins a login. The scopes, with blanks between them, tell what the program
wants to know, such as `openid email profile`. `openid` is added when it is
not there. `more` has parameters such as `prompt` or `max_age`.

```foundation
fn Begin(config Config, scopes String, more Query) Login
```

#### `Discover`

Asks a server for its settings, such as `https://accounts.google.com`. The
name must be written as the server writes it.

```foundation
fn Discover(issuer String, web Config) Task<Result<Provider, Error>>
```

#### `NewConfig`

Returns the settings for a program with a name and a secret, which may be
empty.

```foundation
fn NewConfig(provider Provider, id String, secret String, redirect String) Config
```

#### `Open`

Makes a client. It connects when there is something to ask.

```foundation
fn Open(config Config) own Client
```

#### `ParseProvider`

Reads the settings of a server from JSON, and checks that they are its own.

```foundation
fn ParseProvider(issuer String, source String) Result<Provider, Error>
```

#### `Reason`

Returns an error in words.

```foundation
fn Reason(error Error) String
```
