# Foundation API Reference

## Package `androidlog`

### Types

#### `Logger`

Writes lines to the Android log under one tag, where logcat shows them.
Lines are dropped while logd cannot be reached, and the socket is
opened again on the next line.

```foundation
struct Logger
```

##### Methods

###### `Debug`

```foundation
fn Debug(&self, message String) void
```

###### `Error`

```foundation
fn Error(&self, message String) void
```

###### `Info`

```foundation
fn Info(&self, message String) void
```

###### `Warn`

```foundation
fn Warn(&self, message String) void
```

###### `Write`

```foundation
fn Write(&self, priority Priority, message String) void
```

### Enums

#### `Priority`

The priorities logcat shows a line with.

```foundation
enum Priority
```

Variants:

- `Verbose`
- `Debug`
- `Info`
- `Warn`
- `Error`
- `Fatal`

### Functions

#### `NewLogger`

Returns a logger that writes under `tag`.

```foundation
fn NewLogger(tag String) own Logger
```

#### `Record`

Returns the datagram logd takes for one line on the main buffer: log
id, thread id and the time in seconds and nanoseconds, then the
priority, the tag and the message, both ending in NUL.

```foundation
fn Record(priority Priority, tag String, message String, seconds u64, nanoseconds u64) Option<own Bytes>
```
