# Foundation API Reference

## Package `password`

### Types

#### `Cost`

How much work it is to try a password with Argon2id.

```foundation
struct Cost
```

Fields:

- `Memory u32`

  Holds the memory in KiB.
- `Passes u32`

  Holds how often the memory is passed over.
- `Lanes u32`

  Holds how many lanes work side by side.

### Enums

#### `Outcome`

Tells how checking a password went.

```foundation
enum Outcome
```

Variants:

- `Right`

  The password is right.
- `Weak`

  The password is right, but its hash takes less work than `Hash` asks for
  now. Hash the password again and keep the new text.
- `Wrong`

  The password is wrong.
- `Unreadable`

  The hash cannot be read, or asks for too much work.

### Functions

#### `Hash`

Hashes a password to keep it, with the usual cost and a random salt. The text
holds all that is needed to check it, such as
`$argon2id$v=19$m=19456,t=2,p=1$...$...`.

```foundation
fn Hash(password String) Result<String, String>
```

#### `HashWith`

Hashes a password with another cost.

```foundation
fn HashWith(password String, cost Cost) Result<String, String>
```

#### `Pretend`

Works on a password as `Verify` would, and forgets it. Call it when nobody
has the name that was given, so that the time does not tell.

```foundation
fn Pretend(password String) void
```

#### `Usual`

Returns the cost that `Hash` uses: 19 MiB, two passes and one lane, which
takes some tens of milliseconds and is what OWASP recommends at least.

```foundation
fn Usual() Cost
```

#### `Verify`

Checks a password with a hash. It reads what `Hash` makes, what other
programs make with Argon2id, and `$pbkdf2-sha256$i=...$salt$hash`.

```foundation
fn Verify(password String, hash String) Outcome
```

#### `VerifyWith`

Checks a password, and calls a hash weak that took less work than some cost.

```foundation
fn VerifyWith(password String, hash String, cost Cost) Outcome
```
