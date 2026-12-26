# Foundation API Reference

## Package `acme`

### Types

#### `Client`

Asks an authority over connections that it keeps.

```foundation
struct Client
```

Fields:

- `Handle Handle`

  Asks the authority.

##### Methods

###### `Close`

Closes the connections. It waits until all clones of the handle are gone.

```foundation
fn Close($self) Task<void>
```

#### `Config`

Tells which authority to ask, and for whom.

```foundation
struct Config
```

Fields:

- `Directory String`

  Holds the address of the directory, where the authority tells all others.
- `Contacts Vec<String>`

  Holds the mail addresses that the authority may write to. It may be
  empty.
- `Agrees bool`

  Tells that whoever runs this program agrees to the terms of the
  authority. Most give no certificates before.
- `OutsideID String`

  Holds the number of an account that is known elsewhere, for authorities
  that want one, or nothing.
- `OutsideKey String`

  Holds the secret that belongs to that number, as the authority writes
  it.
- `Patience Duration`

  Holds how long the authority may take for its checks and for a
  certificate.
- `Web Config`

  Tells how to connect.

##### Methods

###### `Copy`

Returns the same settings again.

```foundation
fn Copy(self) Config
```

#### `Handle`

Asks an authority in the name of an account. Give each task a clone of it.

```foundation
struct Handle
```

##### Methods

###### `Account`

Returns the address of the account, which is its name.

```foundation
fn Account(self) String
```

###### `Check`

Tells the authority that all proofs are where it can see them, waits for
its checks and returns the order again. After that the proofs can go.

```foundation
fn Check(self, $order Order, $way Way) Task<Result<Order, Error>>
```

###### `Clone`

Returns another handle to the same account.

```foundation
fn Clone(self) Handle
```

###### `Finish`

Asks for the certificate of an order that was checked. The key is the
one of the server. It must not be the one of the account.

```foundation
fn Finish(self, $order Order, key PrivateKey) Task<Result<Issued, Error>>
```

###### `Look`

Looks where an order stands, such as one from before a restart.

```foundation
fn Look(self, address String) Task<Result<Order, Error>>
```

###### `Order`

Orders a certificate for some hosts, such as `example.org`,
`*.example.org` or an address. The order tells what to show for each.

```foundation
fn Order(self, hosts [String]) Task<Result<Order, Error>>
```

###### `Revoke`

Tells everybody that a certificate is no longer good, for when its key
was lost or stolen.

```foundation
fn Revoke(self, certificate Certificate) Task<Result<void, Error>>
```

#### `Issued`

A certificate that was made.

```foundation
struct Issued
```

Fields:

- `Chain String`

  Holds the certificate and those between it and the authority, as PEM.
  Servers want it whole.
- `From i64`

  Holds the first second in which it is good, since 1970.
- `Until i64`

  Holds the last one. Get a new certificate when a third of the time is
  left.

#### `Order`

A certificate that was ordered.

```foundation
struct Order
```

Fields:

- `Address String`

  Holds the address of the order.
- `Status Status`

  Tells where it stands.
- `Hosts Vec<String>`

  Holds the hosts, as they were asked for.
- `Proofs Vec<Proof>`

  Holds what to show for each host.

#### `Problem`

What an authority says when it does not do something.

```foundation
struct Problem
```

Fields:

- `Status u64`

  Holds the number of the answer, such as 429, or zero when a check of a
  host failed.
- `Kind String`

  Holds the kind in one word, such as `rateLimited` or `unauthorized`.
- `Reason String`

  Holds the reason for people.
- `Host String`

  Holds the host it is about, or nothing.
- `Wait u64`

  Counts the seconds to wait before asking again, or zero when the
  authority does not tell.

##### Methods

###### `Copy`

Returns another one with the same contents.

```foundation
fn Copy(self) Problem
```

#### `Proof`

What to show for one host.

```foundation
struct Proof
```

Fields:

- `Host String`

  Holds the name or the address of the host, without `*.` at the start.
- `IsDone bool`

  Tells whether it is already shown, from an earlier time.
- `Path String`

  Holds the path that the web server has to answer, such as
  `/.well-known/acme-challenge/x`, or nothing when this way is not open.
- `Content String`

  Holds what the web server has to answer there, and nothing else.
- `Record String`

  Holds the name of the record, such as `_acme-challenge.example.org`, or
  nothing when this way is not open.
- `Text String`

  Holds the text of the record, which is of the kind `TXT`. Two proofs may
  want two texts under the same name.

##### Methods

###### `Copy`

Returns another one with the same contents.

```foundation
fn Copy(self) Proof
```

### Enums

#### `Error`

Tells why something did not work.

```foundation
enum Error
```

Variants:

- `Invalid(reason String)`

  It cannot be asked as it is, for the reason given.
- `Refused(problem Problem)`

  The authority does not do it.
- `Network(error Error)`

  The authority was not reached, or left early.
- `Damaged(reason String)`

  The authority does not answer as it should, for the reason given.
- `Late`

  The authority did not finish in time.

#### `Status`

Tells where something stands.

```foundation
enum Status
```

Variants:

- `Pending`

  Something has to be shown first.
- `Processing`

  The authority looks at it.
- `Ready`

  All is shown, and the certificate can be asked for.
- `Valid`

  It is done.
- `Invalid`

  It failed, or is no longer good.

#### `Way`

Tells how to show that a host is one's own.

```foundation
enum Way
```

Variants:

- `Web`

  A file on the web server of the host, on port 80. This does not work for
  names such as `*.example.org`.
- `Name`

  A record of the name service.

### Functions

#### `At`

Returns the usual settings for an authority by the address of its directory.

```foundation
fn At(directory String) Config
```

#### `LetsEncrypt`

Returns the settings for Let's Encrypt. Use `Practice` while trying things
out, for the number of certificates in a week is limited.

```foundation
fn LetsEncrypt() Config
```

#### `Open`

Enters with the key of an account, and makes the account when there is none
with it. Keep the key, for the account can do anything with the certificates
of its hosts. `pubkey.NewKey(.P256)` makes a good one.

```foundation
fn Open(config Config, key PrivateKey) Task<Result<own Client, Error>>
```

#### `Practice`

Returns the settings for the place where Let's Encrypt lets programs
practice. No browser trusts its certificates.

```foundation
fn Practice() Config
```

#### `Reason`

Returns an error in words.

```foundation
fn Reason(error Error) String
```

#### `Terms`

Asks what the terms of an authority are, and returns their address.

```foundation
fn Terms(config Config) Task<Result<String, Error>>
```
