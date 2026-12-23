# Foundation API Reference

## Package `strata.catalog`

### Functions

#### `Digest`

```foundation
fn Digest(data Bytes) String
```

#### `Publish`

```foundation
fn Publish(root RootWriter, name String, value String) bool
```

#### `ReadRecord`

```foundation
fn ReadRecord(dir String, name String) String
```

#### `Resolve`

```foundation
fn Resolve(dir String, id String) String
```

#### `ValidId`

```foundation
fn ValidId(id String) bool
```

#### `Verified`

```foundation
fn Verified(dir String, hash String) Result<own Bytes, Error>
```
