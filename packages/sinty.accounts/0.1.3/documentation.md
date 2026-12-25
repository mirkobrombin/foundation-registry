# Foundation API Reference

## Package `sinty.accounts`

### Types

#### `Database`

The accounts of a system and the rules that tell the people among them.

```foundation
struct Database
```

Fields:

- `Root String`

  Names the root directory the files are read under.
- `AdminGroups List`

  Lists the administrator groups, in order of preference.
- `UIDMin u32`

  Holds the lowest id of a person.
- `UIDMax u32`

  Holds the highest id of a person.

##### Methods

###### `AdminGroup`

Names the administrator group the system has, the first one when it
has none of them.

```foundation
fn AdminGroup(self) String
```

###### `Humans`

Reads the accounts of people.

```foundation
fn Humans(self) Result<Users, String>
```

###### `Load`

Reads every account, sorted by id.

```foundation
fn Load(self) Result<Users, String>
```

#### `Extensions`

The interfaces whose properties the user objects carry beside their
own: the parental controls ones, then those the description files of a
directory add.

```foundation
struct Extensions
```

##### Methods

###### `Find`

Finds a property of an interface, or -1.

```foundation
fn Find(self, interface String, name String) i32
```

###### `Has`

Reports whether an interface is one of them.

```foundation
fn Has(self, interface String) bool
```

###### `InterfaceAt`

Names the interface at a position.

```foundation
fn InterfaceAt(self, index i32) String
```

###### `KindAt`

Returns the signature of the property at a position.

```foundation
fn KindAt(self, index i32) String
```

###### `Len`

Counts the interfaces.

```foundation
fn Len(self) i32
```

###### `NameAt`

Names the property at a position.

```foundation
fn NameAt(self, index i32) String
```

###### `Properties`

Lists the positions of the properties of an interface, in the order
they were described.

```foundation
fn Properties(self, interface String) List
```

###### `Value`

Returns the value of the property at a position from what the
record stores for it: a value written by `Encoded`, else GVariant
text, else the default of the property.

```foundation
fn Value(self, index i32, stored String) Shape
```

###### `WritableAt`

Reports whether the property at a position may be written.

```foundation
fn WritableAt(self, index i32) bool
```

#### `Record`

The settings of one user in groups of keys, as a key file under
/var/lib/AccountsService/users holds them.

```foundation
struct Record
```

##### Methods

###### `Delete`

Removes a key.

```foundation
fn Delete(&self, group String, key String) void
```

###### `Get`

Returns the value of a key, or nothing.

```foundation
fn Get(self, group String, key String) String
```

###### `Groups`

Lists the groups, sorted.

```foundation
fn Groups(self) List
```

###### `Has`

Reports whether a key has a value.

```foundation
fn Has(self, group String, key String) bool
```

###### `Keys`

Lists the keys of a group, sorted.

```foundation
fn Keys(self, group String) List
```

###### `Set`

Sets the value of a key.

```foundation
fn Set(&self, group String, key String, value String) void
```

###### `Text`

Writes the record as a key file: the user's group first, then the
others sorted, with their keys sorted and a blank line between
groups.

```foundation
fn Text(self) String
```

#### `Service`

The accounts service: the manager object and one object for each
person, and for each account someone asked for.

```foundation
struct Service
```

##### Methods

###### `Deadline`

Returns how many milliseconds the loop may wait before calling
`Due`, or -1 when it may wait without limit.

```foundation
fn Deadline(self) i64
```

###### `Descriptor`

Returns the descriptor to wait on for changes to the account files,
or -1 while there is none. It changes after `Readable` and `Due`.

```foundation
fn Descriptor(self) i32
```

###### `Due`

Tries again what waited for the time `Deadline` gave.

```foundation
fn Due(&self, &bus Bus) void
```

###### `Exports`

Reports whether an object of the service lives at a path.

```foundation
fn Exports(self, path String) bool
```

###### `Follow`

Starts following the account files, reading them again when one of
them changed.

```foundation
fn Follow(&self, &bus Bus) void
```

###### `Handle`

Answers a call to an object of the service. A call whose check needs
polkit waits for its answer, which `Returned` takes.

```foundation
fn Handle(&self, &bus Bus, call Message) void
```

###### `Paths`

Lists the paths of the objects the service exports.

```foundation
fn Paths(self) List
```

###### `Readable`

Takes what the descriptor of `Descriptor` holds.

```foundation
fn Readable(&self, &bus Bus) void
```

###### `Returned`

Takes the answer to a question asked of polkit and goes on with the
call that waited for it. Reports whether the answer was for one.

```foundation
fn Returned(&self, &bus Bus, reply Message) bool
```

###### `Stale`

Reports whether the account files changed since they were last read.

```foundation
fn Stale(self) bool
```

###### `Start`

Reads the accounts for the first time and makes the objects of the
people among them.

```foundation
fn Start(&self, &bus Bus) void
```

###### `Waiting`

Reports whether calls wait for polkit.

```foundation
fn Waiting(self) bool
```

#### `Store`

Where the settings and the icons of the users are kept.

```foundation
struct Store
```

Fields:

- `Dir String`

  Names the directory of the key files.
- `Icons String`

  Names the directory of the icons.

##### Methods

###### `IconPath`

Returns the path of a user's icon.

```foundation
fn IconPath(self, name String) String
```

###### `InstallIcon`

Installs the bytes of an icon for a user and returns its path.

```foundation
fn InstallIcon(self, name String, data Bytes) Result<String, String>
```

###### `Load`

Reads a user's settings; a user with none has an empty record.

```foundation
fn Load(self, name String) Result<Record, String>
```

###### `Remove`

Removes a user's settings and icon.

```foundation
fn Remove(self, name String) Result<void, String>
```

###### `Rename`

Moves a user's settings and icon to a new name.

```foundation
fn Rename(self, old String, name String) Result<void, String>
```

###### `Save`

Writes a user's settings so a reader sees the old ones or the new.

```foundation
fn Save(self, name String, record Record) Result<void, String>
```

#### `Tools`

Runs the shadow tools that change the user database, found in PATH.

```foundation
struct Tools
```

Fields:

- `DB Database`

  Holds the database the administrator group is read from.

##### Methods

###### `Create`

Creates an account with a home, a bash shell, an optional full name
and, for an administrator, the administrator group.

```foundation
fn Create(self, name String, realName String, admin bool) Result<void, String>
```

###### `Delete`

Deletes an account, with its files when asked.

```foundation
fn Delete(self, name String, removeFiles bool) Result<void, String>
```

###### `ExpireNow`

Makes an account change its password at the next login.

```foundation
fn ExpireNow(self, name String) Result<void, String>
```

###### `Rename`

Gives an account a new login name.

```foundation
fn Rename(self, old String, name String) Result<void, String>
```

###### `SetAdmin`

Adds an account to the administrator group or takes it out.

```foundation
fn SetAdmin(self, name String, admin bool) Result<void, String>
```

###### `SetHash`

Sets the password hash of an account.

```foundation
fn SetHash(self, name String, hash String) Result<void, String>
```

###### `SetHome`

Moves the home directory of an account.

```foundation
fn SetHome(self, name String, home String) Result<void, String>
```

###### `SetLocked`

Locks or unlocks the password of an account.

```foundation
fn SetLocked(self, name String, locked bool) Result<void, String>
```

###### `SetRealName`

Sets the full name of an account.

```foundation
fn SetRealName(self, name String, realName String) Result<void, String>
```

###### `SetShell`

Sets the login shell of an account.

```foundation
fn SetShell(self, name String, shell String) Result<void, String>
```

#### `User`

One account of the user database.

```foundation
struct User
```

Fields:

- `Name String`

  Holds the login name.
- `UID u32`

  Holds the user id.
- `GID u32`

  Holds the primary group id.
- `RealName String`

  Holds the full name: the first comma field of the comment.
- `Home String`

  Holds the home directory.
- `Shell String`

  Holds the login shell.
- `Hash String`

  Holds the password hash, from the shadow file when it has the user.
- `Admin bool`

  Tells that the user is root or in an administrator group.
- `Aging List`

  Holds the six aging fields of the shadow file, from the day of the
  last change to the day the account expires, -1 where one is empty,
  all 0 when the shadow file lacks the user.

##### Methods

###### `AgingAt`

Returns an aging field, or 0 past the last.

```foundation
fn AgingAt(self, index i32) i64
```

###### `Human`

Reports whether the account belongs to a person: an id in the range
and a shell that lets one log in.

```foundation
fn Human(self, low u32, high u32) bool
```

###### `Locked`

Reports whether the password is locked.

```foundation
fn Locked(self) bool
```

###### `PasswordMode`

Tells how the user logs in: 2 with no password, 0 with one.

```foundation
fn PasswordMode(self) i32
```

#### `Users`

The accounts of a system, sorted by id, accounts with the same id in
the order the file lists them.

```foundation
struct Users
```

##### Methods

###### `At`

Returns the account at a position.

```foundation
fn At(self, index i32) User
```

###### `FindID`

Returns the position of the first account with an id, or -1.

```foundation
fn FindID(self, id u32) i32
```

###### `FindName`

Returns the position of the first account with a name, or -1.

```foundation
fn FindName(self, name String) i32
```

###### `Humans`

Returns the accounts of people.

```foundation
fn Humans(self, low u32, high u32) Users
```

###### `IDAt`

Returns the id of the account at a position.

```foundation
fn IDAt(self, index i32) u32
```

###### `Len`

Counts the accounts.

```foundation
fn Len(self) i32
```

### Functions

#### `BusName`

Names the bus name of the service.

```foundation
fn BusName() String
```

#### `Encoded`

Writes a value the way the reference stores the value of a property:
`dbus:` and, in standard base64, a signal whose body is the value as a
variant.

```foundation
fn Encoded(value Shape) Option<String>
```

#### `LoadExtensions`

Loads the interfaces: the built-in ones, then those described by the
`.xml` files of a directory, in the order of their names. A file over a
megabyte or one that is not XML is passed over, as is an interface
already known, one whose name has no dot, and one with no property left.

```foundation
fn LoadExtensions(directory String) Extensions
```

#### `ManagerPath`

Names the path of the manager object.

```foundation
fn ManagerPath() String
```

#### `NewDatabase`

Creates the database of a system under a root directory, reading the
id range of people from its login.defs.

```foundation
fn NewDatabase(root String) Database
```

#### `NewRecord`

Creates an empty record.

```foundation
fn NewRecord() Record
```

#### `NewService`

Creates the service of a system under a root directory, with the
extension interfaces of a directory. Nothing is read until `Start`.

```foundation
fn NewService(root String, interfaces String) own Service
```

#### `NewStore`

Creates the store under a root directory.

```foundation
fn NewStore(root String) Store
```

#### `NoUsers`

Creates an empty list of accounts.

```foundation
fn NoUsers() Users
```

#### `ParseRecord`

Reads a key file.

```foundation
fn ParseRecord(content String) Result<Record, String>
```

#### `UserGroup`

Names the group of a record that holds the settings of the user.

```foundation
fn UserGroup() String
```

#### `UserInterface`

Names the interface of the user objects.

```foundation
fn UserInterface() String
```

#### `UserPath`

Returns the path of the object of a user.

```foundation
fn UserPath(uid u32) String
```

#### `ValidHash`

Reports whether a password hash fits the shadow file.

```foundation
fn ValidHash(hash String) bool
```

#### `ValidName`

Reports whether a login name is one the tools accept.

```foundation
fn ValidName(name String) bool
```

#### `ValidRealName`

Reports whether a full name fits the comment field of passwd.

```foundation
fn ValidRealName(name String) bool
```

#### `Version`

Names the version the manager reports.

```foundation
fn Version() String
```
