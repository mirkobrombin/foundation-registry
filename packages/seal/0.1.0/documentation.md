# Foundation API Reference

## Package `seal`

### Types

#### `Keys`

The keys that texts are signed and sealed with.

```foundation
struct Keys
```

##### Methods

###### `AddOld`

Adds a secret that was used before. Texts made with it are still opened,
but new ones are made with the first.

```foundation
fn AddOld(&self, secret Octets) Result<void, String>
```

###### `Open`

Returns the text that `Sign` made something of, or nothing when it was
changed, is for another purpose or is over.

```foundation
fn Open(self, purpose String, signed String, now u64) Option<String>
```

###### `Seal`

Encrypts a text, so that nobody without the keys can read or change it.
What was said of `Sign` goes for this too.

```foundation
fn Seal(self, purpose String, value String, until u64) String
```

###### `Sign`

Signs a text, which stays readable. The result opens only for the same
purpose, such as the name of a cookie, and until a second since 1970.
Zero stands for no end.

```foundation
fn Sign(self, purpose String, value String, until u64) String
```

###### `Unseal`

Returns the text that `Seal` hid, or nothing when it was changed, is for
another purpose or is over.

```foundation
fn Unseal(self, purpose String, sealed String, now u64) Option<String>
```

### Functions

#### `NewKeys`

Makes keys of a secret with at least 32 bytes that only the program knows.
They must be random, as from `NewSecret`, and not a password.

```foundation
fn NewKeys(secret Octets) Result<Keys, String>
```

#### `NewSecret`

Draws a random secret of 32 bytes, to keep in the settings of a program.

```foundation
fn NewSecret() Octets
```
