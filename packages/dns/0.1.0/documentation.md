# Foundation API Reference

## Package `dns`

### Types

#### `Certificate`

What the certificate of a service must be.

```foundation
struct Certificate
```

Fields:

- `Usage u64`

  Holds how it is used, from 0 to 3.
- `Selector u64`

  Holds whether it is all of the certificate or its key.
- `Digest u64`

  Holds the digest: none, SHA-256 or SHA-512.
- `Data Octets`

  Holds the certificate, the key or the digest.

#### `Endpoint`

How to reach a service.

```foundation
struct Endpoint
```

Fields:

- `Rank u64`

  Holds its rank. Zero makes it another name.
- `Host String`

  Holds the host, or `.` for the same name.
- `Settings Vec<Setting>`

  Holds what else to know.

#### `Exchange`

A host that takes mail.

```foundation
struct Exchange
```

Fields:

- `Rank u64`

  Holds its rank. Lower ones are tried first.
- `Host String`

  Holds the name of the host.

#### `Message`

A question or an answer, as it goes over the network.

```foundation
struct Message
```

Fields:

- `Id u64`

  Holds the number that an answer shares with its question.
- `Flags u64`

  Holds the marks and the code of the answer, as RFC 1035 puts them. The
  methods read them.
- `Questions Vec<Question>`

  Holds the questions, which is nearly always one.
- `Answers Vec<Record>`

  Holds the answers.
- `Authorities Vec<Record>`

  Holds who knows more.
- `Extras Vec<Record>`

  Holds what else may help.

##### Methods

###### `Code`

Returns the code of the answer: 0 when all is well, and 3 when there is
no such name.

```foundation
fn Code(self) u64
```

###### `Find`

Returns the answers of a kind for the name of the question, also when
that is only another name for the one that has them.

```foundation
fn Find(self, kind Kind) Vec<Record>
```

###### `IsAnswer`

Tells whether it is an answer.

```foundation
fn IsAnswer(self) bool
```

###### `IsAuthentic`

Tells whether the server has checked the signatures of the zone. Trust
this only from a server and on a way that you trust.

```foundation
fn IsAuthentic(self) bool
```

###### `IsCut`

Tells whether a part is missing, because it did not fit.

```foundation
fn IsCut(self) bool
```

###### `Write`

Writes the message. Nothing comes back when a name or a record in it
cannot be.

```foundation
fn Write(self) Option<Octets>
```

#### `Permit`

Who may make certificates.

```foundation
struct Permit
```

Fields:

- `Flags u64`

  Holds the marks: 128 when nobody may pass over what they do not know.
- `Tag String`

  Holds what is allowed, such as `issue`.
- `Value Octets`

  Holds to whom.

#### `Question`

What somebody wants to know.

```foundation
struct Question
```

Fields:

- `Name String`

  Holds the name.
- `Kind Kind`

  Holds what to know about it.
- `Class u64`

  Holds the class, which is 1 for the internet.

##### Methods

###### `Copy`

Returns another one with the same contents.

```foundation
fn Copy(self) Question
```

#### `Record`

One thing that is known about a name.

```foundation
struct Record
```

Fields:

- `Name String`

  Holds the name, without a dot at its end.
- `Kind Kind`

  Holds what it tells.
- `Class u64`

  Holds the class, which is 1 for the internet.
- `Life u64`

  Holds for how many seconds it may be kept.
- `Data Data`

  Holds what it says.

##### Methods

###### `Copy`

Returns another one with the same contents.

```foundation
fn Copy(self) Record
```

#### `Resolver`

Asks servers.

```foundation
struct Resolver
```

Fields:

- `Servers Vec<Server>`

  Holds the servers in the order in which they are asked.
- `Patience Duration`

  Holds how long to wait for each of them.
- `Tries u64`

  Holds how often to go through all of them.

##### Methods

###### `Addresses`

Returns the addresses of a host, those of IPv6 first.

```foundation
fn Addresses(self, name String) Task<Result<Vec<Address>, Error>>
```

###### `Ask`

Asks for records of a kind and returns the whole answer. One that says
that there is no such name, with code 3, is an answer too.

```foundation
fn Ask(self, name String, kind Kind) Task<Result<Message, Error>>
```

###### `Copy`

Returns another one with the same contents.

```foundation
fn Copy(self) Resolver
```

###### `Exchanges`

Returns the hosts that take the mail of a domain, the best first.

```foundation
fn Exchanges(self, name String) Task<Result<Vec<Exchange>, Error>>
```

###### `Find`

Returns the records of a kind, also when the name is only another name
for the one that has them. There may be none.

```foundation
fn Find(self, name String, kind Kind) Task<Result<Vec<Record>, Error>>
```

###### `Texts`

Returns the texts of a name, each in one piece, as DKIM and SPF want
them. Texts that are not UTF-8 are left out.

```foundation
fn Texts(self, name String) Task<Result<Vec<String>, Error>>
```

#### `Server`

Whom to ask.

```foundation
struct Server
```

Fields:

- `Address String`

  Holds the address, as numbers.
- `Port u64`

  Holds the port: 53, or 853 with TLS.
- `Secure Option<Config>`

  Holds the settings of TLS, or nothing to ask in the open.

##### Methods

###### `Copy`

Returns another one with the same contents.

```foundation
fn Copy(self) Server
```

#### `Service`

A host that offers a service.

```foundation
struct Service
```

Fields:

- `Rank u64`

  Holds its rank. Lower ones are tried first.
- `Weight u64`

  Holds its share among those of the same rank.
- `Port u64`

  Holds the port.
- `Host String`

  Holds the name of the host.

#### `Setting`

One setting of an endpoint.

```foundation
struct Setting
```

Fields:

- `Key u64`

  Holds its number, such as 1 for the protocols and 3 for the port.
- `Value Octets`

  Holds its bytes.

#### `Zone`

How a zone is kept.

```foundation
struct Zone
```

Fields:

- `Server String`

  Holds the name of the first server.
- `Keeper String`

  Holds the address of who keeps it, with a dot for the at sign.
- `Serial u64`

  Holds the number of this state of the zone.
- `Refresh u64`

  Holds after how many seconds other servers look for a new state.
- `Retry u64`

  Holds after how many seconds they try again.
- `Expire u64`

  Holds after how many seconds they give up.
- `Minimum u64`

  Holds for how many seconds a missing name stays missing.

### Enums

#### `Data`

What a record tells.

```foundation
enum Data
```

Variants:

- `Address(address Address)`

  An address, of A and AAAA.
- `Name(name String)`

  A name, of CNAME, NS and PTR.
- `Mail(host Exchange)`

  A host for mail.
- `Words(parts Vec<Octets>)`

  The parts of a text, of 255 bytes at most.
- `Kept(zone Zone)`

  How a zone is kept.
- `Offer(offer Service)`

  A host with a service.
- `Issuer(permit Permit)`

  Who may make certificates.
- `Pinned(certificate Certificate)`

  What a certificate must be.
- `Reach(endpoint Endpoint)`

  How to reach a service, of SVCB and HTTPS.
- `Raw(data Octets)`

  The bytes of every other kind.

#### `Error`

Tells why a question got no answer.

```foundation
enum Error
```

Variants:

- `BadName`

  The name cannot be one.
- `NoName`

  There is no such name.
- `NoServer`

  No server is set, or its address is not one.
- `Refused(code u64)`

  The server could not or did not want to answer, with its code: 2 when
  it failed itself, and 5 when it refuses.
- `Damaged`

  The answer cannot be read.
- `Network(reason Error)`

  The network failed.

#### `Kind`

Names what a record tells about a name.

```foundation
enum Kind
```

Variants:

- `A`

  An address of IPv4.
- `AAAA`

  An address of IPv6.
- `CNAME`

  Another name for this one.
- `NS`

  A server that knows the zone.
- `PTR`

  The name of an address.
- `MX`

  A host that takes the mail.
- `TXT`

  Words for programs.
- `SOA`

  How a zone is kept.
- `SRV`

  A host and port of a service.
- `CAA`

  Who may make certificates.
- `TLSA`

  The certificate of a service.
- `SVCB`

  How to reach a service.
- `HTTPS`

  The same for web servers.
- `Other(code u64)`

  Anything else, by its number.

### Functions

#### `Ask`

Makes a question for a server that finds the answer itself.

```foundation
fn Ask(name String, kind Kind) Message
```

#### `Code`

Returns the number of a kind.

```foundation
fn Code(kind Kind) u64
```

#### `Configured`

Reads the servers, the patience and the tries from a text in the form of
`resolv.conf`. Without a server there it is the one on this machine.

```foundation
fn Configured(words String) Resolver
```

#### `IsSameName`

Tells whether two names are the same. Capital letters do not matter, and
neither does a dot at the end.

```foundation
fn IsSameName(left String, right String) bool
```

#### `KindName`

Returns the name of a kind, or `TYPE` and its number.

```foundation
fn KindName(kind Kind) String
```

#### `KindOf`

Returns the kind with a number.

```foundation
fn KindOf(code u64) Kind
```

#### `Plain`

Returns a server that is asked in the open, as most are.

```foundation
fn Plain(address String) Server
```

#### `Read`

Reads a message. Nothing comes back when it is damaged.

```foundation
fn Read(data Octets) Option<Message>
```

#### `Reason`

Returns an error in words.

```foundation
fn Reason(error Error) String
```

#### `ReverseName`

Returns the name that holds the name of an address, for records of the kind
PTR.

```foundation
fn ReverseName(address Address) String
```

#### `Secure`

Returns a server that is asked over TLS, after RFC 7858, so that nobody on
the way can read or change what it says. `name` is that of its certificate.

```foundation
fn Secure(address String, name String) Server
```

#### `System`

Returns a resolver with the servers of the system, which Unix has in
`/etc/resolv.conf`.

```foundation
fn System() Result<Resolver, Error>
```

#### `To`

Returns a resolver with one server.

```foundation
fn To($server Server) Resolver
```
