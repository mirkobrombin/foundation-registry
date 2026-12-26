# Foundation API Reference

## Package `s3`

### Types

#### `Ask`

Something to ask of the service. The methods of `Handle` make these, and this
is for what they do not know.

```foundation
struct Ask
```

Fields:

- `Method String`

  Holds the method, such as `GET`.
- `Name String`

  Holds the name of the object. When it is empty, this is about the bucket.
- `Headers Headers`

  Holds the lines before the body.
- `Body Octets`

  Holds what is sent.

##### Methods

###### `Add`

Adds a parameter, whose value may be empty.

```foundation
fn Add(&self, name String, value String) void
```

#### `Client`

Asks a service over connections that it keeps.

```foundation
struct Client
```

Fields:

- `Handle Handle`

  Asks for objects.

##### Methods

###### `Close`

Closes the connections. It waits until all clones of the handle are gone.

```foundation
fn Close($self) Task<void>
```

#### `Config`

Tells where the objects are, and who asks for them.

```foundation
struct Config
```

Fields:

- `Endpoint String`

  Holds the address of the service, such as
  `https://ACCOUNT.r2.cloudflarestorage.com`. It may have a path.
- `Region String`

  Holds the region that goes into the signatures, such as `eu-west-1`.
  Services without regions name one, and often it is `auto`.
- `Bucket String`

  Holds the name of the bucket.
- `Key String`

  Holds the name of the key. When it is empty, nothing is signed, which
  suits buckets that anybody can read.
- `Secret String`

  Holds the secret of the key.
- `Token String`

  Holds the token of a key that is only valid for some time, and is empty
  for others.
- `IsInHost bool`

  Tells whether the bucket goes before the host, as Amazon wants it for new
  buckets. Otherwise it goes into the path, which all other services know.
- `Part usize`

  Counts the bytes of a part when something is written in parts. There can
  be 10000 of them, and most services want at least 5 MiB for each.
- `Lanes usize`

  Counts the parts that are sent at the same time. All of them are in
  memory.
- `Tries usize`

  Counts how many times something is tried when the service is busy or the
  connection is lost.
- `Limit usize`

  Counts the bytes that `Get` takes at most.
- `Web Config`

  Tells how to connect.

##### Methods

###### `Copy`

Returns the same settings again.

```foundation
fn Copy(self) Config
```

#### `Folder`

The start of some names.

```foundation
struct Folder
```

Fields:

- `Name String`

  Holds the start with its separator.

#### `Handle`

Asks for objects, any number at the same time. Give each task a clone of it.

```foundation
struct Handle
```

##### Methods

###### `Clone`

Returns another handle to the same bucket.

```foundation
fn Clone(self) Handle
```

###### `Copy`

Copies an object to another name, within the service. The bucket is that
of the first one, and the copy comes into the bucket of this handle.

```foundation
fn Copy(self, bucket String, from String, to String) Task<Result<void, Error>>
```

###### `Create`

Makes the bucket.

```foundation
fn Create(self) Task<Result<void, Error>>
```

###### `Delete`

Deletes an object. It is no error when there is none.

```foundation
fn Delete(self, name String) Task<Result<void, Error>>
```

###### `DeleteAll`

Deletes any number of objects, and returns those that are still there.

```foundation
fn DeleteAll(self, $names Receiver<String>) Task<Result<Vec<Kept>, Error>>
```

###### `Do`

Asks for something that has no method of its own.

```foundation
fn Do(self, $ask Ask) Task<Result<Response, Error>>
```

###### `Drop`

Deletes the bucket, which must be empty.

```foundation
fn Drop(self) Task<Result<void, Error>>
```

###### `Get`

Gets an object that fits in memory.

```foundation
fn Get(self, name String) Task<Result<Object, Error>>
```

###### `GetPart`

Gets some bytes of an object, from a place on. There may be fewer.

```foundation
fn GetPart(self, name String, from u64, count u64) Task<Result<Object, Error>>
```

###### `In`

Returns a handle to another bucket of the same service.

```foundation
fn In(self, bucket String) Handle
```

###### `IsThere`

Tells whether the bucket is there. It is an error when it belongs to
somebody else.

```foundation
fn IsThere(self) Task<Result<bool, Error>>
```

###### `Link`

Makes an address with which anybody can do one thing for some seconds, up
to a week. The headers of the request have to be the same as here.

```foundation
fn Link(self, ask Ask, seconds u64) Result<String, Error>
```

###### `Look`

Tells about an object without getting it.

```foundation
fn Look(self, name String) Task<Result<Info, Error>>
```

###### `Page`

Gets up to 1000 objects whose names start with a text. With a separator
such as `/`, it gives those of one folder and the names of the folders in
it. The last value is `Next` of the page before, or empty.

```foundation
fn Page(self, start String, separator String, next String) Task<Result<Page, Error>>
```

###### `Put`

Puts an object there, in place of any other with this name. The kind is
such as `text/plain`. Returns the tag.

```foundation
fn Put(self, name String, kind String, data Octets) Task<Result<String, Error>>
```

###### `PutWith`

Puts an object there with headers, such as `Cache-Control`, some of the
user as `x-amz-meta-color`, or conditions as `If-None-Match`.
Several spaces in a value become one.

```foundation
fn PutWith(self, name String, $headers Headers, data Octets) Task<Result<String, Error>>
```

###### `Read`

Reads an object of any size. When the connection is lost, it goes on
from there with another one, as long as the object is still the same.

```foundation
fn Read(self, name String) Reading
```

###### `Walk`

Gives all objects whose names start with a text, however many there are.

```foundation
fn Walk(self, start String) Walk
```

###### `Write`

Writes an object of any size, whose bytes come piece by piece. A small
one is put there at once, and a larger one in parts. The object is only
there when all has come, and when that fails nothing stays behind.
Returns the tag.

```foundation
fn Write(self, name String, $headers Headers, $pieces Receiver<Feed>) Task<Result<String, Error>>
```

#### `Info`

What is known of an object.

```foundation
struct Info
```

Fields:

- `Name String`

  Holds the name.
- `Size u64`

  Counts the bytes.
- `Tag String`

  Holds the tag, with its quotes, which is another one after each change.
- `Kind String`

  Holds the kind, such as `image/png`. Lists do not tell it.
- `Changed i64`

  Holds the seconds from 1970 to the last change.
- `Headers Headers`

  Holds all headers, among them those of the user, whose names start with
  `x-amz-meta-`. Lists do not tell them.

#### `Kept`

An object that could not be deleted.

```foundation
struct Kept
```

Fields:

- `Name String`

  Holds its name.
- `Code String`

  Holds the reason in one word, such as `AccessDenied`.
- `Message String`

  Holds the reason for people.

#### `Object`

An object with what is in it.

```foundation
struct Object
```

Fields:

- `Info Info`

  Tells about the object.
- `Data Octets`

  Holds its bytes.

#### `Page`

Some of the objects of a bucket.

```foundation
struct Page
```

Fields:

- `Objects Vec<Info>`

  Holds the objects, in the order of their names.
- `Folders Vec<Folder>`

  Holds what the names have in common up to the next separator, when there
  is one. These are like folders.
- `Next Option<String>`

  Holds where the next page starts, if this is not the last one.

#### `Reading`

An object that is read piece by piece.

```foundation
struct Reading
```

Fields:

- `Pieces Receiver<Piece>`

  Gives the pieces, in order.
- `Working Task<void>`

  Holds the task that reads. Keep it as long as `Pieces`.

#### `Refusal`

What the service says when it does not do something.

```foundation
struct Refusal
```

Fields:

- `Status u64`

  Holds the number of the answer, such as 404.
- `Code String`

  Holds the reason in one word, such as `NoSuchKey`. It is empty when the
  service gives none, as for `Look`.
- `Message String`

  Holds the reason for people.
- `Request String`

  Holds the number under which the service remembers this, for its support.
- `Region String`

  Holds the region of the bucket, when the service says that it is another.

#### `Walk`

All objects of a bucket whose names start in the same way.

```foundation
struct Walk
```

Fields:

- `Entries Receiver<Entry>`

  Gives the objects, in the order of their names.
- `Walking Task<void>`

  Holds the task that asks for them. Keep it as long as `Entries`.

### Enums

#### `Entry`

An object, or the end of them.

```foundation
enum Entry
```

Variants:

- `Object(info Info)`

  Holds an object.
- `End`

  Tells that there are no more. This is the last one.
- `Failed(error Error)`

  Tells what went wrong. This is the last one.

#### `Error`

Tells why something did not work.

```foundation
enum Error
```

Variants:

- `Invalid(reason String)`

  It cannot be asked as it is, for the reason given.
- `Refused(refusal Refusal)`

  The service does not do it.
- `Network(error Error)`

  The service was not reached, or left early.
- `Damaged(reason String)`

  The service does not answer as it should, for the reason given.

#### `Piece`

A piece of an object that is read.

```foundation
enum Piece
```

Variants:

- `Info(info Info)`

  Tells about the object. This comes first.
- `Data(data Octets)`

  Holds some bytes.
- `End`

  Tells that all has come. This is the last piece.
- `Failed(error Error)`

  Tells what went wrong. This is the last piece.

### Functions

#### `At`

Returns the usual settings for a bucket. The key and its secret come after.

```foundation
fn At(endpoint String, region String, bucket String) Config
```

#### `IsChanged`

Tells whether a condition such as `If-None-Match` was not met.

```foundation
fn IsChanged(error Error) bool
```

#### `IsMissing`

Tells whether the object, or the bucket, does not exist.

```foundation
fn IsMissing(error Error) bool
```

#### `NewAsk`

Starts something to ask about an object, or about the bucket when the name is
empty.

```foundation
fn NewAsk(method String, name String) Ask
```

#### `Open`

Makes a client. It connects when there is something to ask, so a wrong key
only shows then.

```foundation
fn Open(config Config) Result<own Client, Error>
```

#### `Reason`

Returns an error in words.

```foundation
fn Reason(error Error) String
```
