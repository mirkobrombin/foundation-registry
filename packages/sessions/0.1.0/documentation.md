# Foundation API Reference

## Package `sessions`

### Types

#### `Session`

What a program knows about a person while they use it: texts by name.

```foundation
struct Session
```

##### Methods

###### `At`

Returns the text of a name.

```foundation
fn At(self, name String) Option<String>
```

###### `Copy`

Returns the same session again.

```foundation
fn Copy(self) Session
```

###### `Each`

Visits the names with their texts.

```foundation
fn Each(self, visit fn(String, String) void) void
```

###### `Remove`

Takes a name out.

```foundation
fn Remove(&self, name String) void
```

###### `Set`

Sets the text of a name.

```foundation
fn Set(&self, name String, value String) void
```

###### `Take`

Returns a text and takes it out, as for a message that is shown once.

```foundation
fn Take(&self, name String) Option<String>
```

###### `Text`

Writes the session as JSON, to keep it elsewhere.

```foundation
fn Text(self) String
```

#### `Store`

Keeps sessions in the memory of a program, under identifiers that nobody can
guess. It holds only the hashes of the identifiers, so what it holds opens no
session.

```foundation
struct Store
```

##### Methods

###### `At`

Returns a session and notes that it was used, or nothing when there is
none or it is over.

```foundation
fn At(&self, name String, now u64) Option<Session>
```

###### `Begin`

Begins a session and returns its identifier, for a cookie. Times are
seconds since 1970.

```foundation
fn Begin(&self, session Session, now u64) String
```

###### `Clean`

Forgets the sessions that are over, and returns how many there were. Call
it now and then.

```foundation
fn Clean(&self, now u64) usize
```

###### `End`

Ends a session, as when a person signs out.

```foundation
fn End(&self, name String) void
```

###### `EndAll`

Ends every session in which a key has a value, as all those of a person
whose password changed. Returns how many there were.

```foundation
fn EndAll(&self, key String, value String) usize
```

###### `Len`

Counts the sessions, those that are over included until `Clean`.

```foundation
fn Len(self) usize
```

###### `Renew`

Gives a session another identifier and returns it. Do this whenever a
person signs in, so that nobody can plant an identifier on them first.

```foundation
fn Renew(&self, name String, now u64) Option<String>
```

###### `Set`

Puts a changed session in place of the one with an identifier. Returns
false when that is not there.

```foundation
fn Set(&self, name String, session Session, now u64) bool
```

### Functions

#### `New`

Makes a store whose sessions end after some seconds without use, and after
some more in any case. Half an hour and half a day are common.

```foundation
fn New(idle u64, whole u64) Store
```

#### `NewName`

Draws an identifier of 32 random bytes.

```foundation
fn NewName() String
```

#### `NewSession`

Makes a session that holds nothing yet.

```foundation
fn NewSession() Session
```

#### `Parse`

Reads a session that `Text` wrote.

```foundation
fn Parse(source String) Option<Session>
```
