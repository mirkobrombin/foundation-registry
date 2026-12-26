# Foundation API Reference

## Package `oauth2`

### Types

#### `Client`

Asks a server over connections that it keeps.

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

Holds what the server knows about this program.

```foundation
struct Config
```

Fields:

- `Server Server`

  Holds the addresses of the server.
- `Id String`

  Holds the name that the server gave to this program.
- `Secret String`

  Holds the secret that belongs to it. It is empty for programs that
  cannot keep one, such as those on the computers of others.
- `Proof Proof`

  Tells how the secret is sent.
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

#### `Device`

A login on another device that has begun.

```foundation
struct Device
```

Fields:

- `Code String`

  Holds the code that the person types there.
- `Address String`

  Holds the address of the page to open there.
- `Whole String`

  Holds an address with the code in it, which suits a square code to scan,
  or nothing.
- `Expires i64`

  Holds when the code ends, in seconds since 1970.

#### `Fault`

Tells why a server said no.

```foundation
struct Fault
```

Fields:

- `Code String`

  Holds the name of the reason, such as `invalid_grant` when a code or a
  refresh token is not good any more, or `access_denied` when somebody did
  not agree.
- `Words String`

  Holds what the server says about it, or nothing.
- `Status u64`

  Holds the number of the answer, such as 400, or zero when it came with
  the address.

#### `Handle`

Asks a server for tokens, any number of times at once. Give each task a clone
of it.

```foundation
struct Handle
```

##### Methods

###### `Begin`

Begins a login, as the function `Begin` does.

```foundation
fn Begin(self, scopes String) Login
```

###### `BeginDevice`

Begins a login on another device, for programs without a page of their
own. Show the person the code and the address, and wait then.

```foundation
fn BeginDevice(self, scopes String) Task<Result<Device, Error>>
```

###### `Clone`

Returns another handle to the same server.

```foundation
fn Clone(self) Handle
```

###### `End`

Ends a login with the address that the person came back to, and gets the
token.

```foundation
fn End(self, login Login, address String) Task<Result<Token, Error>>
```

###### `EndDevice`

Waits until the person has agreed on the other device. Dropping the task
ends the wait.

```foundation
fn EndDevice(self, $device Device) Task<Result<Token, Error>>
```

###### `Grant`

Gets a token in another way, whose name the server knows, such as
`urn:ietf:params:oauth:grant-type:jwt-bearer`.

```foundation
fn Grant(self, kind String, fields Query) Task<Result<Token, Error>>
```

###### `Introspect`

Asks about a token. Its field `active` tells whether it is good. This is
for services that get tokens from others.

```foundation
fn Introspect(self, token String) Task<Result<Document, Error>>
```

###### `Keep`

Holds a token of a person, which needs a refresh token.

```foundation
fn Keep(self, token Token) own Keeper
```

###### `KeepOwn`

Holds a token for the program itself, as `Own` gets it. The first one
comes when somebody asks for it.

```foundation
fn KeepOwn(self, scopes String) own Keeper
```

###### `Own`

Gets a token for the program itself, without any person.

```foundation
fn Own(self, scopes String) Task<Result<Token, Error>>
```

###### `Refresh`

Gets a new token for one that ended. Some servers give another refresh
token too and refuse the old one from then on, so keep the new token.

```foundation
fn Refresh(self, token Token) Task<Result<Token, Error>>
```

###### `Revoke`

Gives a token back, so that nobody can use it any more. Without its
refresh token a token often ends too.

```foundation
fn Revoke(self, token String) Task<Result<void, Error>>
```

#### `Keeper`

Holds a token as long as a program needs one.

```foundation
struct Keeper
```

Fields:

- `Source Source`

  Gives the token.

##### Methods

###### `Close`

Ends it. It waits until all clones of the source are gone.

```foundation
fn Close($self) Task<void>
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

##### Methods

###### `Code`

Returns the code from the address that the person came back to. It may be
the whole address or only what follows its question mark.

```foundation
fn Code(self, address String, server Server) Result<String, Error>
```

#### `Server`

Holds the addresses of a server that gives tokens. Those that it does not
have are empty.

```foundation
struct Server
```

Fields:

- `Authorize String`

  Holds the page where people log in and agree.
- `Token String`

  Holds where tokens come from.
- `Device String`

  Holds where a login on another device begins.
- `Revoke String`

  Holds where tokens are given back.
- `Introspect String`

  Holds where one can ask about a token.
- `Issuer String`

  Holds the name that the server gives itself, such as
  `https://accounts.google.com`. When it is not empty, a login that comes
  from a server with another name is refused.

##### Methods

###### `Copy`

Returns the same addresses again.

```foundation
fn Copy(self) Server
```

#### `Source`

Gives a token that is good, and gets a new one when it is about to end. Give
each task a clone of it. However many ask at the same time, the server is
asked only once.

```foundation
struct Source
```

##### Methods

###### `Clone`

Returns another source with the same token.

```foundation
fn Clone(self) Source
```

###### `Other`

Returns another token than one that a service refused, although it should
have been good.

```foundation
fn Other(self, refused Token) Task<Result<Token, Error>>
```

###### `Token`

Returns a token that is good for a while. Keep it somewhere when its
refresh token has changed.

```foundation
fn Token(self) Task<Result<Token, Error>>
```

#### `Token`

What a server gave to a program, so that it can do something for somebody.

```foundation
struct Token
```

Fields:

- `Access String`

  Holds the token that goes with each question to the service.
- `Kind String`

  Holds how it is sent, which is nearly always `Bearer`.
- `Refresh String`

  Holds the token that gets a new one later, or nothing.
- `Scopes String`

  Holds what it allows, with blanks between, when the server tells.
- `Expires i64`

  Holds when it ends, in seconds since 1970, or zero when the server does
  not tell.
- `Raw String`

  Holds the whole answer as JSON, which may have more in it, such as an
  `id_token`.

##### Methods

###### `Copy`

Returns the same token again.

```foundation
fn Copy(self) Token
```

###### `Extra`

Returns another text of the answer, such as `id_token`, or nothing.

```foundation
fn Extra(self, name String) String
```

###### `Header`

Returns the value for the line `Authorization` of a request.

```foundation
fn Header(self) String
```

###### `IsFresh`

Tells whether the token is still good after some seconds. Leave some time
for the way to the service.

```foundation
fn IsFresh(self, seconds i64) bool
```

### Enums

#### `Error`

Tells why there is no token.

```foundation
enum Error
```

Variants:

- `Refused(fault Fault)`

  The server said no.
- `Web(error Error)`

  The server could not be asked.
- `Damaged(reason String)`

  The server gave an answer that makes no sense, for the reason given.
- `Forged(reason String)`

  Somebody came back from the login page with other values than those that
  were sent there. It may be an attack, so nothing may be done with them.
- `Unsupported`

  The server has no address for what was asked.
- `Late`

  Nobody confirmed the login on another device in time.
- `Expired`

  The token is too old, and there is nothing to get a new one with.
- `Gone`

  The client was closed.

#### `Proof`

Tells how a program shows the server who it is.

```foundation
enum Proof
```

Variants:

- `Header`

  It sends its name and its secret as a password. This is what all servers
  should know.
- `Body`

  It sends both next to the question, for servers that want it so.

### Functions

#### `Begin`

Begins a login. The scopes, with blanks between them, tell what the program
wants to do. `more` has parameters that only some servers know, such as
`prompt` or `access_type`.

```foundation
fn Begin(config Config, scopes String, more Query) Login
```

#### `GitHub`

Returns the server of GitHub.

```foundation
fn GitHub() Server
```

#### `GitLab`

Returns a server of GitLab, such as `https://gitlab.com`.

```foundation
fn GitLab(address String) Server
```

#### `Google`

Returns the server of Google.

```foundation
fn Google() Server
```

#### `IsRefused`

Tells whether a server refused for a reason, such as `invalid_grant`.

```foundation
fn IsRefused(error Error, code String) bool
```

#### `Microsoft`

Returns the server of Microsoft for a tenant. `common` stands for all
accounts.

```foundation
fn Microsoft(tenant String) Server
```

#### `NewConfig`

Returns the settings for a program with a name and a secret, which may be
empty.

```foundation
fn NewConfig(server Server, id String, secret String, redirect String) Config
```

#### `NewServer`

Returns a server with nothing but the two addresses that all have.

```foundation
fn NewServer(authorize String, token String) Server
```

#### `Now`

Returns the seconds since 1970.

```foundation
fn Now() i64
```

#### `Open`

Makes a client. It connects when there is something to ask.

```foundation
fn Open(config Config) own Client
```

#### `RandomWord`

Returns a text that nobody can guess, with 43 letters.

```foundation
fn RandomWord() String
```

#### `Reason`

Returns an error in words.

```foundation
fn Reason(error Error) String
```
