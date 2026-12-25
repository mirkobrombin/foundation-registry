# Foundation API Reference

## Package `fakeserver`

### Types

#### `Script`

What a server does, in order. Each method adds a step.

```foundation
struct Script
```

##### Methods

###### `Expect`

Waits for these bytes, and for nothing else before them.

```foundation
fn Expect(&self, data Octets) void
```

###### `ExpectEnd`

Waits until the client ends the connection, and for no more bytes. The
steps after it are for the next one.

```foundation
fn ExpectEnd(&self) void
```

###### `ExpectText`

Waits for this text.

```foundation
fn ExpectText(&self, words String) void
```

###### `Leave`

Ends the connection. The steps after it are for the next one.

```foundation
fn Leave(&self) void
```

###### `Secure`

Starts TLS with a certificate and its key.

```foundation
fn Secure(&self, config Config) void
```

###### `Send`

Sends bytes.

```foundation
fn Send(&self, data Octets) void
```

###### `SendText`

Sends text.

```foundation
fn SendText(&self, words String) void
```

###### `Skip`

Waits for some bytes, whatever they are. This is for what a client
chooses at random.

```foundation
fn Skip(&self, count u64) void
```

#### `Server`

A server on this machine that follows a script.

```foundation
struct Server
```

Fields:

- `Host String`

  Holds the address that it listens on.
- `Port u64`

  Holds the port, which the system has chosen.
- `Done Task<String>`

  Holds the task of the server. It gives nothing when the clients did all
  that the script says, and else what was different.

### Functions

#### `NewScript`

Starts a script without steps.

```foundation
fn NewScript() Script
```

#### `Start`

Starts a server. It waits five seconds for each step.

```foundation
fn Start($script Script) Result<Server, String>
```
