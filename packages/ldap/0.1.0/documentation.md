# Foundation API Reference

## Package `ldap`

### Types

#### `Attribute`

One attribute with its values.

```foundation
struct Attribute
```

Fields:

- `Name String`

  Holds the name, such as `mail`.
- `Values Vec<Octets>`

  Holds the values. They are most often texts, but need not be.

##### Methods

###### `Copy`

Returns another one with the same contents.

```foundation
fn Copy(self) Attribute
```

#### `Change`

A change that is ready to be sent.

```foundation
struct Change
```

#### `Compared`

What came of a comparison, and the session to go on with.

```foundation
struct Compared
```

Fields:

- `Session own Session`

  Holds the session for the next step.
- `IsSame bool`

  Tells whether the entry has the value.
- `Refusal Option<Refusal>`

  Holds why the server refused, or nothing when all is well.

#### `Config`

How to reach a server.

```foundation
struct Config
```

Fields:

- `Host String`

  Holds the name or the address of the server.
- `Port u64`

  Holds the port.
- `Protection Protection`

  Tells how the connection is protected.
- `Secure Config`

  Holds the settings of TLS.
- `User String`

  Holds the whole name of who logs in, or nothing for nobody.
- `Password String`

  Holds the password. It must be there when there is a user.
- `Timeout Duration`

  Holds how long each step may take.

##### Methods

###### `Copy`

Returns the same settings once more.

```foundation
fn Copy(self) Config
```

#### `Done`

What became of a change, and the session to go on with.

```foundation
struct Done
```

Fields:

- `Session own Session`

  Holds the session for the next step.
- `Refusal Option<Refusal>`

  Holds why the server refused, or nothing when all is well.

#### `Entry`

One entry of a directory.

```foundation
struct Entry
```

Fields:

- `Name String`

  Holds the whole name, such as `uid=ann,ou=people,dc=example,dc=org`.
- `Attributes Vec<Attribute>`

  Holds the attributes.

##### Methods

###### `All`

Returns all values of an attribute.

```foundation
fn All(self, name String) Vec<Octets>
```

###### `Copy`

Returns another one with the same contents.

```foundation
fn Copy(self) Entry
```

###### `Get`

Returns the first value of an attribute, or nothing when there is none
or it is no text. Capital letters in the name do not matter.

```foundation
fn Get(self, name String) Option<String>
```

#### `Found`

What a search found, and the session to go on with.

```foundation
struct Found
```

Fields:

- `Session own Session`

  Holds the session for the next step.
- `Entries Vec<Entry>`

  Holds the entries that came. There may be some although the server
  refused to send more.
- `Refusal Option<Refusal>`

  Holds why the server refused, or nothing when all is well.

#### `Query`

What to search.

```foundation
struct Query
```

Fields:

- `Base String`

  Holds the name of the entry where the search starts.
- `Scope Scope`

  Tells how deep to search.
- `Filter String`

  Holds which entries are wanted, as in `(&(uid=ann)(mail=*))`. Use
  `Escape` for values from outside.
- `Attributes Vec<String>`

  Holds the names of the wanted attributes. Without any all come, except
  those that the server keeps for itself, which `+` asks for.
- `Most u64`

  Holds how many entries are wanted at most, or zero for all of them.
- `Page u64`

  Holds how many entries come at a time, or zero to ask for all at once.
  Many servers give no more than 1000 otherwise.

#### `Refusal`

Why a server refuses.

```foundation
struct Refusal
```

Fields:

- `Code u64`

  Holds the number of RFC 4511, such as 32 when there is no such entry
  and 49 when the name or the password is wrong.
- `Text String`

  Holds what the server says about it. It may be nothing.
- `Nearest String`

  Holds the nearest entry that is there, or nothing.
- `Elsewhere Vec<String>`

  Holds the addresses of other servers that know more.

##### Methods

###### `Reason`

Returns the refusal in words.

```foundation
fn Reason(self) String
```

#### `Session`

A connection to a server that has let the client in. Every step takes the
session and gives it back while the connection works.

```foundation
struct Session
```

##### Methods

###### `Close`

Says goodbye and ends the connection.

```foundation
fn Close($self) Task<void>
```

###### `Compare`

Asks whether an attribute of an entry has a value, which works for
some that cannot be read.

```foundation
fn Compare($self, name String, label String, value String) Task<Result<own Compared, Error>>
```

###### `Do`

Changes the directory.

```foundation
fn Do($self, $change Change) Task<Result<own Done, Error>>
```

###### `IsSecure`

Tells whether TLS protects the connection.

```foundation
fn IsSecure(self) bool
```

###### `Search`

Searches the directory.

```foundation
fn Search($self, $query Query) Task<Result<own Found, Error>>
```

### Enums

#### `Error`

Why something did not work. The session is over then.

```foundation
enum Error
```

Variants:

- `Network(reason Error)`

  The connection failed.
- `Login(refusal Refusal)`

  The server does not let the client in.
- `Unprotected`

  The server cannot protect the connection.
- `NoPassword`

  There is a user without a password. Servers let such ones in as nobody,
  which programs often take for a good login.
- `BadFilter`

  The filter makes no sense.
- `Protocol`

  What came is not what a server of this kind says.

#### `Protection`

How the connection to the server is protected.

```foundation
enum Protection
```

Variants:

- `Direct`

  TLS starts right away, most often on port 636.
- `Upgrade`

  The connection starts in the clear and must change to TLS before
  anything else. A server that cannot is refused.
- `None`

  There is no TLS. This is for servers on the same machine.

#### `Scope`

Tells how deep to search.

```foundation
enum Scope
```

Variants:

- `Itself`

  Only the entry itself.
- `Children`

  The entries right below it.
- `Below`

  The entry and everything below it.

#### `Step`

One step of a change to an entry.

```foundation
enum Step
```

Variants:

- `Add(values Attribute)`

  Adds values to an attribute.
- `Remove(values Attribute)`

  Removes values, or the whole attribute when none are given.
- `Replace(values Attribute)`

  Puts values in the place of all that are there.

### Functions

#### `Adding`

Adds an entry.

```foundation
fn Adding(entry Entry) Change
```

#### `At`

Returns the settings for a server that changes to TLS, on port 389.

```foundation
fn At(host String) Config
```

#### `Below`

Asks for all entries below a name that pass a filter, 500 at a time.

```foundation
fn Below(base String, filter String) Query
```

#### `Changing`

Changes an entry. All steps are done or none.

```foundation
fn Changing(name String, steps [Step]) Change
```

#### `Deleting`

Deletes an entry, which must have none below it.

```foundation
fn Deleting(name String) Change
```

#### `Escape`

Marks the signs of a value that mean something in a filter, so that words
from outside cannot change what is searched. Do this with every value that
is put into a filter.

```foundation
fn Escape(value String) String
```

#### `EscapeName`

Marks the signs of a value that mean something in the name of an entry.

```foundation
fn EscapeName(value String) String
```

#### `IsFilter`

Tells whether a filter can be read.

```foundation
fn IsFilter(words String) bool
```

#### `NewAttribute`

Makes an attribute with texts.

```foundation
fn NewAttribute(name String, values [String]) Attribute
```

#### `Only`

Asks for one entry by its name.

```foundation
fn Only(name String) Query
```

#### `Open`

Connects to a server, protects the connection and logs in.

```foundation
fn Open($config Config) Task<Result<own Session, Error>>
```

#### `PlainAt`

Returns the settings for a server without TLS, on port 389.

```foundation
fn PlainAt(host String) Config
```

#### `Reason`

Returns an error in words.

```foundation
fn Reason(error Error) String
```

#### `Renaming`

Gives an entry another name. `first` is the first part of it, such as
`uid=ann`, and `parent` the entry to move it below, or nothing to leave it
where it is.

```foundation
fn Renaming(name String, first String, parent String) Change
```

#### `SecureAt`

Returns the settings for a server with TLS from the start, on port 636.

```foundation
fn SecureAt(host String) Config
```

#### `SettingPassword`

Sets the password of somebody, after RFC 3062, so that the server keeps it
in its own way.

```foundation
fn SettingPassword(name String, password String) Change
```
