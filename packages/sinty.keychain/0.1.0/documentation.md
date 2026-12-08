# Foundation API Reference

## Package `sinty.keychain`

### Types

#### `SecretKey`

Names a secret in the system keychain: the schema of the application,
such as "dev.sinty.leafs.Ssh", and the attributes that tell its
secrets apart, as name and value pairs.

```foundation
struct SecretKey
```

Fields:

- `Schema String`

  Holds the schema name.
- `Attributes List`

  Holds the attributes as name, value, name, value.

### Functions

#### `ClearSecret`

Removes the secrets stored under a key. done tells whether any was
removed.

```foundation
fn ClearSecret(key SecretKey, $done fn(bool) void) void
```

#### `LookupSecret`

Reads a secret from the keychain. done gets the secret, or nothing when
the keychain holds none or cannot be reached.

```foundation
fn LookupSecret(key SecretKey, $done fn(Option<String>) void) void
```

#### `NewSecretKey`

Creates a key for a schema with one attribute.

```foundation
fn NewSecretKey(schema String, name String, value String) SecretKey
```

#### `StoreSecret`

Saves a secret in the default keychain collection, replacing the one
stored under the same key. label is what keychain managers show. done
tells whether it was saved.

```foundation
fn StoreSecret(key SecretKey, label String, secret String, $done fn(bool) void) void
```
