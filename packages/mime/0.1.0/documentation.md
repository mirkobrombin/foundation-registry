# Foundation API Reference

## Package `mime`

### Types

#### `Address`

Somebody who sends or gets a message.

```foundation
struct Address
```

Fields:

- `Name String`

  Holds the name for people, or nothing.
- `Mail String`

  Holds the address, such as `anna@example.com`.

##### Methods

###### `Copy`

Returns another one with the same contents.

```foundation
fn Copy(self) Address
```

###### `Text`

Returns the address as a header holds it.

```foundation
fn Text(self) String
```

#### `Attachment`

A file that goes with a message.

```foundation
struct Attachment
```

Fields:

- `Name String`

  Holds the name for the reader.
- `Type String`

  Holds the type, such as `application/pdf`.
- `Data Octets`

  Holds the contents.
- `Id String`

  Holds an id, by which the web page of the message shows the file as
  `cid:id`. When it is empty, the file is one to save.

##### Methods

###### `Copy`

Returns another one with the same contents.

```foundation
fn Copy(self) Attachment
```

#### `Field`

A value with settings behind it, such as `text/plain; charset=utf-8`.

```foundation
struct Field
```

Fields:

- `Value String`

  Holds the value in small letters.
- `Parameters Vec<Header>`

  Holds the settings, with small letters in their names.

##### Methods

###### `Add`

Adds a setting.

```foundation
fn Add(&self, name String, value String) void
```

###### `Get`

Returns a setting, or nothing.

```foundation
fn Get(self, name String) String
```

###### `Text`

Returns the field as a header holds it.

```foundation
fn Text(self) String
```

#### `Header`

One line at the top of a message.

```foundation
struct Header
```

Fields:

- `Name String`

  Holds the name, such as `Subject`. Capital letters do not matter.
- `Value String`

  Holds the value as it was sent, in one line.

##### Methods

###### `Copy`

Returns another one with the same contents.

```foundation
fn Copy(self) Header
```

#### `Headers`

The lines at the top of a message or of a part, in order.

```foundation
struct Headers
```

##### Methods

###### `Add`

Adds one at the end. The value is written as it is, so use
`EncodeWords` for letters that are not ASCII.

```foundation
fn Add(&self, name String, value String) void
```

###### `Addresses`

Returns the addresses of a line, such as `To`.

```foundation
fn Addresses(self, name String) Vec<Address>
```

###### `Copy`

Returns another one with the same contents.

```foundation
fn Copy(self) Headers
```

###### `Each`

Calls a function for each one, in order.

```foundation
fn Each(self, visit fn(Header) void) void
```

###### `Get`

Returns the value of the first one with a name for people to read, or
nothing. Letters that are not ASCII have been turned into words of ASCII
for the way, and are letters again here.

```foundation
fn Get(self, name String) String
```

###### `Len`

Counts them.

```foundation
fn Len(self) usize
```

###### `Raw`

Returns the value of the first one with a name, as it was sent.

```foundation
fn Raw(self, name String) Option<String>
```

###### `Remove`

Removes all with a name.

```foundation
fn Remove(&self, name String) void
```

#### `Letter`

A message to send.

```foundation
struct Letter
```

Fields:

- `From Address`

  Holds who sends it.
- `To Vec<Address>`

  Holds who gets it.
- `Cc Vec<Address>`

  Holds who gets it too, for all to see.
- `Bcc Vec<Address>`

  Holds who gets it without the others knowing. It is not in the message,
  but `Recipients` has it.
- `ReplyTo Vec<Address>`

  Holds where answers go, if not to the sender.
- `Subject String`

  Holds the subject.
- `Text String`

  Holds the words, or nothing.
- `Html String`

  Holds the same as a web page, or nothing.
- `Attachments Vec<Attachment>`

  Holds the files.
- `Headers Headers`

  Holds more headers. Their values are written as people read them.
- `Date Option<Stamp>`

  Holds when it was written, or nothing for now.
- `Id String`

  Holds its id without the angle brackets, or nothing to make one.

##### Methods

###### `Recipients`

Returns the addresses of all who get it, each once.

```foundation
fn Recipients(self) Vec<String>
```

###### `Write`

Returns the message as it goes on its way, in lines of ASCII. Fails when
an address or a header holds what it must not.

```foundation
fn Write(self) Result<Octets, String>
```

#### `Part`

A message, or a part of one.

```foundation
struct Part
```

Fields:

- `Headers Headers`

  Holds the lines at the top.
- `Data Octets`

  Holds the contents, already unpacked. It is empty when there are parts.
- `Parts Vec<Part>`

  Holds the parts within, in order.

##### Methods

###### `CountAttachments`

Counts the files.

```foundation
fn CountAttachments(self) usize
```

###### `EachLeaf`

Calls a function for each part that has no parts itself, in order.

```foundation
fn EachLeaf(self, visit fn(Part) void) void
```

###### `FileName`

Returns the name of the file, or nothing. It is only a hint: never use
it as a path.

```foundation
fn FileName(self) String
```

###### `Find`

Returns the words to show in a type, such as `text/plain` or
`text/html`, or nothing when the message has none.

```foundation
fn Find(self, type String) Option<String>
```

###### `Id`

Returns the id by which a web page in the message names the part, or
nothing.

```foundation
fn Id(self) String
```

###### `IsAttachment`

Tells that the part is a file for the reader, and not to be shown.

```foundation
fn IsAttachment(self) bool
```

###### `Text`

Returns the contents as words, for types that start with `text/`.

```foundation
fn Text(self) Option<String>
```

###### `Type`

Returns the type of the contents in small letters, such as
`text/plain`.

```foundation
fn Type(self) String
```

### Functions

#### `DecodeBase64`

Reads base64 as letters carry it: in lines, and with signs that do not
belong to it left out.

```foundation
fn DecodeBase64(data Octets) Octets
```

#### `DecodeQuoted`

Reads quoted-printable, where `=C3` stands for a byte and `=` at the end of
a line joins it with the next one.

```foundation
fn DecodeQuoted(data Octets) Octets
```

#### `DecodeWords`

Turns the words of a header that stand for other letters, such as
`=?utf-8?q?caf=C3=A9?=`, into these letters. All else stays as it is.

```foundation
fn DecodeWords(value String) String
```

#### `EncodeBase64`

Writes base64 in lines of 76 signs.

```foundation
fn EncodeBase64(data Octets) Octets
```

#### `EncodeQuoted`

Writes quoted-printable, with lines of 76 signs at most.

```foundation
fn EncodeQuoted(data Octets) Octets
```

#### `EncodeWords`

Turns words with letters that are not ASCII into words of ASCII. Others stay
as they are.

```foundation
fn EncodeWords(value String) String
```

#### `Named`

Makes an address with a name.

```foundation
fn Named(name String, mail String) Address
```

#### `NewAttachment`

Makes a file to save.

```foundation
fn NewAttachment(name String, type String, data Octets) Attachment
```

#### `NewField`

Makes a field without settings.

```foundation
fn NewField(value String) Field
```

#### `NewHeaders`

Makes an empty list.

```foundation
fn NewHeaders() Headers
```

#### `NewLetter`

Makes a message without words. Set them, and all else, afterwards.

```foundation
fn NewLetter(from Address, subject String) Letter
```

#### `ParseAddresses`

Reads a list of addresses as headers hold them, with names, comments and
groups. What is no address is left out.

```foundation
fn ParseAddresses(value String) Vec<Address>
```

#### `ParseField`

Reads a value with settings. Long values may come in numbered pieces, and
other letters with the name of their set, as RFC 2231 has it.

```foundation
fn ParseField(value String) Field
```

#### `Read`

Reads a message. It never fails, for mail has all kinds of mistakes: what it
cannot understand stays as it is.

```foundation
fn Read(data Octets) Part
```

#### `To`

Makes an address without a name.

```foundation
fn To(mail String) Address
```
