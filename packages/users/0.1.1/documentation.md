# Foundation API Reference

## Package `users`

### Types

#### `Group`

A group, as Go's os/user describes it.

```foundation
struct Group
```

Fields:

- `Gid String`

  Holds the group id in decimal.
- `Name String`

  Holds the group name.

#### `User`

A user account, as Go's os/user describes it.

```foundation
struct User
```

Fields:

- `Uid String`

  Holds the user id in decimal.
- `Gid String`

  Holds the primary group id in decimal.
- `Username String`

  Holds the login name.
- `Name String`

  Holds the full name: the gecos field up to its first comma.
- `HomeDir String`

  Holds the home directory.

### Functions

#### `Atoi`

Parses a decimal integer as Go's strconv.Atoi does on a 64-bit system,
failing in its words.

```foundation
fn Atoi(value String) Result<i64, String>
```

#### `GroupIds`

Lists the ids of the groups a user is a member of, the primary group
included, as Go's User.GroupIds does.

```foundation
fn GroupIds(user User) Result<List, String>
```

#### `Lookup`

Looks a user up by login name, failing in the words of Go's os/user.

```foundation
fn Lookup(username String) Result<User, String>
```

#### `LookupGroup`

Looks a group up by name, failing in the words of Go's os/user.

```foundation
fn LookupGroup(name String) Result<Group, String>
```

#### `LookupGroupId`

Looks a group up by group id given in decimal, failing in the words of
Go's os/user.

```foundation
fn LookupGroupId(gid String) Result<Group, String>
```

#### `LookupId`

Looks a user up by user id given in decimal, failing in the words of
Go's os/user.

```foundation
fn LookupId(uid String) Result<User, String>
```

#### `ShadowPassword`

Returns the password field of a user's shadow entry: a hash, `*` for
no password, or a hash after `!` for a locked account. The caller needs
the right to read /etc/shadow.

```foundation
fn ShadowPassword(username String) Result<String, String>
```
