# Foundation API Reference

## Package `download`

### Types

#### `Part`

One answer of a server: all of a resource or a range of it.

```foundation
struct Part
```

Fields:

- `Body own Bytes`

  Holds the bytes received.
- `Total u64`

  Counts the bytes of the whole resource, or is zero when the server
  did not say.
- `Partial bool`

  Tells that the server sent only the range asked for.
- `Validator String`

  Identifies this version of the resource on the server, or is empty.

### Enums

#### `Error`

Why a download did not complete.

```foundation
enum Error
```

Variants:

- `BadAddress`

  The address is not an absolute HTTPS address.
- `Connection`

  The secure connection could not be made or was refused.
- `Timeout`

  The server did not answer in time.
- `Status(code i32)`

  The server answered with a status that is not a success.
- `Redirects`

  The server kept redirecting.
- `TooLarge`

  The answer did not fit the size the caller allowed.
- `Protocol`

  The server sent something other than what was asked.
- `Storage`

  The destination could not be written.

### Functions

#### `Attempts`

How many times one range is asked for before the download gives up.

```foundation
fn Attempts() i32
```

#### `Describe`

Returns a sentence for an error.

```foundation
fn Describe(error Error) String
```

#### `Fetch`

Asks for the bytes first to last of a resource, following redirects.
With last at zero the whole resource is asked for.

```foundation
task Fetch($url String, first u64, last u64, limit u64) Result<Part, Error>
```

#### `FetchTo`

Downloads a resource into a file, a range at a time, and reports how many
bytes the file holds. A range that fails is asked for again, up to
`Attempts` times. A download cut short resumes from `destination.tmp`
when the server still serves the same version of the resource.

```foundation
task FetchTo($url String, $destination String) Result<u64, Error>
```

#### `FetchToAtMost`

Downloads like `FetchTo`, but gives up with `TooLarge`, keeping nothing,
as soon as the resource is known to hold more than limit bytes.

```foundation
task FetchToAtMost($url String, $destination String, limit u64) Result<u64, Error>
```

#### `PartSize`

The longest range asked for in one request.

```foundation
fn PartSize() u64
```

#### `Retryable`

Reports whether asking again may help: the connection failed, or the
server said it was busy.

```foundation
fn Retryable(error Error) bool
```
