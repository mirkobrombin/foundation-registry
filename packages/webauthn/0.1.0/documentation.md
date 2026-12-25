# Foundation API Reference

## Package `webauthn`

### Types

#### `Credential`

The key of a user, as the site keeps it.

```foundation
struct Credential
```

Fields:

- `ID Octets`

  Holds the name of the credential.
- `Key Octets`

  Holds the public key as the device wrote it.
- `Counter u64`

  Counts the logins, for devices that count.
- `CanBackUp bool`

  Tells whether the key may be on more than one device, as passkeys are.
- `IsBackedUp bool`

  Tells whether it is.
- `Model Octets`

  Holds the 16 bytes that name the model of the device, or zeros.
- `Proof String`

  Holds the form of the proof of who made the device, mostly `none`.

##### Methods

###### `Copy`

Returns the same credential again.

```foundation
fn Copy(self) Credential
```

###### `JSON`

Writes the credential as JSON, to store it.

```foundation
fn JSON(self) String
```

#### `Login`

A login that was right.

```foundation
struct Login
```

Fields:

- `Credential Credential`

  Holds the credential with its new counter. Store it.
- `IsVerified bool`

  Tells whether the device asked for a finger, a face or a number.

#### `Site`

A site that users sign in to.

```foundation
struct Site
```

Fields:

- `ID String`

  Holds the domain that the keys are for, such as `example.org`. It holds
  for its subdomains too, and can never be changed.
- `Name String`

  Holds the name to show.
- `Origins Vec<String>`

  Holds the origins that the pages may have, such as
  `https://example.org`.
- `Frames Vec<String>`

  Holds the origins of other sites that may show the pages in a frame.
- `NeedsVerification bool`

  Tells whether the device must ask for a finger, a face or a number. It is
  true at first, for otherwise whoever holds the device can sign in.
- `Makers Pool`

  Holds the authorities of the makers of devices. When there are some, a
  new device must prove that one of them stands behind it.

##### Methods

###### `Creation`

Returns the options for `parseCreationOptionsFromJSON` of the browser, to
make a new credential. The ones that the user has already are left out.

```foundation
fn Creation(self, user User, challenge Octets, known Vec<Credential>) String
```

###### `Login`

Checks what the browser returned for a login with a credential. Find the
credential by `LoginID`, and make sure that it belongs to the user.

```foundation
fn Login(self, response String, challenge Octets, credential Credential) Result<Login, String>
```

###### `Register`

Checks what the browser returned for a new credential, which is the JSON
of the `PublicKeyCredential`, and returns the credential to store. The
challenge is the one that this user was given. Take each only once.

```foundation
fn Register(self, response String, challenge Octets) Result<Credential, String>
```

###### `Request`

Returns the options for `parseRequestOptionsFromJSON` of the browser, to
sign in with one of some credentials. Without any the browser lets the
user choose among all for the site.

```foundation
fn Request(self, challenge Octets, allowed Vec<Credential>) String
```

#### `User`

Who a new credential is for.

```foundation
struct User
```

Fields:

- `ID Octets`

  Holds up to 64 bytes that name the user for good. Use random ones, and
  nothing that tells who it is.
- `Name String`

  Holds the name to sign in with, such as an address.
- `DisplayName String`

  Holds the name to show.

### Functions

#### `LoginID`

Returns the name of the credential that an answer is for, to find it among
the stored ones.

```foundation
fn LoginID(response String) Option<Octets>
```

#### `LoginUser`

Returns the bytes that name the user in an answer, when the device sends
them. It does so when the user chose the credential without a name.

```foundation
fn LoginUser(response String) Option<Octets>
```

#### `NewChallenge`

Returns 32 random bytes for one request. Keep them with the session, and take
them away with the first answer.

```foundation
fn NewChallenge() Octets
```

#### `NewSite`

Describes a site by its domain, with pages at `https://` and the domain.

```foundation
fn NewSite(id String, name String) Site
```

#### `ParseCredential`

Reads a credential that `JSON` wrote.

```foundation
fn ParseCredential(source String) Result<Credential, String>
```
