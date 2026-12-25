# Foundation API Reference

## Package `x509`

### Types

#### `Certificate`

A certificate: a public key, whose it is, and who says so.

```foundation
struct Certificate
```

Fields:

- `Version i64`

  Holds the version, 3 for all of today.
- `Serial String`

  Holds the number that its issuer gave it, in hexadecimal.
- `Issuer Name`

  Holds the name of whoever signed it.
- `Subject Name`

  Holds the name of whoever it is for.
- `From i64`

  Holds the first second, since 1970, at which it is valid.
- `Until i64`

  Holds the last second at which it is valid.
- `Hosts Hosts`

  Holds the names of hosts and people that it is for.
- `IsAuthority bool`

  Tells whether it may sign other certificates.
- `MaxPath Option<u64>`

  Holds how many authorities may stand below it, if there is a limit.
- `Purposes Vec<String>`

  Holds what the key may be used for by its numbers: `1.3.6.1.5.5.7.3.1`
  for servers, `1.3.6.1.5.5.7.3.2` for clients. It is empty when anything
  goes.
- `KeyNumber Octets`

  Holds the number of its key, or no bytes.
- `IssuerKeyNumber Octets`

  Holds the number of the key that signed it, or no bytes.
- `Extensions Vec<Extension>`

  Holds all extensions.

##### Methods

###### `Copy`

Returns the same certificate again.

```foundation
fn Copy(self) Certificate
```

###### `DER`

Returns the certificate in DER.

```foundation
fn DER(self) Octets
```

###### `Equal`

Tells whether both are the same certificate.

```foundation
fn Equal(self, other Certificate) bool
```

###### `Fingerprint`

Returns the SHA-256 hash of the certificate, which names it for good.

```foundation
fn Fingerprint(self) Octets
```

###### `IsCurrent`

Tells whether the certificate is valid at a second since 1970.

```foundation
fn IsCurrent(self, now i64) bool
```

###### `IsFor`

Tells whether the certificate is for a host, which is a name or an
address. The common name of the subject does not count, as in browsers.

```foundation
fn IsFor(self, host String) bool
```

###### `IsSelfIssued`

Tells whether the certificate names itself as its issuer.

```foundation
fn IsSelfIssued(self) bool
```

###### `IsSignedBy`

Tells whether another certificate signed this one. This looks at the
signature alone: `Verify` checks all that matters.

```foundation
fn IsSignedBy(self, issuer Certificate) bool
```

###### `Key`

Reads the public key. Some kinds, such as DSA, are not known.

```foundation
fn Key(self) Result<PublicKey, String>
```

###### `May`

Tells whether the key may be used for something. Without a list anything
goes.

```foundation
fn May(self, usage Usage) bool
```

###### `PEM`

Writes the certificate as a `CERTIFICATE` in PEM.

```foundation
fn PEM(self) String
```

#### `Check`

What to check a certificate for.

```foundation
struct Check
```

Fields:

- `Roots Pool`

  Holds the authorities that are trusted.
- `Others Pool`

  Holds other certificates that may stand between, as a server sends them.
- `Host String`

  Holds the name or the address of the host that must be meant, or an empty
  text to leave this out.
- `Now i64`

  Holds the present second since 1970.
- `Purpose String`

  Holds what the key is used for, `1.3.6.1.5.5.7.3.1` for a server. The
  empty text leaves this out.
- `Most u64`

  Holds how many certificates may stand between the first and the trusted
  one.
- `Lists Vec<List>`

  Holds lists of certificates that are not valid any more. The list of an
  issuer must be right itself, and issuers without one are taken.

##### Methods

###### `Verify`

Checks a certificate, and returns the chain from it up to one that is
trusted. The error tells what kept the best chain from being right.

```foundation
fn Verify(self, certificate Certificate) Result<Vec<Certificate>, String>
```

###### `VerifyChain`

Checks certificates as a server sends them: its own first, and then those
that stand between, which are added to `Others`.

```foundation
fn VerifyChain(&self, sent Vec<Certificate>) Result<Vec<Certificate>, String>
```

#### `Extension`

An extension as it is written.

```foundation
struct Extension
```

Fields:

- `Object String`

  Holds its number, such as `2.5.29.17`.
- `IsCritical bool`

  Tells that a program which does not know it must refuse the certificate.
- `Value Octets`

  Holds its value in DER.

#### `Hosts`

The names that a certificate is for, besides its subject.

```foundation
struct Hosts
```

Fields:

- `DNS Vec<String>`

  Holds names such as `example.com` and `*.example.com`.
- `Addresses Vec<Octets>`

  Holds addresses, each of 4 or 16 bytes.
- `Emails Vec<String>`

  Holds addresses of mail.
- `URIs Vec<String>`

  Holds other addresses, such as `spiffe://example.com/service`.

##### Methods

###### `Copy`

Returns the same names again.

```foundation
fn Copy(self) Hosts
```

###### `IsEmpty`

Tells whether there are none.

```foundation
fn IsEmpty(self) bool
```

#### `List`

A list of certificates that their issuer took back.

```foundation
struct List
```

Fields:

- `Issuer Name`

  Holds the name of the issuer.
- `From i64`

  Holds the second, since 1970, at which the list was made.
- `Until Option<i64>`

  Holds the second at which the next one comes, if it is known.

##### Methods

###### `At`

Returns the second at which a certificate was taken back, given by its
`Serial`, or nothing when it was not.

```foundation
fn At(self, serial String) Option<i64>
```

###### `Copy`

Returns the same list again.

```foundation
fn Copy(self) List
```

###### `IsSignedBy`

Tells whether an authority signed the list and may do so.

```foundation
fn IsSignedBy(self, issuer Certificate) bool
```

###### `Len`

Counts the certificates.

```foundation
fn Len(self) usize
```

#### `Name`

The name of whoever a certificate is for, or whoever signed it.

```foundation
struct Name
```

Fields:

- `Parts Vec<NamePart>`

  Holds the parts, the widest one first as a rule.

##### Methods

###### `At`

Returns the first part of a kind, or an empty text. `CN` is the common
name, `O` the organisation and `C` the country. Others go by numbers.

```foundation
fn At(self, kind String) String
```

###### `Copy`

Returns the same name again.

```foundation
fn Copy(self) Name
```

###### `Equal`

Tells whether both names are written with the same bytes.

```foundation
fn Equal(self, other Name) bool
```

###### `IsEmpty`

Tells whether the name has no parts.

```foundation
fn IsEmpty(self) bool
```

###### `Text`

Writes the name for people, such as `CN=example.com, O=Example, C=IT`.
Do not compare these texts: `Equal` compares names.

```foundation
fn Text(self) String
```

#### `NamePart`

One part of the name of a person, a company or a machine.

```foundation
struct NamePart
```

Fields:

- `Object String`

  Holds what the part is, such as `2.5.4.3` for the common name.
- `Value String`

  Holds its text.

#### `Plan`

What a new certificate says.

```foundation
struct Plan
```

Fields:

- `Subject Name`

  Holds the name of whoever it is for.
- `Hosts Hosts`

  Holds the hosts and people it is for. `AddHost` adds to them.
- `From i64`

  Holds the first second, since 1970, at which it is valid.
- `Until i64`

  Holds the last second at which it is valid.
- `IsAuthority bool`

  Makes it an authority, which may sign other certificates.
- `MaxPath Option<u64>`

  Holds how many authorities may stand below it, if there is a limit.
- `Purposes Vec<String>`

  Holds what the key may be used for by its numbers.

##### Methods

###### `AddHost`

Adds a host, which is a name or an address.

```foundation
fn AddHost(&self, host String) void
```

###### `Request`

Makes a request for the name and the hosts, which an authority such as
Let's Encrypt turns into a certificate.

```foundation
fn Request(self, key PrivateKey) Result<Request, String>
```

###### `SignSelf`

Makes a certificate that signs itself, for tests or as an authority.

```foundation
fn SignSelf(self, key PrivateKey) Result<Certificate, String>
```

###### `SignWith`

Makes a certificate for a key that an authority signs with its own.

```foundation
fn SignWith(self, key PublicKey, issuer Certificate, issuerKey PrivateKey) Result<Certificate, String>
```

#### `Pool`

Certificates that a program knows, by the names they are for.

```foundation
struct Pool
```

##### Methods

###### `Add`

Adds a certificate.

```foundation
fn Add(&self, certificate Certificate) void
```

###### `AddPEM`

Adds every certificate of a text in PEM. Those that cannot be read are
left out, as some of a system are. Returns how many were added.

```foundation
fn AddPEM(&self, source String) usize
```

###### `Len`

Counts the certificates.

```foundation
fn Len(self) usize
```

#### `Request`

A request to an authority: a name and hosts, signed by the key that they are
for.

```foundation
struct Request
```

Fields:

- `Subject Name`

  Holds the name that is asked for.
- `Hosts Hosts`

  Holds the hosts that are asked for.
- `Key PublicKey`

  Holds the public key.

##### Methods

###### `DER`

Returns the request in DER.

```foundation
fn DER(self) Octets
```

###### `PEM`

Writes the request as a `CERTIFICATE REQUEST` in PEM.

```foundation
fn PEM(self) String
```

### Enums

#### `Usage`

What a key may be used for. These are the bits of `keyUsage`, and more than
one can be added up.

```foundation
enum Usage
```

Variants:

- `Sign`

  Sign data, as servers do.
- `Encrypt`

  Encrypt other keys, as old servers with RSA do.
- `SignCertificates`

  Sign other certificates.
- `SignLists`

  Sign lists of certificates that are not valid any more.

### Functions

#### `ForServer`

Makes a check for a server: its name or address, at a second since 1970. Put
what the server sent besides its own certificate into `Others`.

```foundation
fn ForServer(roots Pool, host String, now i64) Check
```

#### `NameOf`

Makes a name of its parts. Objects may be written as `CN` or `O`.

```foundation
fn NameOf($parts Vec<NamePart>) Name
```

#### `NewAuthorityPlan`

Plans an authority that is valid from now for some days. It signs only
certificates of hosts and people, no other authorities.

```foundation
fn NewAuthorityPlan(common String, now i64, days i64) Plan
```

#### `NewName`

Makes a name of its common name and its organisation, which may be empty.

```foundation
fn NewName(common String, organisation String) Name
```

#### `NewPlan`

Plans a certificate for a server or a client that is valid from now for some
days. Browsers want hosts, and at most 398 days.

```foundation
fn NewPlan(common String, now i64, days i64) Plan
```

#### `NewPool`

Makes a pool without certificates.

```foundation
fn NewPool() Pool
```

#### `NoHosts`

Makes a list without names.

```foundation
fn NoHosts() Hosts
```

#### `Parse`

Reads every certificate of a text in PEM, in its order.

```foundation
fn Parse(source String) Result<Vec<Certificate>, String>
```

#### `ParseList`

Reads the first list of a text in PEM.

```foundation
fn ParseList(source String) Result<List, String>
```

#### `ParseRequest`

Reads the first request of a text in PEM.

```foundation
fn ParseRequest(source String) Result<Request, String>
```

#### `Read`

Reads a certificate in DER. The error tells which part is wrong.

```foundation
fn Read(der Octets) Result<Certificate, String>
```

#### `ReadList`

Reads a list in DER.

```foundation
fn ReadList(der Octets) Result<List, String>
```

#### `ReadRequest`

Reads a request in DER, and checks that it was signed with its own key. What
it asks for is up to the authority.

```foundation
fn ReadRequest(der Octets) Result<Request, String>
```

#### `SystemRoots`

Reads the authorities that the system trusts, from where the usual
distributions of Linux keep them.

```foundation
fn SystemRoots() Result<Pool, String>
```
