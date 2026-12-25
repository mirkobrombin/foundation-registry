# Foundation API Reference

## Package `otp`

### Types

#### `Secret`

A secret that is shared with the application of a user, and how codes are
made of it.

```foundation
struct Secret
```

Fields:

- `Algorithm Algorithm`

  Holds the digest in use.
- `Digits u64`

  Holds how many digits a code has.
- `Period u64`

  Holds the seconds for which a code of the clock is good.

##### Methods

###### `At`

Returns the code for a counter, as RFC 4226 makes it.

```foundation
fn At(self, counter u64) String
```

###### `AtTime`

Returns the code for a time in seconds since 1970, as RFC 6238 makes
it.

```foundation
fn AtTime(self, seconds u64) String
```

###### `Text`

Returns the secret in base32, for a user who types it in.

```foundation
fn Text(self) String
```

###### `URI`

Returns the address that applications read from a QR code. The issuer
names the service and the account its user.

```foundation
fn URI(self, issuer String, account String) String
```

###### `Verify`

Checks a code against a time and as many periods before and after it as
`drift` allows for clocks that differ. It returns the counter of the
code. Keep it and pass it as `last` next time, so that no code works
twice; pass zero the first time.

```foundation
fn Verify(self, code String, seconds u64, drift u64, last u64) Option<u64>
```

### Enums

#### `Algorithm`

Names the digest that codes are made with.

```foundation
enum Algorithm
```

Variants:

- `SHA1`

  SHA-1, which nearly every application expects.
- `SHA256`

  SHA-256.
- `SHA512`

  SHA-512.

### Functions

#### `New`

Makes a new secret of 20 random bytes, as RFC 4226 advises.

```foundation
fn New() Result<Secret, String>
```

#### `Of`

Makes a secret of its bytes, with six digits, thirty seconds and SHA-1 as
nearly every application expects. The fields can be changed after.

```foundation
fn Of(data Bytes) Secret
```

#### `Parse`

Reads a secret in base32, in any case and with blanks or dashes in it.

```foundation
fn Parse(value String) Option<Secret>
```
