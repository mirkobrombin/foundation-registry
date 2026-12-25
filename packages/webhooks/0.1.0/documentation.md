# Foundation API Reference

## Package `webhooks`

### Types

#### `Signer`

Checks messages, and signs them, with the secrets that both sides know.

```foundation
struct Signer
```

##### Methods

###### `AddOld`

Adds a former secret. Messages signed with it are still taken.

```foundation
fn AddOld(&self, secret Octets) void
```

###### `Allow`

Sets how many seconds a message may be off, 300 unless this is called.

```foundation
fn Allow(&self, seconds u64) void
```

###### `Check`

Checks the headers `webhook-id`, `webhook-timestamp` and
`webhook-signature` of Standard Webhooks, which Svix and many others
send. Remember the identifier to notice a message that comes twice.

```foundation
fn Check(self, id String, timestamp String, signature String, body Bytes, now u64) Result<void, Refusal>
```

###### `CheckGitHub`

Checks the header `X-Hub-Signature-256` that GitHub sends. It has no
time, so remember `X-GitHub-Delivery` to notice a message that comes
twice.

```foundation
fn CheckGitHub(self, signature String, body Bytes) Result<void, Refusal>
```

###### `CheckSlack`

Checks the headers `X-Slack-Request-Timestamp` and `X-Slack-Signature`.

```foundation
fn CheckSlack(self, timestamp String, signature String, body Bytes, now u64) Result<void, Refusal>
```

###### `CheckStripe`

Checks the header `Stripe-Signature`.

```foundation
fn CheckStripe(self, signature String, body Bytes, now u64) Result<void, Refusal>
```

###### `Sign`

Returns the header `webhook-signature` of Standard Webhooks. The headers
`webhook-id` and `webhook-timestamp` hold the same identifier and the
same seconds since 1970.

```foundation
fn Sign(self, id String, moment u64, body Bytes) String
```

### Enums

#### `Refusal`

Tells why a message is not trusted.

```foundation
enum Refusal
```

Variants:

- `Unreadable`

  A header is missing or cannot be read.
- `WrongTime`

  The message is older or newer than the clock allows.
- `WrongSignature`

  No signature fits. The message was changed, or somebody else sent it.

### Functions

#### `New`

Makes a signer of a secret as bytes, as GitHub, Stripe and Slack use it: the
bytes are those of the text itself.

```foundation
fn New(secret Octets) Signer
```

#### `NewSecret`

Draws a secret for Standard Webhooks.

```foundation
fn NewSecret() String
```

#### `ParseSecret`

Reads a secret of Standard Webhooks, which is base64 after `whsec_`.

```foundation
fn ParseSecret(secret String) Option<Octets>
```
