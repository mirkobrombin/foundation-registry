# Foundation API Reference

## Package `sit.glib`

### Types

#### `CText`

Holds a NUL-terminated copy of a String for native calls.

```foundation
struct CText
```

##### Methods

###### `Pointer`

Returns the text, or null for an absent value.

SAFETY: the pointer is valid only while this CText is alive.

```foundation
fn Pointer(self) *const u8
```

#### `CalendarDate`

Holds a local calendar date.

```foundation
struct CalendarDate
```

Fields:

- `Year i32`

  Holds the year.
- `Month i32`

  Holds the month, 1 to 12.
- `Day i32`

  Holds the day of the month, 1 to 31.

#### `Cell`

Owns a native number shared with the callbacks that hold a CellRef.

```foundation
struct Cell
```

##### Methods

###### `Get`

Returns the number.

```foundation
fn Get(self) u32
```

###### `Ref`

Returns a reference callbacks can capture.

```foundation
fn Ref(self) CellRef
```

#### `CellRef`

Refers to a native number cell without owning it.

It is a plain value, so callbacks can capture it and update the number.

```foundation
struct CellRef
```

##### Methods

###### `Get`

Returns the number.

```foundation
fn Get(self) u32
```

###### `Set`

Replaces the number.

```foundation
fn Set(self, value u32) void
```

#### `ClockTime`

Holds the local wall clock time of day.

```foundation
struct ClockTime
```

Fields:

- `Minutes i32`

  Minutes since local midnight.
- `Seconds i32`

  Seconds into the current minute.

#### `Error`

Describes a failure reported by a native call.

```foundation
struct Error
```

Fields:

- `Domain u32`

  Identifies the error domain.
- `Code i32`

  Holds the code within the domain.
- `Message String`

  Holds the human readable message.

#### `Message`

Carries one queued message: a code and an optional native instance.

```foundation
struct Message
```

Fields:

- `Code u64`

  Identifies the message.
- `Item *void`

  Points at an instance the receiver adopts, or null.

#### `NativeBytes`

Holds a reference to a native GBytes block.

```foundation
struct NativeBytes
```

##### Methods

###### `Pointer`

Returns the GBytes for native calls.

SAFETY: the pointer is valid only while this value is alive.

```foundation
fn Pointer(self) *void
```

#### `NativeError`

Mirrors the native GError layout.

```foundation
struct NativeError
```

Fields:

- `Domain u32`

  Identifies the error domain.
- `Code i32`

  Holds the code within the domain.
- `Message *const u8`

  Points at the message text.

#### `Queue`

Owns a queue of messages.

```foundation
struct Queue
```

##### Methods

###### `Pop`

Takes the next message, if one is waiting.

```foundation
fn Pop(self) Option<Message>
```

###### `Ref`

Returns a reference callbacks can capture.

```foundation
fn Ref(self) QueueRef
```

#### `QueuePost`

Posts messages to a queue from any thread.

It holds only the address of the queue, so a task running on a worker
thread can carry it. The queue must outlive every task that posts.

```foundation
struct QueuePost
```

##### Methods

###### `Push`

Posts a message without an instance and wakes the main loop.

```foundation
fn Push(self, code u64) void
```

#### `QueueRef`

Refers to a message queue without owning it.

It is a plain value, so callbacks can capture it and post messages.

```foundation
struct QueueRef
```

##### Methods

###### `Post`

Returns a handle worker tasks can carry to post messages.

```foundation
fn Post(self) QueuePost
```

###### `Push`

Posts a message with an optional instance and wakes the main loop.

SAFETY: item must be null or a reference the receiver adopts.

```foundation
fn Push(self, code u64, item *void) void
```

### Enums

#### `ChecksumType`

Names a digest computed by GLib.

```foundation
enum ChecksumType
```

Variants:

- `Md5`

  Uses MD5.
- `Sha1`

  Uses SHA-1.
- `Sha256`

  Uses SHA-256.
- `Sha512`

  Uses SHA-512.
- `Sha384`

  Uses SHA-384.

#### `NormalizeMode`

Defines how a Unicode string is transformed in a canonical form,
standardizing such issues as whether a character with an accent is
represented as a base character and combining accent or as a single
precomposed character.

```foundation
enum NormalizeMode
```

Variants:

- `Default`

  The Default value.
- `Nfd`

  The Nfd value.
- `DefaultCompose`

  The DefaultCompose value.
- `Nfc`

  The Nfc value.
- `All`

  The All value.
- `Nfkd`

  The Nfkd value.
- `AllCompose`

  The AllCompose value.
- `Nfkc`

  The Nfkc value.

### Functions

#### `AddIdleCallback`

Runs a C callback when the main loop is idle until it returns zero;
destroy receives data once the source is gone.

SAFETY: data must stay valid until destroy runs.

```foundation
fn AddIdleCallback(priority i32, callback extern c fn(*void) i32, data *void, destroy extern c fn(*void) void) u32
```

#### `AddTimeoutCallback`

Runs a C callback every interval milliseconds until it returns zero;
destroy receives data once the source is gone.

SAFETY: data must stay valid until destroy runs.

```foundation
fn AddTimeoutCallback(priority i32, interval u32, callback extern c fn(*void) i32, data *void, destroy extern c fn(*void) void) u32
```

#### `ComputeChecksum`

Returns the lowercase hexadecimal digest of some bytes.

```foundation
fn ComputeChecksum(kind ChecksumType, data Bytes) Result<String, Error>
```

#### `Dgettext`

Returns the translation of a message in a text domain for the current
language, or the message itself when there is none.

```foundation
fn Dgettext(domain String, message String) String
```

#### `Dngettext`

Returns the translation of a message whose form depends on a count,
in a text domain for the current language.

```foundation
fn Dngettext(domain String, singular String, plural String, count u64) String
```

#### `DuplicateText`

Copies a NUL-terminated text into GLib storage, released with FreeMemory.

SAFETY: the source must be null or a valid NUL-terminated text.

```foundation
fn DuplicateText(source *const u8) *u8
```

#### `ErrorFrom`

Converts and releases a GError.

SAFETY: the pointer must be a GError owned by the caller.

```foundation
fn ErrorFrom(pointer *void) Error
```

#### `FilenameToUri`

Converts an absolute filename to an escaped ASCII-encoded URI, with the path
component following Section 3.3.

```foundation
fn FilenameToUri(filename String, hostname String) Result<String, Error>
```

#### `FormatUtcAsLocal`

Formats a moment of a UTC calendar day in local time.

The moment is given as seconds after midnight UTC of the day, and the
format follows g_date_time_format, such as "%H:%M".

```foundation
fn FormatUtcAsLocal(year i32, month i32, day i32, seconds f64, format String) String
```

#### `FreeMemory`

Releases native storage from GLib.

SAFETY: the pointer must be null or storage GLib allocated, not used
after this call.

```foundation
fn FreeMemory(pointer *void) void
```

#### `FromBool`

Returns the native gboolean for a bool.

```foundation
fn FromBool(value bool) i32
```

#### `GetHomeDir`

Gets the current user's home directory.

```foundation
fn GetHomeDir() String
```

#### `GetHostName`

Return a name for the machine.

```foundation
fn GetHostName() String
```

#### `GetMonotonicTime`

Queries the system monotonic time in microseconds.

```foundation
fn GetMonotonicTime() i64
```

#### `GetRealTime`

Queries the system wall-clock time.

```foundation
fn GetRealTime() i64
```

#### `GetTmpDir`

Gets the directory to use for temporary files.

```foundation
fn GetTmpDir() String
```

#### `GetUserConfigDir`

Returns a base directory in which to store user-specific application
configuration information such as user preferences and settings.

```foundation
fn GetUserConfigDir() String
```

#### `GetUserDataDir`

Returns a base directory in which to access application data such as icons
that is customized for a particular user.

```foundation
fn GetUserDataDir() String
```

#### `GetUserName`

Gets the user name of the current user.

```foundation
fn GetUserName() String
```

#### `GetUserRuntimeDir`

Returns a directory that is unique to the current user on the local system.

```foundation
fn GetUserRuntimeDir() String
```

#### `Getenv`

Returns the value of an environment variable.

```foundation
fn Getenv(variable String) String
```

#### `IdleAddFull`

Adds a function to be called whenever there are no higher priority events
pending.

```foundation
fn IdleAddFull(priority i32, $function fn() bool) u32
```

#### `Iterate`

Runs one iteration of the default main context.

Waits for an event when block is true. Returns true when something ran.

```foundation
fn Iterate(block bool) bool
```

#### `LocalClock`

Reads the local wall clock time of day.

```foundation
fn LocalClock() ClockTime
```

#### `LocalDate`

Returns today's date in the local time zone.

```foundation
fn LocalDate() CalendarDate
```

#### `MarkupEscapeText`

Escapes text so that the markup parser will parse it verbatim.

```foundation
fn MarkupEscapeText(textValue String, length isize) String
```

#### `Md5Hex`

Returns the MD5 digest of a text as lowercase hexadecimal.

```foundation
fn Md5Hex(value String) String
```

#### `NewCText`

Copies a String into native storage for one call.

```foundation
fn NewCText(value String) CText
```

#### `NewCTextOrNull`

Copies a String for a call where an empty value means null.

```foundation
fn NewCTextOrNull(value String) CText
```

#### `NewCell`

Creates a cell holding zero.

```foundation
fn NewCell() Cell
```

#### `NewNativeBytes`

Copies bytes into a new native GBytes block.

```foundation
fn NewNativeBytes(data Bytes) Result<NativeBytes, Error>
```

#### `NewQueue`

Creates an empty message queue.

```foundation
fn NewQueue() Queue
```

#### `NormalizeModeFrom`

Returns the NormalizeMode for a native value.

```foundation
fn NormalizeModeFrom(value i32) NormalizeMode
```

#### `NormalizeModeValue`

Returns the native value of a NormalizeMode.

```foundation
fn NormalizeModeValue(value NormalizeMode) i32
```

#### `ProgramSymbol`

Returns the address of a symbol that the running program or a library it
has loaded exports, or 0 when there is none.

```foundation
fn ProgramSymbol(name String) usize
```

#### `RandomInt`

Returns a random number from the shared GLib generator.

```foundation
fn RandomInt() u32
```

#### `SetApplicationName`

Sets a human-readable name for the application.

```foundation
fn SetApplicationName(applicationName String) void
```

#### `SetPrgname`

Sets the name of the program.

```foundation
fn SetPrgname(prgname String) void
```

#### `Setenv`

Sets an environment variable.

```foundation
fn Setenv(variable String, valueValue String, overwrite bool) bool
```

#### `ShellQuote`

Quotes a string so that the shell (/bin/sh) will interpret the quoted string
to mean @unquoted_string.

```foundation
fn ShellQuote(unquotedString String) String
```

#### `SourceRemove`

Removes the source with the given ID from the default main context.

```foundation
fn SourceRemove(tag u32) bool
```

#### `SpawnWatched`

Starts a command, a program found on PATH followed by its arguments,
without waiting for it.

Exited gets the wait status once the program ends. Returns the process
id, or the error message.

```foundation
fn SpawnWatched($command own Queue<String>, $exited fn(i32) void) Result<i32, String>
```

#### `Strerror`

Returns a string corresponding to the given error code, e.g.

```foundation
fn Strerror(errnum i32) String
```

#### `TextFromFull`

Copies a native string and releases it with g_free.

SAFETY: the pointer must be null or a g_malloc string owned by the caller.

```foundation
fn TextFromFull(pointer *u8) String
```

#### `TextFromPointer`

Copies a NUL-terminated native string; null gives an empty String.

SAFETY: the pointer must be null or a valid NUL-terminated string.

```foundation
fn TextFromPointer(pointer *const u8) String
```

#### `TimeoutAddFull`

Sets a function to be called at regular intervals, with the given priority.

```foundation
fn TimeoutAddFull(priority i32, interval u32, $function fn() bool) u32
```

#### `UnicharIsupper`

Reports whether a character is an upper case letter.

```foundation
fn UnicharIsupper(c u32) bool
```

#### `UnicharTolower`

Converts a character to lower case.

```foundation
fn UnicharTolower(c u32) u32
```

#### `UriEscapeString`

Escapes a string for use in a URI.

```foundation
fn UriEscapeString(unescaped String, reservedCharsAllowed String, allowUtf8 bool) String
```

#### `Usleep`

Pauses the current thread for the given number of microseconds.

```foundation
fn Usleep(microseconds u64) void
```

#### `Utf8Casefold`

Converts a string into a form that is independent of case.

```foundation
fn Utf8Casefold(str String, len isize) String
```

#### `Utf8Collate`

Compares two strings for ordering using the linguistically correct rules for
the [current locale](running.html#locale).

```foundation
fn Utf8Collate(str1 String, str2 String) i32
```

#### `Utf8Normalize`

Converts a string into canonical form, standardizing such issues as whether a
character with an accent is represented as a base character and combining
accent or as a single precomposed character.

```foundation
fn Utf8Normalize(str String, len isize, mode NormalizeMode) String
```

#### `Utf8Strdown`

Converts all Unicode characters in the string that have a case to lowercase.

```foundation
fn Utf8Strdown(str String, len isize) String
```

#### `Utf8Strup`

Converts all Unicode characters in the string that have a case to uppercase.

```foundation
fn Utf8Strup(str String, len isize) String
```

#### `UuidStringRandom`

Generates a random UUID (RFC 4122 version 4) as a string.

```foundation
fn UuidStringRandom() String
```

#### `VariantHandle`

Makes a floating GVariant handle, an index into the file descriptors
sent with a D-Bus call.

SAFETY: the caller sinks or passes on the floating reference.

```foundation
fn VariantHandle(index i32) *void
```

#### `VariantTypeText`

Returns a GVariant type as text, such as "as", or an empty text for a null
type.

SAFETY: kind is null or a GVariantType that stays valid during the call.

```foundation
fn VariantTypeText(kind *const void) String
```

#### `ZeroedMemory`

Returns zeroed native storage of a size, released with FreeMemory.

SAFETY: the caller owns the storage and releases it exactly once.

```foundation
fn ZeroedMemory(size usize) *u8
```
