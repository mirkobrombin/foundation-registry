# Foundation API Reference

## Package `sinty.identity`

### Types

#### `Parsed`

What a message made by this package says: its kind and the byte
offset where each of its fields starts.

```foundation
struct Parsed
```

Fields:

- `Kind String`

  Holds the kind: poll, approve, enroll or revoke.
- `Fields i32`

  Counts the fields.
- `Last u64`

  Holds where the last field starts.

### Functions

#### `Acts`

Reports whether signing a message acts for the person, as the Go
original's device.Acts decides: allowing a sign-in, trusting a device or
revoking one does, polling and refusing do not, and anything that is
not a message of this package does.

```foundation
fn Acts(data Bytes) bool
```

#### `ApproveMessage`

Writes the message a device signs to allow or refuse a sign-in.

```foundation
fn ApproveMessage(issuer String, approval String, nonce String, client String, number String, allow bool) own Bytes
```

#### `EnrollMessage`

Writes the message a device signs to trust a new device.

```foundation
fn EnrollMessage(issuer String, enrollment String, newDevice String) own Bytes
```

#### `Parse`

Reads the kind and fields of a message made by this package, as the Go
original's device.Parse reads them; nothing when it is not one.

```foundation
fn Parse(data Bytes) Option<Parsed>
```

#### `PollMessage`

Writes the message a device signs to ask for what waits for it.

```foundation
fn PollMessage(issuer String, device String, at i64) own Bytes
```

#### `RevokeMessage`

Writes the message a device signs to revoke a device.

```foundation
fn RevokeMessage(issuer String, target String, at i64) own Bytes
```
