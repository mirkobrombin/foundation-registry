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

#### `CTextList`

Holds a null-terminated vector of native texts, as GLib takes a
gchar** or a GStrv.

```foundation
struct CTextList
```

##### Methods

###### `Pointer`

Returns the vector, ended by a null entry.

SAFETY: the pointer is valid only while this list is alive; callers
must not release it.

```foundation
fn Pointer(self) **u8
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

#### `DateTime`

Holds a reference to a GLib GDateTime, for calls that take or give
one.

```foundation
struct DateTime
```

##### Methods

###### `DayOfMonth`

Returns the day of the month, 1 to 31.

```foundation
fn DayOfMonth(self) i32
```

###### `Month`

Returns the month, 1 to 12.

```foundation
fn Month(self) i32
```

###### `Pointer`

Returns the GDateTime pointer.

SAFETY: the pointer is valid only while this value lives; callers
must not release it.

```foundation
fn Pointer(self) *void
```

###### `Year`

Returns the year.

```foundation
fn Year(self) i32
```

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

#### `KeyFile`

Holds a GLib key file: groups of key and value pairs in the .ini
format of desktop entries.

```foundation
struct KeyFile
```

##### Methods

###### `GetGroups`

Returns the group names in file order.

```foundation
fn GetGroups(self) own List<String>
```

###### `GetString`

Returns the raw value of key in group, escapes resolved.

```foundation
fn GetString(self, group String, key String) Result<String, Error>
```

###### `GetStringList`

Returns the list value of key in group.

```foundation
fn GetStringList(self, group String, key String) Result<own List<String>, Error>
```

###### `HasGroup`

Reports whether the file has group.

```foundation
fn HasGroup(self, group String) bool
```

###### `HasKey`

Reports whether group holds key; a missing group is an error.

```foundation
fn HasKey(self, group String, key String) Result<bool, Error>
```

###### `LoadFromData`

Replaces the content with the key file held in data.

```foundation
fn LoadFromData(self, data String, flags u32) Result<void, Error>
```

###### `LoadFromFile`

Replaces the content with the key file at path.

```foundation
fn LoadFromFile(self, path String, flags u32) Result<void, Error>
```

###### `Pointer`

Returns the GKeyFile for native calls.

SAFETY: the pointer is valid only while this value is alive.

```foundation
fn Pointer(self) *void
```

###### `SaveToFile`

Writes the content to path, replacing the file atomically.

```foundation
fn SaveToFile(self, path String) Result<void, Error>
```

###### `SetString`

Sets key in group to value, creating both when missing.

```foundation
fn SetString(self, group String, key String, value String) void
```

###### `SetStringList`

Sets key in group to a list of values.

```foundation
fn SetStringList(self, group String, key String, values [String]) void
```

###### `SetStringListOf`

Sets key in group to the values of a list, in order.

```foundation
fn SetStringListOf(self, group String, key String, $values own List<String>) void
```

###### `ToData`

Returns the content in the key file format.

```foundation
fn ToData(self) String
```

#### `LocalTime`

Holds a moment read in the local time zone.

```foundation
struct LocalTime
```

Fields:

- `Year i32`

  Holds the year.
- `Month i32`

  Holds the month, 1 to 12.
- `Day i32`

  Holds the day of the month, 1 to 31.
- `Hour i32`

  Holds the hour, 0 to 23.
- `Minute i32`

  Holds the minute, 0 to 59.
- `Second i32`

  Holds the second, 0 to 59.
- `DayOfWeek i32`

  Holds the day of the week, 1 for Monday to 7 for Sunday.
- `UnixSeconds i64`

  Holds the seconds since the Unix epoch.

#### `MatchInfo`

Walks the matches of one Regex.Match call.

```foundation
struct MatchInfo
```

##### Methods

###### `Fetch`

Returns the text of a group of the current match; group 0 is the whole
match. An unmatched group gives an empty value.

```foundation
fn Fetch(self, group i32) Option<String>
```

###### `FetchNamed`

Returns the text of a named group of the current match.

```foundation
fn FetchNamed(self, name String) Option<String>
```

###### `FetchPos`

Returns the byte offsets of a group of the current match, start
inclusive and end exclusive, or -1 for an unmatched group.

```foundation
fn FetchPos(self, group i32) Option<MatchSpan>
```

###### `MatchCount`

Returns the number of groups in the current match, the whole match
counted as group 0, or -1 when there is no match.

```foundation
fn MatchCount(self) i32
```

###### `Matches`

Reports whether the current position holds a match.

```foundation
fn Matches(self) bool
```

###### `Next`

Moves to the next match; returns false when there is none.

```foundation
fn Next(self) Result<bool, Error>
```

#### `MatchSpan`

Locates a group inside the subject, in bytes.

```foundation
struct MatchSpan
```

Fields:

- `Start i32`

  Holds the first byte of the group.
- `End i32`

  Holds the byte after the group.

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

#### `NativeLogField`

Mirrors the native GLogField layout.

```foundation
struct NativeLogField
```

Fields:

- `Key *const u8`

  Points at the field name.
- `Value *const u8`

  Points at the field value.
- `Length isize`

  Holds the value length, -1 for a terminated string.

#### `NativeLogFields`

Holds the fields g_log sends, in native order.

```foundation
struct NativeLogFields
```

Fields:

- `Api NativeLogField`

  Marks the record as coming from the g_log API.
- `Message NativeLogField`

  Holds the message text.
- `Priority NativeLogField`

  Holds the syslog priority.
- `Domain NativeLogField`

  Holds the log domain, present only when one is given.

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

###### `Pop`

Takes the next message, if one is waiting.

```foundation
fn Pop(self) Option<Message>
```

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

###### `Waiting`

Tells whether a message is waiting.

```foundation
fn Waiting(self) bool
```

#### `Regex`

Holds a compiled GLib regular expression (PCRE2 syntax).

```foundation
struct Regex
```

##### Methods

###### `IsMatch`

Reports whether the subject contains a match.

```foundation
fn IsMatch(self, subject String, matchOptions u32) bool
```

###### `Match`

Searches the subject; the result reports the first match and walks the
following ones.

```foundation
fn Match(self, subject String, matchOptions u32) MatchInfo
```

###### `Pattern`

Returns the pattern the expression was compiled from.

```foundation
fn Pattern(self) String
```

###### `Replace`

Replaces every match; the replacement may reference groups as \1 or
\g<name>.

```foundation
fn Replace(self, subject String, replacement String, matchOptions u32) Result<String, Error>
```

###### `ReplaceLiteral`

Replaces every match with the replacement taken literally.

```foundation
fn ReplaceLiteral(self, subject String, replacement String, matchOptions u32) Result<String, Error>
```

#### `RegexHit`

The places one match covers, group 0 being the whole match.

```foundation
struct RegexHit
```

##### Methods

###### `End`

Returns the byte after the whole match.

```foundation
fn End(self) i32
```

###### `Groups`

Counts the groups the match reached, the whole match included.

```foundation
fn Groups(self) i32
```

###### `Span`

Returns where a group matched, or nothing when it took no part.

```foundation
fn Span(self, group i32) Option<MatchSpan>
```

###### `Start`

Returns the first byte of the whole match.

```foundation
fn Start(self) i32
```

#### `RegexSubject`

A text copied once in native form, so many expressions can search it
without copying it again.

```foundation
struct RegexSubject
```

##### Methods

###### `Length`

Returns the length of the text in bytes.

```foundation
fn Length(self) i32
```

#### `TextInput`

A bounded, zero-terminated buffer for a native text reader.

```foundation
struct TextInput
```

##### Methods

###### `Decode`

Rejects embedded NUL bytes and replaces incomplete UTF-8 sequences.

```foundation
fn Decode(self, length usize) Option<String>
```

###### `Pointer`

Borrows the buffer for one synchronous read.

SAFETY: write no more than the original capacity before Decode.

```foundation
fn Pointer(self) *u8
```

#### `Uri`

Holds a parsed absolute URI.

```foundation
struct Uri
```

##### Methods

###### `Fragment`

Returns the fragment, or an empty value.

```foundation
fn Fragment(self) String
```

###### `Host`

Returns the host, or an empty value.

```foundation
fn Host(self) String
```

###### `Path`

Returns the path, possibly empty.

```foundation
fn Path(self) String
```

###### `Port`

Returns the port, or -1 when the URI has none.

```foundation
fn Port(self) i32
```

###### `Query`

Returns the query, or an empty value.

```foundation
fn Query(self) String
```

###### `Scheme`

Returns the scheme, in lower case.

```foundation
fn Scheme(self) String
```

###### `String`

Returns the URI as a string.

```foundation
fn String(self) String
```

###### `Userinfo`

Returns the user information, or an empty value.

```foundation
fn Userinfo(self) String
```

### Enums

#### `BookmarkFileError`

Error codes returned by bookmark file parsing.

```foundation
enum BookmarkFileError
```

Variants:

- `InvalidUri`

  The InvalidUri value.
- `InvalidValue`

  The InvalidValue value.
- `AppNotRegistered`

  The AppNotRegistered value.
- `UriNotFound`

  The UriNotFound value.
- `Read`

  The Read value.
- `UnknownEncoding`

  The UnknownEncoding value.
- `Write`

  The Write value.
- `FileNotFound`

  The FileNotFound value.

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

#### `ConvertError`

Error codes returned by character set conversion routines.

```foundation
enum ConvertError
```

Variants:

- `NoConversion`

  The NoConversion value.
- `IllegalSequence`

  The IllegalSequence value.
- `Failed`

  The Failed value.
- `PartialInput`

  The PartialInput value.
- `BadUri`

  The BadUri value.
- `NotAbsolutePath`

  The NotAbsolutePath value.
- `NoMemory`

  The NoMemory value.
- `EmbeddedNul`

  The EmbeddedNul value.

#### `DateDMY`

This enumeration isn't used in the API, but may be useful if you need to mark
a number as a day, month, or year.

```foundation
enum DateDMY
```

Variants:

- `Day`

  The Day value.
- `Month`

  The Month value.
- `Year`

  The Year value.

#### `DateMonth`

Enumeration representing a month; values are %G_DATE_JANUARY,
%G_DATE_FEBRUARY, etc.

```foundation
enum DateMonth
```

Variants:

- `BadMonth`

  The BadMonth value.
- `January`

  The January value.
- `February`

  The February value.
- `March`

  The March value.
- `April`

  The April value.
- `May`

  The May value.
- `June`

  The June value.
- `July`

  The July value.
- `August`

  The August value.
- `September`

  The September value.
- `October`

  The October value.
- `November`

  The November value.
- `December`

  The December value.

#### `DateWeekday`

Enumeration representing a day of the week; %G_DATE_MONDAY, %G_DATE_TUESDAY,
etc.

```foundation
enum DateWeekday
```

Variants:

- `BadWeekday`

  The BadWeekday value.
- `Monday`

  The Monday value.
- `Tuesday`

  The Tuesday value.
- `Wednesday`

  The Wednesday value.
- `Thursday`

  The Thursday value.
- `Friday`

  The Friday value.
- `Saturday`

  The Saturday value.
- `Sunday`

  The Sunday value.

#### `ErrorType`

The possible errors, used in the @v_error field of #GTokenValue, when the
token is a %G_TOKEN_ERROR.

```foundation
enum ErrorType
```

Variants:

- `Unknown`

  The Unknown value.
- `UnexpEof`

  The UnexpEof value.
- `UnexpEofInString`

  The UnexpEofInString value.
- `UnexpEofInComment`

  The UnexpEofInComment value.
- `NonDigitInConst`

  The NonDigitInConst value.
- `DigitRadix`

  The DigitRadix value.
- `FloatRadix`

  The FloatRadix value.
- `FloatMalformed`

  The FloatMalformed value.

#### `FileError`

Values corresponding to @errno codes returned from file operations on UNIX.

```foundation
enum FileError
```

Variants:

- `Exist`

  The Exist value.
- `Isdir`

  The Isdir value.
- `Acces`

  The Acces value.
- `Nametoolong`

  The Nametoolong value.
- `Noent`

  The Noent value.
- `Notdir`

  The Notdir value.
- `Nxio`

  The Nxio value.
- `Nodev`

  The Nodev value.
- `Rofs`

  The Rofs value.
- `Txtbsy`

  The Txtbsy value.
- `Fault`

  The Fault value.
- `Loop`

  The Loop value.
- `Nospc`

  The Nospc value.
- `Nomem`

  The Nomem value.
- `Mfile`

  The Mfile value.
- `Nfile`

  The Nfile value.
- `Badf`

  The Badf value.
- `Inval`

  The Inval value.
- `Pipe`

  The Pipe value.
- `Again`

  The Again value.
- `Intr`

  The Intr value.
- `Io`

  The Io value.
- `Perm`

  The Perm value.
- `Nosys`

  The Nosys value.
- `Failed`

  The Failed value.

#### `IOChannelError`

Error codes returned by #GIOChannel operations.

```foundation
enum IOChannelError
```

Variants:

- `Fbig`

  The Fbig value.
- `Inval`

  The Inval value.
- `Io`

  The Io value.
- `Isdir`

  The Isdir value.
- `Nospc`

  The Nospc value.
- `Nxio`

  The Nxio value.
- `Overflow`

  The Overflow value.
- `Pipe`

  The Pipe value.
- `Failed`

  The Failed value.

#### `IOError`

#GIOError is only used by the deprecated functions g_io_channel_read(),
g_io_channel_write(), and g_io_channel_seek().

```foundation
enum IOError
```

Variants:

- `None`

  The None value.
- `Again`

  The Again value.
- `Inval`

  The Inval value.
- `Unknown`

  The Unknown value.

#### `IOStatus`

Statuses returned by most of the #GIOFuncs functions.

```foundation
enum IOStatus
```

Variants:

- `Error`

  The Error value.
- `Normal`

  The Normal value.
- `Eof`

  The Eof value.
- `Again`

  The Again value.

#### `KeyFileError`

Error codes returned by key file parsing.

```foundation
enum KeyFileError
```

Variants:

- `UnknownEncoding`

  The UnknownEncoding value.
- `Parse`

  The Parse value.
- `NotFound`

  The NotFound value.
- `KeyNotFound`

  The KeyNotFound value.
- `GroupNotFound`

  The GroupNotFound value.
- `InvalidValue`

  The InvalidValue value.

#### `LogWriterOutput`

Return values from #GLogWriterFuncs to indicate whether the given log entry
was successfully handled by the writer, or whether there was an error in
handling it (and hence a fallback writer should be used).

```foundation
enum LogWriterOutput
```

Variants:

- `Handled`

  The Handled value.
- `Unhandled`

  The Unhandled value.

#### `MarkupError`

Error codes returned by markup parsing.

```foundation
enum MarkupError
```

Variants:

- `BadUtf8`

  The BadUtf8 value.
- `Empty`

  The Empty value.
- `Parse`

  The Parse value.
- `UnknownElement`

  The UnknownElement value.
- `UnknownAttribute`

  The UnknownAttribute value.
- `InvalidContent`

  The InvalidContent value.
- `MissingAttribute`

  The MissingAttribute value.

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

#### `NumberParserError`

Error codes returned by functions converting a string to a number.

```foundation
enum NumberParserError
```

Variants:

- `Invalid`

  The Invalid value.
- `OutOfBounds`

  The OutOfBounds value.

#### `OnceStatus`

The possible statuses of a one-time initialization function controlled by a
#GOnce struct.

```foundation
enum OnceStatus
```

Variants:

- `Notcalled`

  The Notcalled value.
- `Progress`

  The Progress value.
- `Ready`

  The Ready value.

#### `OptionArg`

The #GOptionArg enum values determine which type of extra argument the
options expect to find.

```foundation
enum OptionArg
```

Variants:

- `None`

  The None value.
- `String`

  The String value.
- `Int`

  The Int value.
- `Callback`

  The Callback value.
- `Filename`

  The Filename value.
- `StringArray`

  The StringArray value.
- `FilenameArray`

  The FilenameArray value.
- `Double`

  The Double value.
- `Int64`

  The Int64 value.

#### `OptionError`

Error codes returned by option parsing.

```foundation
enum OptionError
```

Variants:

- `UnknownOption`

  The UnknownOption value.
- `BadValue`

  The BadValue value.
- `Failed`

  The Failed value.

#### `RegexError`

Error codes returned by regular expressions functions.

```foundation
enum RegexError
```

Variants:

- `Compile`

  The Compile value.
- `Optimize`

  The Optimize value.
- `Replace`

  The Replace value.
- `Match`

  The Match value.
- `Internal`

  The Internal value.
- `StrayBackslash`

  The StrayBackslash value.
- `MissingControlChar`

  The MissingControlChar value.
- `UnrecognizedEscape`

  The UnrecognizedEscape value.
- `QuantifiersOutOfOrder`

  The QuantifiersOutOfOrder value.
- `QuantifierTooBig`

  The QuantifierTooBig value.
- `UnterminatedCharacterClass`

  The UnterminatedCharacterClass value.
- `InvalidEscapeInCharacterClass`

  The InvalidEscapeInCharacterClass value.
- `RangeOutOfOrder`

  The RangeOutOfOrder value.
- `NothingToRepeat`

  The NothingToRepeat value.
- `UnrecognizedCharacter`

  The UnrecognizedCharacter value.
- `PosixNamedClassOutsideClass`

  The PosixNamedClassOutsideClass value.
- `UnmatchedParenthesis`

  The UnmatchedParenthesis value.
- `InexistentSubpatternReference`

  The InexistentSubpatternReference value.
- `UnterminatedComment`

  The UnterminatedComment value.
- `ExpressionTooLarge`

  The ExpressionTooLarge value.
- `MemoryError`

  The MemoryError value.
- `VariableLengthLookbehind`

  The VariableLengthLookbehind value.
- `MalformedCondition`

  The MalformedCondition value.
- `TooManyConditionalBranches`

  The TooManyConditionalBranches value.
- `AssertionExpected`

  The AssertionExpected value.
- `UnknownPosixClassName`

  The UnknownPosixClassName value.
- `PosixCollatingElementsNotSupported`

  The PosixCollatingElementsNotSupported value.
- `HexCodeTooLarge`

  The HexCodeTooLarge value.
- `InvalidCondition`

  The InvalidCondition value.
- `SingleByteMatchInLookbehind`

  The SingleByteMatchInLookbehind value.
- `InfiniteLoop`

  The InfiniteLoop value.
- `MissingSubpatternNameTerminator`

  The MissingSubpatternNameTerminator value.
- `DuplicateSubpatternName`

  The DuplicateSubpatternName value.
- `MalformedProperty`

  The MalformedProperty value.
- `UnknownProperty`

  The UnknownProperty value.
- `SubpatternNameTooLong`

  The SubpatternNameTooLong value.
- `TooManySubpatterns`

  The TooManySubpatterns value.
- `InvalidOctalValue`

  The InvalidOctalValue value.
- `TooManyBranchesInDefine`

  The TooManyBranchesInDefine value.
- `DefineRepetion`

  The DefineRepetion value.
- `InconsistentNewlineOptions`

  The InconsistentNewlineOptions value.
- `MissingBackReference`

  The MissingBackReference value.
- `InvalidRelativeReference`

  The InvalidRelativeReference value.
- `BacktrackingControlVerbArgumentForbidden`

  The BacktrackingControlVerbArgumentForbidden value.
- `UnknownBacktrackingControlVerb`

  The UnknownBacktrackingControlVerb value.
- `NumberTooBig`

  The NumberTooBig value.
- `MissingSubpatternName`

  The MissingSubpatternName value.
- `MissingDigit`

  The MissingDigit value.
- `InvalidDataCharacter`

  The InvalidDataCharacter value.
- `ExtraSubpatternName`

  The ExtraSubpatternName value.
- `BacktrackingControlVerbArgumentRequired`

  The BacktrackingControlVerbArgumentRequired value.
- `InvalidControlChar`

  The InvalidControlChar value.
- `MissingName`

  The MissingName value.
- `NotSupportedInClass`

  The NotSupportedInClass value.
- `TooManyForwardReferences`

  The TooManyForwardReferences value.
- `NameTooLong`

  The NameTooLong value.
- `CharacterValueTooLarge`

  The CharacterValueTooLarge value.

#### `SeekType`

An enumeration specifying the base position for a
g_io_channel_seek_position() operation.

```foundation
enum SeekType
```

Variants:

- `Cur`

  The Cur value.
- `Set`

  The Set value.
- `End`

  The End value.

#### `ShellError`

Error codes returned by shell functions.

```foundation
enum ShellError
```

Variants:

- `BadQuoting`

  The BadQuoting value.
- `EmptyString`

  The EmptyString value.
- `Failed`

  The Failed value.

#### `SliceConfig`

Values of SliceConfig.

```foundation
enum SliceConfig
```

Variants:

- `AlwaysMalloc`

  The AlwaysMalloc value.
- `BypassMagazines`

  The BypassMagazines value.
- `WorkingSetMsecs`

  The WorkingSetMsecs value.
- `ColorIncrement`

  The ColorIncrement value.
- `ChunkSizes`

  The ChunkSizes value.
- `ContentionCounter`

  The ContentionCounter value.

#### `SpawnError`

Error codes returned by spawning processes.

```foundation
enum SpawnError
```

Variants:

- `Fork`

  The Fork value.
- `Read`

  The Read value.
- `Chdir`

  The Chdir value.
- `Acces`

  The Acces value.
- `Perm`

  The Perm value.
- `TooBig`

  The TooBig value.
- `Value2big`

  The Value2big value.
- `Noexec`

  The Noexec value.
- `Nametoolong`

  The Nametoolong value.
- `Noent`

  The Noent value.
- `Nomem`

  The Nomem value.
- `Notdir`

  The Notdir value.
- `Loop`

  The Loop value.
- `Txtbusy`

  The Txtbusy value.
- `Io`

  The Io value.
- `Nfile`

  The Nfile value.
- `Mfile`

  The Mfile value.
- `Inval`

  The Inval value.
- `Isdir`

  The Isdir value.
- `Libbad`

  The Libbad value.
- `Failed`

  The Failed value.

#### `TestFileType`

The type of file to return the filename for, when used with
[func@GLib.test_build_filename].

```foundation
enum TestFileType
```

Variants:

- `Dist`

  The Dist value.
- `Built`

  The Built value.

#### `TestLogType`

Values of TestLogType.

```foundation
enum TestLogType
```

Variants:

- `None`

  The None value.
- `Error`

  The Error value.
- `StartBinary`

  The StartBinary value.
- `ListCase`

  The ListCase value.
- `SkipCase`

  The SkipCase value.
- `StartCase`

  The StartCase value.
- `StopCase`

  The StopCase value.
- `MinResult`

  The MinResult value.
- `MaxResult`

  The MaxResult value.
- `Message`

  The Message value.
- `StartSuite`

  The StartSuite value.
- `StopSuite`

  The StopSuite value.

#### `TestResult`

Values of TestResult.

```foundation
enum TestResult
```

Variants:

- `Success`

  The Success value.
- `Skipped`

  The Skipped value.
- `Failure`

  The Failure value.
- `Incomplete`

  The Incomplete value.

#### `ThreadError`

Possible errors of thread related functions.

```foundation
enum ThreadError
```

Variants:

- `ThreadErrorAgain`

  The ThreadErrorAgain value.

#### `TimeType`

Disambiguates a given time in two ways.

```foundation
enum TimeType
```

Variants:

- `Standard`

  The Standard value.
- `Daylight`

  The Daylight value.
- `Universal`

  The Universal value.

#### `TokenType`

The possible types of token returned from each g_scanner_get_next_token()
call.

```foundation
enum TokenType
```

Variants:

- `Eof`

  The Eof value.
- `LeftParen`

  The LeftParen value.
- `RightParen`

  The RightParen value.
- `LeftCurly`

  The LeftCurly value.
- `RightCurly`

  The RightCurly value.
- `LeftBrace`

  The LeftBrace value.
- `RightBrace`

  The RightBrace value.
- `EqualSign`

  The EqualSign value.
- `Comma`

  The Comma value.
- `None`

  The None value.
- `Error`

  The Error value.
- `Char`

  The Char value.
- `Binary`

  The Binary value.
- `Octal`

  The Octal value.
- `Int`

  The Int value.
- `Hex`

  The Hex value.
- `Float`

  The Float value.
- `String`

  The String value.
- `Symbol`

  The Symbol value.
- `Identifier`

  The Identifier value.
- `IdentifierNull`

  The IdentifierNull value.
- `CommentSingle`

  The CommentSingle value.
- `CommentMulti`

  The CommentMulti value.

#### `TraverseType`

Specifies the type of traversal performed by g_tree_traverse(),
g_node_traverse() and g_node_find().

```foundation
enum TraverseType
```

Variants:

- `InOrder`

  The InOrder value.
- `PreOrder`

  The PreOrder value.
- `PostOrder`

  The PostOrder value.
- `LevelOrder`

  The LevelOrder value.

#### `UnicodeBreakType`

These are the possible line break classifications.

```foundation
enum UnicodeBreakType
```

Variants:

- `Mandatory`

  The Mandatory value.
- `CarriageReturn`

  The CarriageReturn value.
- `LineFeed`

  The LineFeed value.
- `CombiningMark`

  The CombiningMark value.
- `Surrogate`

  The Surrogate value.
- `ZeroWidthSpace`

  The ZeroWidthSpace value.
- `Inseparable`

  The Inseparable value.
- `NonBreakingGlue`

  The NonBreakingGlue value.
- `Contingent`

  The Contingent value.
- `Space`

  The Space value.
- `After`

  The After value.
- `Before`

  The Before value.
- `BeforeAndAfter`

  The BeforeAndAfter value.
- `Hyphen`

  The Hyphen value.
- `NonStarter`

  The NonStarter value.
- `OpenPunctuation`

  The OpenPunctuation value.
- `ClosePunctuation`

  The ClosePunctuation value.
- `Quotation`

  The Quotation value.
- `Exclamation`

  The Exclamation value.
- `Ideographic`

  The Ideographic value.
- `Numeric`

  The Numeric value.
- `InfixSeparator`

  The InfixSeparator value.
- `Symbol`

  The Symbol value.
- `Alphabetic`

  The Alphabetic value.
- `Prefix`

  The Prefix value.
- `Postfix`

  The Postfix value.
- `ComplexContext`

  The ComplexContext value.
- `Ambiguous`

  The Ambiguous value.
- `Unknown`

  The Unknown value.
- `NextLine`

  The NextLine value.
- `WordJoiner`

  The WordJoiner value.
- `HangulLJamo`

  The HangulLJamo value.
- `HangulVJamo`

  The HangulVJamo value.
- `HangulTJamo`

  The HangulTJamo value.
- `HangulLvSyllable`

  The HangulLvSyllable value.
- `HangulLvtSyllable`

  The HangulLvtSyllable value.
- `CloseParanthesis`

  The CloseParanthesis value.
- `CloseParenthesis`

  The CloseParenthesis value.
- `ConditionalJapaneseStarter`

  The ConditionalJapaneseStarter value.
- `HebrewLetter`

  The HebrewLetter value.
- `RegionalIndicator`

  The RegionalIndicator value.
- `EmojiBase`

  The EmojiBase value.
- `EmojiModifier`

  The EmojiModifier value.
- `ZeroWidthJoiner`

  The ZeroWidthJoiner value.
- `Aksara`

  The Aksara value.
- `AksaraPreBase`

  The AksaraPreBase value.
- `AksaraStart`

  The AksaraStart value.
- `ViramaFinal`

  The ViramaFinal value.
- `Virama`

  The Virama value.
- `UnambiguousHyphen`

  The UnambiguousHyphen value.

#### `UnicodeScript`

The #GUnicodeScript enumeration identifies different writing systems.

```foundation
enum UnicodeScript
```

Variants:

- `InvalidCode`

  The InvalidCode value.
- `Common`

  The Common value.
- `Inherited`

  The Inherited value.
- `Arabic`

  The Arabic value.
- `Armenian`

  The Armenian value.
- `Bengali`

  The Bengali value.
- `Bopomofo`

  The Bopomofo value.
- `Cherokee`

  The Cherokee value.
- `Coptic`

  The Coptic value.
- `Cyrillic`

  The Cyrillic value.
- `Deseret`

  The Deseret value.
- `Devanagari`

  The Devanagari value.
- `Ethiopic`

  The Ethiopic value.
- `Georgian`

  The Georgian value.
- `Gothic`

  The Gothic value.
- `Greek`

  The Greek value.
- `Gujarati`

  The Gujarati value.
- `Gurmukhi`

  The Gurmukhi value.
- `Han`

  The Han value.
- `Hangul`

  The Hangul value.
- `Hebrew`

  The Hebrew value.
- `Hiragana`

  The Hiragana value.
- `Kannada`

  The Kannada value.
- `Katakana`

  The Katakana value.
- `Khmer`

  The Khmer value.
- `Lao`

  The Lao value.
- `Latin`

  The Latin value.
- `Malayalam`

  The Malayalam value.
- `Mongolian`

  The Mongolian value.
- `Myanmar`

  The Myanmar value.
- `Ogham`

  The Ogham value.
- `OldItalic`

  The OldItalic value.
- `Oriya`

  The Oriya value.
- `Runic`

  The Runic value.
- `Sinhala`

  The Sinhala value.
- `Syriac`

  The Syriac value.
- `Tamil`

  The Tamil value.
- `Telugu`

  The Telugu value.
- `Thaana`

  The Thaana value.
- `Thai`

  The Thai value.
- `Tibetan`

  The Tibetan value.
- `CanadianAboriginal`

  The CanadianAboriginal value.
- `Yi`

  The Yi value.
- `Tagalog`

  The Tagalog value.
- `Hanunoo`

  The Hanunoo value.
- `Buhid`

  The Buhid value.
- `Tagbanwa`

  The Tagbanwa value.
- `Braille`

  The Braille value.
- `Cypriot`

  The Cypriot value.
- `Limbu`

  The Limbu value.
- `Osmanya`

  The Osmanya value.
- `Shavian`

  The Shavian value.
- `LinearB`

  The LinearB value.
- `TaiLe`

  The TaiLe value.
- `Ugaritic`

  The Ugaritic value.
- `NewTaiLue`

  The NewTaiLue value.
- `Buginese`

  The Buginese value.
- `Glagolitic`

  The Glagolitic value.
- `Tifinagh`

  The Tifinagh value.
- `SylotiNagri`

  The SylotiNagri value.
- `OldPersian`

  The OldPersian value.
- `Kharoshthi`

  The Kharoshthi value.
- `Unknown`

  The Unknown value.
- `Balinese`

  The Balinese value.
- `Cuneiform`

  The Cuneiform value.
- `Phoenician`

  The Phoenician value.
- `PhagsPa`

  The PhagsPa value.
- `Nko`

  The Nko value.
- `KayahLi`

  The KayahLi value.
- `Lepcha`

  The Lepcha value.
- `Rejang`

  The Rejang value.
- `Sundanese`

  The Sundanese value.
- `Saurashtra`

  The Saurashtra value.
- `Cham`

  The Cham value.
- `OlChiki`

  The OlChiki value.
- `Vai`

  The Vai value.
- `Carian`

  The Carian value.
- `Lycian`

  The Lycian value.
- `Lydian`

  The Lydian value.
- `Avestan`

  The Avestan value.
- `Bamum`

  The Bamum value.
- `EgyptianHieroglyphs`

  The EgyptianHieroglyphs value.
- `ImperialAramaic`

  The ImperialAramaic value.
- `InscriptionalPahlavi`

  The InscriptionalPahlavi value.
- `InscriptionalParthian`

  The InscriptionalParthian value.
- `Javanese`

  The Javanese value.
- `Kaithi`

  The Kaithi value.
- `Lisu`

  The Lisu value.
- `MeeteiMayek`

  The MeeteiMayek value.
- `OldSouthArabian`

  The OldSouthArabian value.
- `OldTurkic`

  The OldTurkic value.
- `Samaritan`

  The Samaritan value.
- `TaiTham`

  The TaiTham value.
- `TaiViet`

  The TaiViet value.
- `Batak`

  The Batak value.
- `Brahmi`

  The Brahmi value.
- `Mandaic`

  The Mandaic value.
- `Chakma`

  The Chakma value.
- `MeroiticCursive`

  The MeroiticCursive value.
- `MeroiticHieroglyphs`

  The MeroiticHieroglyphs value.
- `Miao`

  The Miao value.
- `Sharada`

  The Sharada value.
- `SoraSompeng`

  The SoraSompeng value.
- `Takri`

  The Takri value.
- `BassaVah`

  The BassaVah value.
- `CaucasianAlbanian`

  The CaucasianAlbanian value.
- `Duployan`

  The Duployan value.
- `Elbasan`

  The Elbasan value.
- `Grantha`

  The Grantha value.
- `Khojki`

  The Khojki value.
- `Khudawadi`

  The Khudawadi value.
- `LinearA`

  The LinearA value.
- `Mahajani`

  The Mahajani value.
- `Manichaean`

  The Manichaean value.
- `MendeKikakui`

  The MendeKikakui value.
- `Modi`

  The Modi value.
- `Mro`

  The Mro value.
- `Nabataean`

  The Nabataean value.
- `OldNorthArabian`

  The OldNorthArabian value.
- `OldPermic`

  The OldPermic value.
- `PahawhHmong`

  The PahawhHmong value.
- `Palmyrene`

  The Palmyrene value.
- `PauCinHau`

  The PauCinHau value.
- `PsalterPahlavi`

  The PsalterPahlavi value.
- `Siddham`

  The Siddham value.
- `Tirhuta`

  The Tirhuta value.
- `WarangCiti`

  The WarangCiti value.
- `Ahom`

  The Ahom value.
- `AnatolianHieroglyphs`

  The AnatolianHieroglyphs value.
- `Hatran`

  The Hatran value.
- `Multani`

  The Multani value.
- `OldHungarian`

  The OldHungarian value.
- `Signwriting`

  The Signwriting value.
- `Adlam`

  The Adlam value.
- `Bhaiksuki`

  The Bhaiksuki value.
- `Marchen`

  The Marchen value.
- `Newa`

  The Newa value.
- `Osage`

  The Osage value.
- `Tangut`

  The Tangut value.
- `MasaramGondi`

  The MasaramGondi value.
- `Nushu`

  The Nushu value.
- `Soyombo`

  The Soyombo value.
- `ZanabazarSquare`

  The ZanabazarSquare value.
- `Dogra`

  The Dogra value.
- `GunjalaGondi`

  The GunjalaGondi value.
- `HanifiRohingya`

  The HanifiRohingya value.
- `Makasar`

  The Makasar value.
- `Medefaidrin`

  The Medefaidrin value.
- `OldSogdian`

  The OldSogdian value.
- `Sogdian`

  The Sogdian value.
- `Elymaic`

  The Elymaic value.
- `Nandinagari`

  The Nandinagari value.
- `NyiakengPuachueHmong`

  The NyiakengPuachueHmong value.
- `Wancho`

  The Wancho value.
- `Chorasmian`

  The Chorasmian value.
- `DivesAkuru`

  The DivesAkuru value.
- `KhitanSmallScript`

  The KhitanSmallScript value.
- `Yezidi`

  The Yezidi value.
- `CyproMinoan`

  The CyproMinoan value.
- `OldUyghur`

  The OldUyghur value.
- `Tangsa`

  The Tangsa value.
- `Toto`

  The Toto value.
- `Vithkuqi`

  The Vithkuqi value.
- `Math`

  The Math value.
- `Kawi`

  The Kawi value.
- `NagMundari`

  The NagMundari value.
- `Todhri`

  The Todhri value.
- `Garay`

  The Garay value.
- `TuluTigalari`

  The TuluTigalari value.
- `Sunuwar`

  The Sunuwar value.
- `GurungKhema`

  The GurungKhema value.
- `KiratRai`

  The KiratRai value.
- `OlOnal`

  The OlOnal value.
- `Sidetic`

  The Sidetic value.
- `TolongSiki`

  The TolongSiki value.
- `TaiYo`

  The TaiYo value.
- `BeriaErfe`

  The BeriaErfe value.

#### `UnicodeType`

These are the possible character classifications from the Unicode
specification.

```foundation
enum UnicodeType
```

Variants:

- `Control`

  The Control value.
- `Format`

  The Format value.
- `Unassigned`

  The Unassigned value.
- `PrivateUse`

  The PrivateUse value.
- `Surrogate`

  The Surrogate value.
- `LowercaseLetter`

  The LowercaseLetter value.
- `ModifierLetter`

  The ModifierLetter value.
- `OtherLetter`

  The OtherLetter value.
- `TitlecaseLetter`

  The TitlecaseLetter value.
- `UppercaseLetter`

  The UppercaseLetter value.
- `SpacingMark`

  The SpacingMark value.
- `EnclosingMark`

  The EnclosingMark value.
- `NonSpacingMark`

  The NonSpacingMark value.
- `DecimalNumber`

  The DecimalNumber value.
- `LetterNumber`

  The LetterNumber value.
- `OtherNumber`

  The OtherNumber value.
- `ConnectPunctuation`

  The ConnectPunctuation value.
- `DashPunctuation`

  The DashPunctuation value.
- `ClosePunctuation`

  The ClosePunctuation value.
- `FinalPunctuation`

  The FinalPunctuation value.
- `InitialPunctuation`

  The InitialPunctuation value.
- `OtherPunctuation`

  The OtherPunctuation value.
- `OpenPunctuation`

  The OpenPunctuation value.
- `CurrencySymbol`

  The CurrencySymbol value.
- `ModifierSymbol`

  The ModifierSymbol value.
- `MathSymbol`

  The MathSymbol value.
- `OtherSymbol`

  The OtherSymbol value.
- `LineSeparator`

  The LineSeparator value.
- `ParagraphSeparator`

  The ParagraphSeparator value.
- `SpaceSeparator`

  The SpaceSeparator value.

#### `UriError`

Error codes returned by #GUri methods.

```foundation
enum UriError
```

Variants:

- `Failed`

  The Failed value.
- `BadScheme`

  The BadScheme value.
- `BadUser`

  The BadUser value.
- `BadPassword`

  The BadPassword value.
- `BadAuthParams`

  The BadAuthParams value.
- `BadHost`

  The BadHost value.
- `BadPort`

  The BadPort value.
- `BadPath`

  The BadPath value.
- `BadQuery`

  The BadQuery value.
- `BadFragment`

  The BadFragment value.

#### `UserDirectory`

These are logical ids for special directories which are defined depending on
the platform used.

```foundation
enum UserDirectory
```

Variants:

- `DirectoryDesktop`

  The DirectoryDesktop value.
- `DirectoryDocuments`

  The DirectoryDocuments value.
- `DirectoryDownload`

  The DirectoryDownload value.
- `DirectoryMusic`

  The DirectoryMusic value.
- `DirectoryPictures`

  The DirectoryPictures value.
- `DirectoryPublicShare`

  The DirectoryPublicShare value.
- `DirectoryTemplates`

  The DirectoryTemplates value.
- `DirectoryVideos`

  The DirectoryVideos value.
- `NDirectories`

  The NDirectories value.

#### `VariantClass`

The range of possible top-level types of #GVariant instances.

```foundation
enum VariantClass
```

Variants:

- `Boolean`

  The Boolean value.
- `Byte`

  The Byte value.
- `Int16`

  The Int16 value.
- `Uint16`

  The Uint16 value.
- `Int32`

  The Int32 value.
- `Uint32`

  The Uint32 value.
- `Int64`

  The Int64 value.
- `Uint64`

  The Uint64 value.
- `Handle`

  The Handle value.
- `Double`

  The Double value.
- `String`

  The String value.
- `ObjectPath`

  The ObjectPath value.
- `Signature`

  The Signature value.
- `Variant`

  The Variant value.
- `Maybe`

  The Maybe value.
- `Array`

  The Array value.
- `Tuple`

  The Tuple value.
- `DictEntry`

  The DictEntry value.

#### `VariantParseError`

Error codes returned by parsing text-format GVariants.

```foundation
enum VariantParseError
```

Variants:

- `Failed`

  The Failed value.
- `BasicTypeExpected`

  The BasicTypeExpected value.
- `CannotInferType`

  The CannotInferType value.
- `DefiniteTypeExpected`

  The DefiniteTypeExpected value.
- `InputNotAtEnd`

  The InputNotAtEnd value.
- `InvalidCharacter`

  The InvalidCharacter value.
- `InvalidFormatString`

  The InvalidFormatString value.
- `InvalidObjectPath`

  The InvalidObjectPath value.
- `InvalidSignature`

  The InvalidSignature value.
- `InvalidTypeString`

  The InvalidTypeString value.
- `NoCommonType`

  The NoCommonType value.
- `NumberOutOfRange`

  The NumberOutOfRange value.
- `NumberTooBig`

  The NumberTooBig value.
- `TypeError`

  The TypeError value.
- `UnexpectedToken`

  The UnexpectedToken value.
- `UnknownKeyword`

  The UnknownKeyword value.
- `UnterminatedStringConstant`

  The UnterminatedStringConstant value.
- `ValueExpected`

  The ValueExpected value.
- `Recursion`

  The Recursion value.

### Functions

#### `Access`

A wrapper for the POSIX access() function.

```foundation
fn Access(filename String, mode i32) i32
```

#### `AddIdleCallback`

Runs a C callback when the main loop is idle until it returns zero;
destroy receives data once the source is gone.

SAFETY: data must stay valid until destroy runs.

```foundation
fn AddIdleCallback(priority i32, callback extern c fn(*void) i32, data *void, destroy extern c fn(*void) void) u32
```

#### `AddLocalDays`

Adds calendar days to a local date across daylight saving transitions.

```foundation
fn AddLocalDays(moment DateTime, days i32) Option<LocalTime>
```

#### `AddTimeoutCallback`

Runs a C callback every interval milliseconds until it returns zero;
destroy receives data once the source is gone.

SAFETY: data must stay valid until destroy runs.

```foundation
fn AddTimeoutCallback(priority i32, interval u32, callback extern c fn(*void) i32, data *void, destroy extern c fn(*void) void) u32
```

#### `AsciiDtostr`

Converts a `gdouble` to a string, using the '.' as decimal point.

```foundation
fn AsciiDtostr(buffer String, bufLen i32, d f64) String
```

#### `AsciiFormatd`

Converts a `gdouble` to a string, using the '.' as decimal point.

```foundation
fn AsciiFormatd(buffer String, bufLen i32, format String, d f64) String
```

#### `AsciiStrcasecmp`

Compare two strings, ignoring the case of ASCII characters.

```foundation
fn AsciiStrcasecmp(s1 String, s2 String) i32
```

#### `AsciiStrdown`

Converts all upper case ASCII letters to lower case ASCII letters, with
semantics that exactly match [func@GLib.ascii_tolower].

```foundation
fn AsciiStrdown(str String, len isize) String
```

#### `AsciiStrncasecmp`

Compare @s1 and @s2, ignoring the case of ASCII characters and any characters
after the first @n in each string.

```foundation
fn AsciiStrncasecmp(s1 String, s2 String, n usize) i32
```

#### `AsciiStrup`

Converts all lower case ASCII letters to upper case ASCII letters, with
semantics that exactly match [func@GLib.ascii_toupper].

```foundation
fn AsciiStrup(str String, len isize) String
```

#### `AsciiTypeAlnum`

The Alnum flag of AsciiType.

```foundation
fn AsciiTypeAlnum() u32
```

#### `AsciiTypeAlpha`

The Alpha flag of AsciiType.

```foundation
fn AsciiTypeAlpha() u32
```

#### `AsciiTypeCntrl`

The Cntrl flag of AsciiType.

```foundation
fn AsciiTypeCntrl() u32
```

#### `AsciiTypeDigit`

The Digit flag of AsciiType.

```foundation
fn AsciiTypeDigit() u32
```

#### `AsciiTypeGraph`

The Graph flag of AsciiType.

```foundation
fn AsciiTypeGraph() u32
```

#### `AsciiTypeLower`

The Lower flag of AsciiType.

```foundation
fn AsciiTypeLower() u32
```

#### `AsciiTypePrint`

The Print flag of AsciiType.

```foundation
fn AsciiTypePrint() u32
```

#### `AsciiTypePunct`

The Punct flag of AsciiType.

```foundation
fn AsciiTypePunct() u32
```

#### `AsciiTypeSpace`

The Space flag of AsciiType.

```foundation
fn AsciiTypeSpace() u32
```

#### `AsciiTypeUpper`

The Upper flag of AsciiType.

```foundation
fn AsciiTypeUpper() u32
```

#### `AsciiTypeXdigit`

The Xdigit flag of AsciiType.

```foundation
fn AsciiTypeXdigit() u32
```

#### `AssertWarning`

Calls g_assert_warning.

```foundation
fn AssertWarning(logDomain String, file String, line i32, prettyFunction String, expression String) void
```

#### `AssertionMessage`

Calls g_assertion_message.

```foundation
fn AssertionMessage(domain String, file String, line i32, func String, message String) void
```

#### `AssertionMessageCmpstr`

Calls g_assertion_message_cmpstr.

```foundation
fn AssertionMessageCmpstr(domain String, file String, line i32, func String, expr String, arg1 String, cmp String, arg2 String) void
```

#### `AssertionMessageCmpstrv`

Calls g_assertion_message_cmpstrv.

```foundation
fn AssertionMessageCmpstrv(domain String, file String, line i32, func String, expr String, arg1 String, arg2 String, firstWrongIdx usize) void
```

#### `AtomicRefCountCompare`

Atomically compares the current value of @arc with @val.

```foundation
fn AtomicRefCountCompare(arc i32, val i32) bool
```

#### `AtomicRefCountDec`

Atomically decreases the reference count.

```foundation
fn AtomicRefCountDec(arc i32) bool
```

#### `AtomicRefCountInc`

Atomically increases the reference count.

```foundation
fn AtomicRefCountInc(arc i32) void
```

#### `BitNthLsf`

Find the position of the first bit set in @mask, searching from (but not
including) @nth_bit upwards.

```foundation
fn BitNthLsf(mask u64, nthBit i32) i32
```

#### `BitNthMsf`

Find the position of the first bit set in @mask, searching from (but not
including) @nth_bit downwards.

```foundation
fn BitNthMsf(mask u64, nthBit i32) i32
```

#### `BitStorage`

Gets the number of bits used to hold @number, e.g.

```foundation
fn BitStorage(number u64) u32
```

#### `BookmarkFileErrorFrom`

Returns the BookmarkFileError for a native value.

```foundation
fn BookmarkFileErrorFrom(value i32) BookmarkFileError
```

#### `BookmarkFileErrorValue`

Returns the native value of a BookmarkFileError.

```foundation
fn BookmarkFileErrorValue(value BookmarkFileError) i32
```

#### `CanonicalizeFilename`

Gets the canonical file name from @filename.

```foundation
fn CanonicalizeFilename(filename String, relativeTo String) String
```

#### `Chdir`

A wrapper for the POSIX chdir() function.

```foundation
fn Chdir(path String) i32
```

#### `CheckVersion`

Checks that the GLib library in use is compatible with the given version.

```foundation
fn CheckVersion(requiredMajor u32, requiredMinor u32, requiredMicro u32) String
```

#### `ChecksumFile`

Returns the lowercase hexadecimal digest of a file, read a piece at a
time so large files need little memory, or why it cannot be read.

```foundation
fn ChecksumFile(kind ChecksumType, path String) Result<String, String>
```

#### `Chmod`

A wrapper for the POSIX chmod() function.

```foundation
fn Chmod(filename String, mode i32) i32
```

#### `ClearError`

If @err or `*err` is null, does nothing.

```foundation
fn ClearError() Result<void, Error>
```

#### `ComputeChecksum`

Returns the lowercase hexadecimal digest of some bytes.

```foundation
fn ComputeChecksum(kind ChecksumType, data Bytes) Result<String, Error>
```

#### `ComputeChecksumForString`

Returns the lowercase hexadecimal digest of a text.

```foundation
fn ComputeChecksumForString(kind ChecksumType, value String) String
```

#### `ConvertErrorFrom`

Returns the ConvertError for a native value.

```foundation
fn ConvertErrorFrom(value i32) ConvertError
```

#### `ConvertErrorValue`

Returns the native value of a ConvertError.

```foundation
fn ConvertErrorValue(value ConvertError) i32
```

#### `Creat`

A wrapper for the POSIX creat() function.

```foundation
fn Creat(filename String, mode i32) i32
```

#### `Critical`

Logs a critical warning.

```foundation
fn Critical(domain String, message String) void
```

#### `DateDMYFrom`

Returns the DateDMY for a native value.

```foundation
fn DateDMYFrom(value i32) DateDMY
```

#### `DateDMYValue`

Returns the native value of a DateDMY.

```foundation
fn DateDMYValue(value DateDMY) i32
```

#### `DateMonthFrom`

Returns the DateMonth for a native value.

```foundation
fn DateMonthFrom(value i32) DateMonth
```

#### `DateMonthValue`

Returns the native value of a DateMonth.

```foundation
fn DateMonthValue(value DateMonth) i32
```

#### `DateTimeFromFull`

Takes ownership of a GDateTime reference given in full, or returns
nothing for a null pointer.

SAFETY: the caller hands over one reference it owns.

```foundation
fn DateTimeFromFull(raw *void) Option<DateTime>
```

#### `DateWeekdayFrom`

Returns the DateWeekday for a native value.

```foundation
fn DateWeekdayFrom(value i32) DateWeekday
```

#### `DateWeekdayValue`

Returns the native value of a DateWeekday.

```foundation
fn DateWeekdayValue(value DateWeekday) i32
```

#### `DaysInMonth`

Returns how many days a month of a year has.

```foundation
fn DaysInMonth(year i32, month i32) i32
```

#### `Dcgettext`

This is a variant of g_dgettext() that allows specifying a locale category
instead of always using `LC_MESSAGES`.

```foundation
fn Dcgettext(domain String, msgid String, category i32) String
```

#### `Debug`

Logs a debug message, shown when G_MESSAGES_DEBUG selects its domain.

```foundation
fn Debug(domain String, message String) void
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

#### `Dpgettext`

This function is a variant of g_dgettext() which supports a disambiguating
message context.

```foundation
fn Dpgettext(domain String, msgctxtid String, msgidoffset usize) String
```

#### `Dpgettext2`

This function is a variant of g_dgettext() which supports a disambiguating
message context.

```foundation
fn Dpgettext2(domain String, context String, msgid String) String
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

#### `ErrorTypeFrom`

Returns the ErrorType for a native value.

```foundation
fn ErrorTypeFrom(value i32) ErrorType
```

#### `ErrorTypeValue`

Returns the native value of a ErrorType.

```foundation
fn ErrorTypeValue(value ErrorType) i32
```

#### `FileErrorFrom`

Returns the FileError for a native value.

```foundation
fn FileErrorFrom(value i32) FileError
```

#### `FileErrorFromErrno`

Gets a #GFileError constant based on the passed-in @err_no.

```foundation
fn FileErrorFromErrno(errNo i32) FileError
```

#### `FileErrorValue`

Returns the native value of a FileError.

```foundation
fn FileErrorValue(value FileError) i32
```

#### `FileReadLink`

Reads the contents of the symbolic link @filename like the POSIX `readlink()`
function.

```foundation
fn FileReadLink(filename String) Result<String, Error>
```

#### `FileSetContents`

Writes data to the file at path. With FileSetContentsFlagsConsistent the
file is replaced in one step, so a failure leaves the old contents; mode
applies when the file is created.

```foundation
fn FileSetContents(path String, data Bytes, flags u32, mode i32) Result<void, Error>
```

#### `FileSetContentsFlagsConsistent`

The Consistent flag of FileSetContentsFlags.

```foundation
fn FileSetContentsFlagsConsistent() u32
```

#### `FileSetContentsFlagsDurable`

The Durable flag of FileSetContentsFlags.

```foundation
fn FileSetContentsFlagsDurable() u32
```

#### `FileSetContentsFlagsNone`

The None flag of FileSetContentsFlags.

```foundation
fn FileSetContentsFlagsNone() u32
```

#### `FileSetContentsFlagsOnlyExisting`

The OnlyExisting flag of FileSetContentsFlags.

```foundation
fn FileSetContentsFlagsOnlyExisting() u32
```

#### `FileTest`

Returns true if any of the tests in the bitfield @test are true.

```foundation
fn FileTest(filename String, testValue u32) bool
```

#### `FileTestExists`

The Exists flag of FileTest.

```foundation
fn FileTestExists() u32
```

#### `FileTestIsDir`

The IsDir flag of FileTest.

```foundation
fn FileTestIsDir() u32
```

#### `FileTestIsExecutable`

The IsExecutable flag of FileTest.

```foundation
fn FileTestIsExecutable() u32
```

#### `FileTestIsRegular`

The IsRegular flag of FileTest.

```foundation
fn FileTestIsRegular() u32
```

#### `FileTestIsSymlink`

The IsSymlink flag of FileTest.

```foundation
fn FileTestIsSymlink() u32
```

#### `FilenameDisplayBasename`

Returns the display basename for the particular filename, guaranteed to be
valid UTF-8.

```foundation
fn FilenameDisplayBasename(filename String) String
```

#### `FilenameDisplayName`

Converts a filename into a valid UTF-8 string.

```foundation
fn FilenameDisplayName(filename String) String
```

#### `FilenameToUri`

Converts an absolute filename to an escaped ASCII-encoded URI, with the path
component following Section 3.3.

```foundation
fn FilenameToUri(filename String, hostname String) Result<String, Error>
```

#### `FindProgramInPath`

Locates the first executable named @program in the user's path, in the same
way that execvp() would locate it.

```foundation
fn FindProgramInPath(program String) String
```

#### `FormatIso8601`

Writes a moment as ISO 8601 with its local offset.

```foundation
fn FormatIso8601(moment LocalTime) String
```

#### `FormatLocalTime`

Writes a local moment with a g_date_time_format pattern; an invalid
pattern gives an empty text.

```foundation
fn FormatLocalTime(moment LocalTime, pattern String) String
```

#### `FormatSize`

Formats a size (for example the size of a file) into a human readable string.

```foundation
fn FormatSize(size u64) String
```

#### `FormatSizeFlagsBits`

The Bits flag of FormatSizeFlags.

```foundation
fn FormatSizeFlagsBits() u32
```

#### `FormatSizeFlagsDefault`

The Default flag of FormatSizeFlags.

```foundation
fn FormatSizeFlagsDefault() u32
```

#### `FormatSizeFlagsIecUnits`

The IecUnits flag of FormatSizeFlags.

```foundation
fn FormatSizeFlagsIecUnits() u32
```

#### `FormatSizeFlagsLongFormat`

The LongFormat flag of FormatSizeFlags.

```foundation
fn FormatSizeFlagsLongFormat() u32
```

#### `FormatSizeFlagsOnlyUnit`

The OnlyUnit flag of FormatSizeFlags.

```foundation
fn FormatSizeFlagsOnlyUnit() u32
```

#### `FormatSizeFlagsOnlyValue`

The OnlyValue flag of FormatSizeFlags.

```foundation
fn FormatSizeFlagsOnlyValue() u32
```

#### `FormatSizeFull`

Formats a size.

```foundation
fn FormatSizeFull(size u64, flags u32) String
```

#### `FormatUtcAsLocal`

Formats a moment of a UTC calendar day in local time.

The moment is given as seconds after midnight UTC of the day, and the
format follows g_date_time_format, such as "%H:%M".

```foundation
fn FormatUtcAsLocal(year i32, month i32, day i32, seconds f64, format String) String
```

#### `FormatUtcTime`

Formats a moment in UTC with a strftime-like pattern.

```foundation
fn FormatUtcTime(moment LocalTime, pattern String) String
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

#### `Fsync`

A wrapper for the POSIX `fsync()` function.

```foundation
fn Fsync(fd i32) i32
```

#### `GetApplicationName`

Gets a human-readable name for the application, as set by
g_set_application_name().

```foundation
fn GetApplicationName() String
```

#### `GetCodeset`

Gets the character set for the current locale.

```foundation
fn GetCodeset() String
```

#### `GetCurrentDir`

Gets the current directory.

```foundation
fn GetCurrentDir() String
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

#### `GetLanguageNames`

Lists the languages to search for translations, most preferred first.

```foundation
fn GetLanguageNames() own List<String>
```

#### `GetMonotonicTime`

Queries the system monotonic time in microseconds.

```foundation
fn GetMonotonicTime() i64
```

#### `GetMonotonicTimeNs`

Queries the system monotonic time in nanoseconds.

```foundation
fn GetMonotonicTimeNs() u64
```

#### `GetNumProcessors`

Determine the approximate number of threads that the system will schedule
simultaneously for this process.

```foundation
fn GetNumProcessors() u32
```

#### `GetOsInfo`

Get information about the operating system.

```foundation
fn GetOsInfo(keyName String) String
```

#### `GetPrgname`

Gets the name of the program.

```foundation
fn GetPrgname() String
```

#### `GetRealName`

Gets the real name of the user.

```foundation
fn GetRealName() String
```

#### `GetRealTime`

Queries the system wall-clock time.

```foundation
fn GetRealTime() i64
```

#### `GetSystemConfigDirs`

Returns the system-wide configuration directories, in the order to search
them.

```foundation
fn GetSystemConfigDirs() own List<String>
```

#### `GetSystemDataDirs`

Returns the system-wide data directories, in the order to search them.

```foundation
fn GetSystemDataDirs() own List<String>
```

#### `GetTmpDir`

Gets the directory to use for temporary files.

```foundation
fn GetTmpDir() String
```

#### `GetUserCacheDir`

Returns a base directory in which to store non-essential, cached data
specific to particular user.

```foundation
fn GetUserCacheDir() String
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

#### `GetUserSpecialDir`

Returns the full path of a special directory using its logical id.

```foundation
fn GetUserSpecialDir(directory UserDirectory) String
```

#### `GetUserStateDir`

Returns a base directory in which to store state files specific to particular
user.

```foundation
fn GetUserStateDir() String
```

#### `Getenv`

Returns the value of an environment variable.

```foundation
fn Getenv(variable String) String
```

#### `HookFlagMaskActive`

The Active flag of HookFlagMask.

```foundation
fn HookFlagMaskActive() u32
```

#### `HookFlagMaskInCall`

The InCall flag of HookFlagMask.

```foundation
fn HookFlagMaskInCall() u32
```

#### `HookFlagMaskReserved1`

The Reserved1 flag of HookFlagMask.

```foundation
fn HookFlagMaskReserved1() u32
```

#### `HostnameIsAsciiEncoded`

Tests if @hostname contains segments with an ASCII-compatible encoding of an
Internationalized Domain Name.

```foundation
fn HostnameIsAsciiEncoded(hostname String) bool
```

#### `HostnameIsIpAddress`

Tests if @hostname is the string form of an IPv4 or IPv6 address.

```foundation
fn HostnameIsIpAddress(hostname String) bool
```

#### `HostnameIsNonAscii`

Tests if @hostname contains Unicode characters.

```foundation
fn HostnameIsNonAscii(hostname String) bool
```

#### `HostnameToAscii`

Converts @hostname to its canonical ASCII form; an ASCII-only string
containing no uppercase letters and not ending with a trailing dot.

```foundation
fn HostnameToAscii(hostname String) String
```

#### `HostnameToUnicode`

Converts @hostname to its canonical presentation form; a UTF-8 string in
Unicode normalization form C, containing no uppercase letters, no forbidden
characters, and no ASCII-encoded segments, and not ending with a trailing
dot.

```foundation
fn HostnameToUnicode(hostname String) String
```

#### `IOChannelErrorFrom`

Returns the IOChannelError for a native value.

```foundation
fn IOChannelErrorFrom(value i32) IOChannelError
```

#### `IOChannelErrorValue`

Returns the native value of a IOChannelError.

```foundation
fn IOChannelErrorValue(value IOChannelError) i32
```

#### `IOConditionErr`

The Err flag of IOCondition.

```foundation
fn IOConditionErr() u32
```

#### `IOConditionHup`

The Hup flag of IOCondition.

```foundation
fn IOConditionHup() u32
```

#### `IOConditionIn`

The In flag of IOCondition.

```foundation
fn IOConditionIn() u32
```

#### `IOConditionNval`

The Nval flag of IOCondition.

```foundation
fn IOConditionNval() u32
```

#### `IOConditionOut`

The Out flag of IOCondition.

```foundation
fn IOConditionOut() u32
```

#### `IOConditionPri`

The Pri flag of IOCondition.

```foundation
fn IOConditionPri() u32
```

#### `IOErrorFrom`

Returns the IOError for a native value.

```foundation
fn IOErrorFrom(value i32) IOError
```

#### `IOErrorValue`

Returns the native value of a IOError.

```foundation
fn IOErrorValue(value IOError) i32
```

#### `IOFlagsAppend`

The Append flag of IOFlags.

```foundation
fn IOFlagsAppend() u32
```

#### `IOFlagsGetMask`

The GetMask flag of IOFlags.

```foundation
fn IOFlagsGetMask() u32
```

#### `IOFlagsIsReadable`

The IsReadable flag of IOFlags.

```foundation
fn IOFlagsIsReadable() u32
```

#### `IOFlagsIsSeekable`

The IsSeekable flag of IOFlags.

```foundation
fn IOFlagsIsSeekable() u32
```

#### `IOFlagsIsWritable`

The IsWritable flag of IOFlags.

```foundation
fn IOFlagsIsWritable() u32
```

#### `IOFlagsIsWriteable`

The IsWriteable flag of IOFlags.

```foundation
fn IOFlagsIsWriteable() u32
```

#### `IOFlagsMask`

The Mask flag of IOFlags.

```foundation
fn IOFlagsMask() u32
```

#### `IOFlagsNonblock`

The Nonblock flag of IOFlags.

```foundation
fn IOFlagsNonblock() u32
```

#### `IOFlagsNone`

The None flag of IOFlags.

```foundation
fn IOFlagsNone() u32
```

#### `IOFlagsSetMask`

The SetMask flag of IOFlags.

```foundation
fn IOFlagsSetMask() u32
```

#### `IOStatusFrom`

Returns the IOStatus for a native value.

```foundation
fn IOStatusFrom(value i32) IOStatus
```

#### `IOStatusValue`

Returns the native value of a IOStatus.

```foundation
fn IOStatusValue(value IOStatus) i32
```

#### `IdleAddFull`

Adds a function to be called whenever there are no higher priority events
pending.

```foundation
fn IdleAddFull(priority i32, $function fn() bool) u32
```

#### `Info`

Logs an informational message, filtered like debug messages.

```foundation
fn Info(domain String, message String) void
```

#### `InternStaticString`

Returns a canonical representation for @string.

```foundation
fn InternStaticString(string String) String
```

#### `InternString`

Returns a canonical representation for @string.

```foundation
fn InternString(string String) String
```

#### `Iterate`

Runs one iteration of the default main context.

Waits for an event when block is true. Returns true when something ran.

```foundation
fn Iterate(block bool) bool
```

#### `KeyFileErrorFrom`

Returns the KeyFileError for a native value.

```foundation
fn KeyFileErrorFrom(value i32) KeyFileError
```

#### `KeyFileErrorValue`

Returns the native value of a KeyFileError.

```foundation
fn KeyFileErrorValue(value KeyFileError) i32
```

#### `KeyFileFlagsKeepComments`

The KeepComments flag of KeyFileFlags.

```foundation
fn KeyFileFlagsKeepComments() u32
```

#### `KeyFileFlagsKeepTranslations`

The KeepTranslations flag of KeyFileFlags.

```foundation
fn KeyFileFlagsKeepTranslations() u32
```

#### `KeyFileFlagsNone`

The None flag of KeyFileFlags.

```foundation
fn KeyFileFlagsNone() u32
```

#### `KeyFileRemoveGroup`

Removes a group and returns false if it was absent.

```foundation
fn KeyFileRemoveGroup(file KeyFile, group String) bool
```

#### `LocalAddDays`

Returns the moment a number of calendar days later, or earlier when
negative, keeping the wall clock time as g_date_time_add_days does.

```foundation
fn LocalAddDays(moment LocalTime, days i32) LocalTime
```

#### `LocalAddMonths`

Moves a local moment by whole months, clamping the day to the month.

```foundation
fn LocalAddMonths(moment LocalTime, months i32) LocalTime
```

#### `LocalAddYears`

Moves a local moment by whole years, clamping the day to the month.

```foundation
fn LocalAddYears(moment LocalTime, years i32) LocalTime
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

#### `LocalFromIso8601`

Reads an ISO 8601 date and time in the local time zone; a time without
an offset is taken as local. None when the text is not ISO 8601.

```foundation
fn LocalFromIso8601(value String) Option<LocalTime>
```

#### `LocalNow`

Returns the current moment in the local time zone.

```foundation
fn LocalNow() LocalTime
```

#### `LocalTimeAt`

Returns a moment given in seconds since the Unix epoch, read in the
local time zone.

```foundation
fn LocalTimeAt(unixSeconds i64) LocalTime
```

#### `LocalTimeFromIso8601`

Interprets an ISO timestamp in the named zone, falling back to local time.

```foundation
fn LocalTimeFromIso8601(value String, zone String) Option<LocalTime>
```

#### `LocalTimeOf`

Returns the local moment with these fields, or nothing when GLib
rejects them, as g_date_time_new_local does.

```foundation
fn LocalTimeOf(year i32, month i32, day i32, hour i32, minute i32, second i32) Option<LocalTime>
```

#### `LocalUtcOffset`

Returns the local offset east of UTC in microseconds at the given Unix time.

```foundation
fn LocalUtcOffset(unixSeconds i64) i64
```

#### `Log`

Logs a message the way g_log does; an empty domain stands for no domain.

The record goes to the GLib writer, so G_MESSAGES_DEBUG, the journal and
the fatal masks behave as for g_log. LogLevelFlagsLevelError aborts.

```foundation
fn Log(domain String, level u32, message String) void
```

#### `LogGetAlwaysFatal`

Gets the current fatal mask.

```foundation
fn LogGetAlwaysFatal() u32
```

#### `LogGetDebugEnabled`

Return whether debug output from the GLib logging system is enabled.

```foundation
fn LogGetDebugEnabled() bool
```

#### `LogLevelFlagsFlagFatal`

The FlagFatal flag of LogLevelFlags.

```foundation
fn LogLevelFlagsFlagFatal() u32
```

#### `LogLevelFlagsFlagRecursion`

The FlagRecursion flag of LogLevelFlags.

```foundation
fn LogLevelFlagsFlagRecursion() u32
```

#### `LogLevelFlagsLevelCritical`

The LevelCritical flag of LogLevelFlags.

```foundation
fn LogLevelFlagsLevelCritical() u32
```

#### `LogLevelFlagsLevelDebug`

The LevelDebug flag of LogLevelFlags.

```foundation
fn LogLevelFlagsLevelDebug() u32
```

#### `LogLevelFlagsLevelError`

The LevelError flag of LogLevelFlags.

```foundation
fn LogLevelFlagsLevelError() u32
```

#### `LogLevelFlagsLevelInfo`

The LevelInfo flag of LogLevelFlags.

```foundation
fn LogLevelFlagsLevelInfo() u32
```

#### `LogLevelFlagsLevelMask`

The LevelMask flag of LogLevelFlags.

```foundation
fn LogLevelFlagsLevelMask() u32
```

#### `LogLevelFlagsLevelMessage`

The LevelMessage flag of LogLevelFlags.

```foundation
fn LogLevelFlagsLevelMessage() u32
```

#### `LogLevelFlagsLevelWarning`

The LevelWarning flag of LogLevelFlags.

```foundation
fn LogLevelFlagsLevelWarning() u32
```

#### `LogRemoveHandler`

Removes the log handler.

```foundation
fn LogRemoveHandler(logDomain String, handlerId u32) void
```

#### `LogSetAlwaysFatal`

Sets the message levels which are always fatal, in any log domain.

```foundation
fn LogSetAlwaysFatal(fatalMask u32) u32
```

#### `LogSetDebugEnabled`

Enable or disable debug output from the GLib logging system for all domains.

```foundation
fn LogSetDebugEnabled(enabled bool) void
```

#### `LogSetFatalMask`

Sets the log levels which are fatal in the given domain.

```foundation
fn LogSetFatalMask(logDomain String, fatalMask u32) u32
```

#### `LogSetHandlerFull`

Like [func@GLib.log_set_handler], but takes a destroy notify for the
@user_data.

```foundation
fn LogSetHandlerFull(logDomain String, logLevels u32, $logFunc fn(String, u32, String) void) u32
```

#### `LogWriterDefaultSetDebugDomains`

Reset the list of domains to be logged, that might be initially set by the
`G_MESSAGES_DEBUG` or `DEBUG_INVOCATION` environment variables.

```foundation
fn LogWriterDefaultSetDebugDomains(domains String) void
```

#### `LogWriterDefaultSetUseStderr`

Configure whether the built-in log functions will output all log messages to
`stderr`.

```foundation
fn LogWriterDefaultSetUseStderr(useStderr bool) void
```

#### `LogWriterDefaultWouldDrop`

Check whether [func@GLib.log_writer_default] and
[func@GLib.log_default_handler] would ignore a message with the given domain
and level.

```foundation
fn LogWriterDefaultWouldDrop(logLevel u32, logDomain String) bool
```

#### `LogWriterIsJournald`

Check whether the given @output_fd file descriptor is a connection to the
systemd journal, or something else (like a log file or `stdout` or `stderr`).

```foundation
fn LogWriterIsJournald(outputFd i32) bool
```

#### `LogWriterOutputFrom`

Returns the LogWriterOutput for a native value.

```foundation
fn LogWriterOutputFrom(value i32) LogWriterOutput
```

#### `LogWriterOutputValue`

Returns the native value of a LogWriterOutput.

```foundation
fn LogWriterOutputValue(value LogWriterOutput) i32
```

#### `LogWriterSupportsColor`

Check whether the given @output_fd file descriptor supports [ANSI color
escape sequences](https://en.wikipedia.org/wiki/ANSI_escape_code).

```foundation
fn LogWriterSupportsColor(outputFd i32) bool
```

#### `MainContextFlagsNone`

The None flag of MainContextFlags.

```foundation
fn MainContextFlagsNone() u32
```

#### `MainContextFlagsOwnerlessPolling`

The OwnerlessPolling flag of MainContextFlags.

```foundation
fn MainContextFlagsOwnerlessPolling() u32
```

#### `MainDepth`

Returns the depth of the stack of calls to [method@GLib.MainContext.dispatch]
on any #GMainContext in the current thread.

```foundation
fn MainDepth() i32
```

#### `MarkupCollectTypeBoolean`

The Boolean flag of MarkupCollectType.

```foundation
fn MarkupCollectTypeBoolean() u32
```

#### `MarkupCollectTypeInvalid`

The Invalid flag of MarkupCollectType.

```foundation
fn MarkupCollectTypeInvalid() u32
```

#### `MarkupCollectTypeOptional`

The Optional flag of MarkupCollectType.

```foundation
fn MarkupCollectTypeOptional() u32
```

#### `MarkupCollectTypeStrdup`

The Strdup flag of MarkupCollectType.

```foundation
fn MarkupCollectTypeStrdup() u32
```

#### `MarkupCollectTypeString`

The String flag of MarkupCollectType.

```foundation
fn MarkupCollectTypeString() u32
```

#### `MarkupCollectTypeTristate`

The Tristate flag of MarkupCollectType.

```foundation
fn MarkupCollectTypeTristate() u32
```

#### `MarkupErrorFrom`

Returns the MarkupError for a native value.

```foundation
fn MarkupErrorFrom(value i32) MarkupError
```

#### `MarkupErrorValue`

Returns the native value of a MarkupError.

```foundation
fn MarkupErrorValue(value MarkupError) i32
```

#### `MarkupEscapeText`

Escapes text so that the markup parser will parse it verbatim.

```foundation
fn MarkupEscapeText(textValue String, length isize) String
```

#### `MarkupParseFlagsDefaultFlags`

The DefaultFlags flag of MarkupParseFlags.

```foundation
fn MarkupParseFlagsDefaultFlags() u32
```

#### `MarkupParseFlagsDoNotUseThisUnsupportedFlag`

The DoNotUseThisUnsupportedFlag flag of MarkupParseFlags.

```foundation
fn MarkupParseFlagsDoNotUseThisUnsupportedFlag() u32
```

#### `MarkupParseFlagsIgnoreQualified`

The IgnoreQualified flag of MarkupParseFlags.

```foundation
fn MarkupParseFlagsIgnoreQualified() u32
```

#### `MarkupParseFlagsPrefixErrorPosition`

The PrefixErrorPosition flag of MarkupParseFlags.

```foundation
fn MarkupParseFlagsPrefixErrorPosition() u32
```

#### `MarkupParseFlagsTreatCdataAsText`

The TreatCdataAsText flag of MarkupParseFlags.

```foundation
fn MarkupParseFlagsTreatCdataAsText() u32
```

#### `Md5Hex`

Returns the MD5 digest of a text as lowercase hexadecimal.

```foundation
fn Md5Hex(value String) String
```

#### `Message`

Logs a normal message.

```foundation
fn Message(domain String, message String) void
```

#### `Mkdir`

A wrapper for the POSIX mkdir() function.

```foundation
fn Mkdir(filename String, mode i32) i32
```

#### `MkdirWithParents`

Create a directory if it doesn't already exist.

```foundation
fn MkdirWithParents(pathname String, mode i32) i32
```

#### `Mkdtemp`

Creates a private directory by replacing the trailing XXXXXX in a path.
Returns an empty string on failure.

```foundation
fn Mkdtemp(pattern String) String
```

#### `NativeBytesFromFull`

Wraps a native GBytes block, taking the reference the caller owns.

SAFETY: the pointer must be a GBytes reference owned by the caller.

```foundation
fn NativeBytesFromFull(pointer *void) NativeBytes
```

#### `NewCText`

Copies a String into native storage for one call.

```foundation
fn NewCText(value String) CText
```

#### `NewCTextList`

Copies each String into a null-terminated native vector.

```foundation
fn NewCTextList(values [String]) CTextList
```

#### `NewCTextListOf`

Moves the values of a list into a null-terminated native vector, in
order.

```foundation
fn NewCTextListOf($values own List<String>) CTextList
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

#### `NewKeyFile`

Creates an empty key file.

```foundation
fn NewKeyFile() KeyFile
```

#### `NewLocalDateTime`

Returns the local moment with these fields as a GDateTime, or nothing
when g_date_time_new_local rejects them.

```foundation
fn NewLocalDateTime(year i32, month i32, day i32, hour i32, minute i32, seconds f64) Option<DateTime>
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

#### `NewRegexSubject`

Copies a text for repeated searches.

```foundation
fn NewRegexSubject(value String) RegexSubject
```

#### `NewTextInput`

Reserves room for the prefix, one lookahead byte and a terminator.

```foundation
fn NewTextInput(limit i32) Option<TextInput>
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

#### `NumberParserErrorFrom`

Returns the NumberParserError for a native value.

```foundation
fn NumberParserErrorFrom(value i32) NumberParserError
```

#### `NumberParserErrorValue`

Returns the native value of a NumberParserError.

```foundation
fn NumberParserErrorValue(value NumberParserError) i32
```

#### `ObserveLogMessages`

Installs one process-wide log observer and keeps the default writer.
Both callbacks run on the logging thread. Limit applies to binary fields.

```foundation
fn ObserveLogMessages(limit isize, $enabled fn() bool, $receive fn(String) void) void
```

#### `OnErrorQuery`

Prompts the user with `[E]xit, [H]alt, show [S]tack trace or [P]roceed`.

```foundation
fn OnErrorQuery(prgName String) void
```

#### `OnErrorStackTrace`

Invokes gdb, which attaches to the current process and shows a stack trace.

```foundation
fn OnErrorStackTrace(prgName String) void
```

#### `OnceStatusFrom`

Returns the OnceStatus for a native value.

```foundation
fn OnceStatusFrom(value i32) OnceStatus
```

#### `OnceStatusValue`

Returns the native value of a OnceStatus.

```foundation
fn OnceStatusValue(value OnceStatus) i32
```

#### `OptionArgFrom`

Returns the OptionArg for a native value.

```foundation
fn OptionArgFrom(value i32) OptionArg
```

#### `OptionArgValue`

Returns the native value of a OptionArg.

```foundation
fn OptionArgValue(value OptionArg) i32
```

#### `OptionErrorFrom`

Returns the OptionError for a native value.

```foundation
fn OptionErrorFrom(value i32) OptionError
```

#### `OptionErrorValue`

Returns the native value of a OptionError.

```foundation
fn OptionErrorValue(value OptionError) i32
```

#### `OptionFlagsDeprecated`

The Deprecated flag of OptionFlags.

```foundation
fn OptionFlagsDeprecated() u32
```

#### `OptionFlagsFilename`

The Filename flag of OptionFlags.

```foundation
fn OptionFlagsFilename() u32
```

#### `OptionFlagsHidden`

The Hidden flag of OptionFlags.

```foundation
fn OptionFlagsHidden() u32
```

#### `OptionFlagsInMain`

The InMain flag of OptionFlags.

```foundation
fn OptionFlagsInMain() u32
```

#### `OptionFlagsNoArg`

The NoArg flag of OptionFlags.

```foundation
fn OptionFlagsNoArg() u32
```

#### `OptionFlagsNoalias`

The Noalias flag of OptionFlags.

```foundation
fn OptionFlagsNoalias() u32
```

#### `OptionFlagsNone`

The None flag of OptionFlags.

```foundation
fn OptionFlagsNone() u32
```

#### `OptionFlagsOptionalArg`

The OptionalArg flag of OptionFlags.

```foundation
fn OptionFlagsOptionalArg() u32
```

#### `OptionFlagsReverse`

The Reverse flag of OptionFlags.

```foundation
fn OptionFlagsReverse() u32
```

#### `PathGetBasename`

Gets the last component of the filename.

```foundation
fn PathGetBasename(fileName String) String
```

#### `PathGetDirname`

Gets the directory components of a file name.

```foundation
fn PathGetDirname(fileName String) String
```

#### `PathIsAbsolute`

Returns true if the given @file_name is an absolute file name.

```foundation
fn PathIsAbsolute(fileName String) bool
```

#### `PathSkipRoot`

Returns a pointer into @file_name after the root component, i.e.

```foundation
fn PathSkipRoot(fileName String) String
```

#### `PatternMatchSimple`

Matches a string against a pattern given as a string.

```foundation
fn PatternMatchSimple(pattern String, string String) bool
```

#### `ProgramSymbol`

Returns the address of a symbol that the running program or a library it
has loaded exports, or 0 when there is none.

```foundation
fn ProgramSymbol(name String) usize
```

#### `RandomDouble`

Returns a random #gdouble equally distributed over the range [0..1).

```foundation
fn RandomDouble() f64
```

#### `RandomDoubleRange`

Returns a random #gdouble equally distributed over the range [@begin..@end).

```foundation
fn RandomDoubleRange(begin f64, end f64) f64
```

#### `RandomInt`

Returns a random number from the shared GLib generator.

```foundation
fn RandomInt() u32
```

#### `RandomIntRange`

Returns a random #gint32 equally distributed over the range [@begin..@end-1].

```foundation
fn RandomIntRange(begin i32, end i32) i32
```

#### `RandomSetSeed`

Sets the seed for the global random number generator, which is used by the
g_random_* functions, to @seed.

```foundation
fn RandomSetSeed(seed u32) void
```

#### `RefCountCompare`

Compares the current value of @rc with @val.

```foundation
fn RefCountCompare(rc i32, val i32) bool
```

#### `RefStringAcquire`

Acquires a reference on a string.

```foundation
fn RefStringAcquire(str String) String
```

#### `RefStringEqual`

Compares two ref-counted strings for byte-by-byte equality.

```foundation
fn RefStringEqual(str1 String, str2 String) bool
```

#### `RefStringLength`

Retrieves the length of @str.

```foundation
fn RefStringLength(str String) usize
```

#### `RefStringNew`

Creates a new reference counted string and copies the contents of @str into
it.

```foundation
fn RefStringNew(str String) String
```

#### `RefStringNewIntern`

Creates a new reference counted string and copies the content of @str into
it.

```foundation
fn RefStringNewIntern(str String) String
```

#### `RefStringNewLen`

Creates a new reference counted string and copies the contents of @str into
it, up to @len bytes.

```foundation
fn RefStringNewLen(str String, len isize) String
```

#### `RefStringRelease`

Releases a reference on a string; if it was the last reference, the resources
allocated by the string are freed as well.

```foundation
fn RefStringRelease(str String) void
```

#### `RegexCaptureCount`

Returns how many groups an expression has.

```foundation
fn RegexCaptureCount(regex Regex) i32
```

#### `RegexCompileFlagsAnchored`

The Anchored flag of RegexCompileFlags.

```foundation
fn RegexCompileFlagsAnchored() u32
```

#### `RegexCompileFlagsCaseless`

The Caseless flag of RegexCompileFlags.

```foundation
fn RegexCompileFlagsCaseless() u32
```

#### `RegexCompileFlagsDefault`

The Default flag of RegexCompileFlags.

```foundation
fn RegexCompileFlagsDefault() u32
```

#### `RegexCompileFlagsDollarEndonly`

The DollarEndonly flag of RegexCompileFlags.

```foundation
fn RegexCompileFlagsDollarEndonly() u32
```

#### `RegexCompileFlagsDotall`

The Dotall flag of RegexCompileFlags.

```foundation
fn RegexCompileFlagsDotall() u32
```

#### `RegexCompileFlagsDupnames`

The Dupnames flag of RegexCompileFlags.

```foundation
fn RegexCompileFlagsDupnames() u32
```

#### `RegexCompileFlagsExtended`

The Extended flag of RegexCompileFlags.

```foundation
fn RegexCompileFlagsExtended() u32
```

#### `RegexCompileFlagsFirstline`

The Firstline flag of RegexCompileFlags.

```foundation
fn RegexCompileFlagsFirstline() u32
```

#### `RegexCompileFlagsMultiline`

The Multiline flag of RegexCompileFlags.

```foundation
fn RegexCompileFlagsMultiline() u32
```

#### `RegexCompileFlagsNewlineCr`

The NewlineCr flag of RegexCompileFlags.

```foundation
fn RegexCompileFlagsNewlineCr() u32
```

#### `RegexCompileFlagsNewlineLf`

The NewlineLf flag of RegexCompileFlags.

```foundation
fn RegexCompileFlagsNewlineLf() u32
```

#### `RegexCompileFlagsNewlineReserved1`

The NewlineReserved1 flag of RegexCompileFlags.

```foundation
fn RegexCompileFlagsNewlineReserved1() u32
```

#### `RegexCompileFlagsNoAutoCapture`

The NoAutoCapture flag of RegexCompileFlags.

```foundation
fn RegexCompileFlagsNoAutoCapture() u32
```

#### `RegexCompileFlagsOptimize`

The Optimize flag of RegexCompileFlags.

```foundation
fn RegexCompileFlagsOptimize() u32
```

#### `RegexCompileFlagsRaw`

The Raw flag of RegexCompileFlags.

```foundation
fn RegexCompileFlagsRaw() u32
```

#### `RegexCompileFlagsUngreedy`

The Ungreedy flag of RegexCompileFlags.

```foundation
fn RegexCompileFlagsUngreedy() u32
```

#### `RegexErrorFrom`

Returns the RegexError for a native value.

```foundation
fn RegexErrorFrom(value i32) RegexError
```

#### `RegexErrorValue`

Returns the native value of a RegexError.

```foundation
fn RegexErrorValue(value RegexError) i32
```

#### `RegexEscapeString`

Escapes every character that has a meaning in a regular expression.

```foundation
fn RegexEscapeString(value String) String
```

#### `RegexGroupNumber`

Returns the number of a named group, or -1 when there is none.

```foundation
fn RegexGroupNumber(regex Regex, name String) i32
```

#### `RegexMatchAt`

Searches a subject from a byte position; the match may start later
unless the expression or the options anchor it.

```foundation
fn RegexMatchAt(regex Regex, subject RegexSubject, start i32, matchOptions u32) Option<RegexHit>
```

#### `RegexMatchFlagsAnchored`

The Anchored flag of RegexMatchFlags.

```foundation
fn RegexMatchFlagsAnchored() u32
```

#### `RegexMatchFlagsBsrAny`

The BsrAny flag of RegexMatchFlags.

```foundation
fn RegexMatchFlagsBsrAny() u32
```

#### `RegexMatchFlagsBsrAnycrlf`

The BsrAnycrlf flag of RegexMatchFlags.

```foundation
fn RegexMatchFlagsBsrAnycrlf() u32
```

#### `RegexMatchFlagsDefault`

The Default flag of RegexMatchFlags.

```foundation
fn RegexMatchFlagsDefault() u32
```

#### `RegexMatchFlagsNewlineAny`

The NewlineAny flag of RegexMatchFlags.

```foundation
fn RegexMatchFlagsNewlineAny() u32
```

#### `RegexMatchFlagsNewlineAnycrlf`

The NewlineAnycrlf flag of RegexMatchFlags.

```foundation
fn RegexMatchFlagsNewlineAnycrlf() u32
```

#### `RegexMatchFlagsNewlineCr`

The NewlineCr flag of RegexMatchFlags.

```foundation
fn RegexMatchFlagsNewlineCr() u32
```

#### `RegexMatchFlagsNewlineCrlf`

The NewlineCrlf flag of RegexMatchFlags.

```foundation
fn RegexMatchFlagsNewlineCrlf() u32
```

#### `RegexMatchFlagsNewlineLf`

The NewlineLf flag of RegexMatchFlags.

```foundation
fn RegexMatchFlagsNewlineLf() u32
```

#### `RegexMatchFlagsNotbol`

The Notbol flag of RegexMatchFlags.

```foundation
fn RegexMatchFlagsNotbol() u32
```

#### `RegexMatchFlagsNotempty`

The Notempty flag of RegexMatchFlags.

```foundation
fn RegexMatchFlagsNotempty() u32
```

#### `RegexMatchFlagsNotemptyAtstart`

The NotemptyAtstart flag of RegexMatchFlags.

```foundation
fn RegexMatchFlagsNotemptyAtstart() u32
```

#### `RegexMatchFlagsNoteol`

The Noteol flag of RegexMatchFlags.

```foundation
fn RegexMatchFlagsNoteol() u32
```

#### `RegexMatchFlagsPartial`

The Partial flag of RegexMatchFlags.

```foundation
fn RegexMatchFlagsPartial() u32
```

#### `RegexMatchFlagsPartialHard`

The PartialHard flag of RegexMatchFlags.

```foundation
fn RegexMatchFlagsPartialHard() u32
```

#### `RegexMatchFlagsPartialSoft`

The PartialSoft flag of RegexMatchFlags.

```foundation
fn RegexMatchFlagsPartialSoft() u32
```

#### `RegexMaxBackref`

Returns the highest back reference an expression uses, 0 for none.

```foundation
fn RegexMaxBackref(regex Regex) i32
```

#### `RegexNew`

Compiles a regular expression; options come from the RegexCompileFlags and
RegexMatchFlags functions combined with |.

```foundation
fn RegexNew(pattern String, compileOptions u32, matchOptions u32) Result<Regex, Error>
```

#### `ReloadUserSpecialDirsCache`

Resets the cache used for g_get_user_special_dir(), so that the latest
on-disk version is used.

```foundation
fn ReloadUserSpecialDirsCache() void
```

#### `Remove`

A wrapper for the POSIX remove() function.

```foundation
fn Remove(filename String) i32
```

#### `Rename`

A wrapper for the POSIX rename() function.

```foundation
fn Rename(oldfilename String, newfilename String) i32
```

#### `Rmdir`

A wrapper for the POSIX rmdir() function.

```foundation
fn Rmdir(filename String) i32
```

#### `SeekTypeFrom`

Returns the SeekType for a native value.

```foundation
fn SeekTypeFrom(value i32) SeekType
```

#### `SeekTypeValue`

Returns the native value of a SeekType.

```foundation
fn SeekTypeValue(value SeekType) i32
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

#### `ShellErrorFrom`

Returns the ShellError for a native value.

```foundation
fn ShellErrorFrom(value i32) ShellError
```

#### `ShellErrorValue`

Returns the native value of a ShellError.

```foundation
fn ShellErrorValue(value ShellError) i32
```

#### `ShellQuote`

Quotes a string so that the shell (/bin/sh) will interpret the quoted string
to mean @unquoted_string.

```foundation
fn ShellQuote(unquotedString String) String
```

#### `ShellUnquote`

Unquotes a string as the shell (/bin/sh) would.

```foundation
fn ShellUnquote(quotedString String) Result<String, Error>
```

#### `SliceConfigFrom`

Returns the SliceConfig for a native value.

```foundation
fn SliceConfigFrom(value i32) SliceConfig
```

#### `SliceConfigValue`

Returns the native value of a SliceConfig.

```foundation
fn SliceConfigValue(value SliceConfig) i32
```

#### `SliceGetConfig`

Calls g_slice_get_config.

```foundation
fn SliceGetConfig(ckey SliceConfig) i64
```

#### `SliceGetConfigState`

Calls g_slice_get_config_state.

```foundation
fn SliceGetConfigState(ckey SliceConfig, address i64, nValues u32) i64
```

#### `SliceSetConfig`

Calls g_slice_set_config.

```foundation
fn SliceSetConfig(ckey SliceConfig, valueValue i64) void
```

#### `SourceRemove`

Removes the source with the given ID from the default main context.

```foundation
fn SourceRemove(tag u32) bool
```

#### `SpacedPrimesClosest`

Gets the smallest prime number from a built-in array of primes which is
larger than @num.

```foundation
fn SpacedPrimesClosest(num u32) u32
```

#### `SpawnCheckWaitStatus`

Set @error if @wait_status indicates the child exited abnormally (e.g.

```foundation
fn SpawnCheckWaitStatus(waitStatus i32) Result<bool, Error>
```

#### `SpawnCommandLineAsync`

A simple version of g_spawn_async() that parses a command line with
g_shell_parse_argv() and passes it to g_spawn_async().

```foundation
fn SpawnCommandLineAsync(commandLine String) Result<bool, Error>
```

#### `SpawnErrorFrom`

Returns the SpawnError for a native value.

```foundation
fn SpawnErrorFrom(value i32) SpawnError
```

#### `SpawnErrorValue`

Returns the native value of a SpawnError.

```foundation
fn SpawnErrorValue(value SpawnError) i32
```

#### `SpawnFlagsChildInheritsStderr`

The ChildInheritsStderr flag of SpawnFlags.

```foundation
fn SpawnFlagsChildInheritsStderr() u32
```

#### `SpawnFlagsChildInheritsStdin`

The ChildInheritsStdin flag of SpawnFlags.

```foundation
fn SpawnFlagsChildInheritsStdin() u32
```

#### `SpawnFlagsChildInheritsStdout`

The ChildInheritsStdout flag of SpawnFlags.

```foundation
fn SpawnFlagsChildInheritsStdout() u32
```

#### `SpawnFlagsCloexecPipes`

The CloexecPipes flag of SpawnFlags.

```foundation
fn SpawnFlagsCloexecPipes() u32
```

#### `SpawnFlagsDefault`

The Default flag of SpawnFlags.

```foundation
fn SpawnFlagsDefault() u32
```

#### `SpawnFlagsDoNotReapChild`

The DoNotReapChild flag of SpawnFlags.

```foundation
fn SpawnFlagsDoNotReapChild() u32
```

#### `SpawnFlagsFileAndArgvZero`

The FileAndArgvZero flag of SpawnFlags.

```foundation
fn SpawnFlagsFileAndArgvZero() u32
```

#### `SpawnFlagsLeaveDescriptorsOpen`

The LeaveDescriptorsOpen flag of SpawnFlags.

```foundation
fn SpawnFlagsLeaveDescriptorsOpen() u32
```

#### `SpawnFlagsSearchPath`

The SearchPath flag of SpawnFlags.

```foundation
fn SpawnFlagsSearchPath() u32
```

#### `SpawnFlagsSearchPathFromEnvp`

The SearchPathFromEnvp flag of SpawnFlags.

```foundation
fn SpawnFlagsSearchPathFromEnvp() u32
```

#### `SpawnFlagsStderrToDevNull`

The StderrToDevNull flag of SpawnFlags.

```foundation
fn SpawnFlagsStderrToDevNull() u32
```

#### `SpawnFlagsStdinFromDevNull`

The StdinFromDevNull flag of SpawnFlags.

```foundation
fn SpawnFlagsStdinFromDevNull() u32
```

#### `SpawnFlagsStdoutToDevNull`

The StdoutToDevNull flag of SpawnFlags.

```foundation
fn SpawnFlagsStdoutToDevNull() u32
```

#### `SpawnWatched`

Starts a command, a program found on PATH followed by its arguments,
without waiting for it.

Exited gets the wait status once the program ends. Returns the process
id, or the error message.

```foundation
fn SpawnWatched($command own Queue<String>, $exited fn(i32) void) Result<i32, String>
```

#### `SpawnWatchedSilent`

Starts a command like SpawnWatched, with its output and errors
discarded.

```foundation
fn SpawnWatchedSilent($command own Queue<String>, $exited fn(i32) void) Result<i32, String>
```

#### `Stpcpy`

Copies a nul-terminated string into the destination buffer, including the
trailing nul byte, and returns a pointer to the trailing nul byte in `dest`.

```foundation
fn Stpcpy(dest String, src String) String
```

#### `StrHasPrefix`

Looks whether the string @str begins with @prefix.

```foundation
fn StrHasPrefix(str String, prefix String) bool
```

#### `StrHasSuffix`

Looks whether a string ends with @suffix.

```foundation
fn StrHasSuffix(str String, suffix String) bool
```

#### `StrIsAscii`

Determines if a string is pure ASCII.

```foundation
fn StrIsAscii(str String) bool
```

#### `StrMatchString`

Checks if a search conducted for @search_term should match @potential_hit.

```foundation
fn StrMatchString(searchTerm String, potentialHit String, acceptAlternates bool) bool
```

#### `StrToAscii`

Transliterate @str to plain ASCII.

```foundation
fn StrToAscii(str String, fromLocale String) String
```

#### `Strchomp`

Removes trailing whitespace from a string.

```foundation
fn Strchomp(string String) String
```

#### `Strchug`

Removes leading whitespace from a string, by moving the rest of the
characters forward.

```foundation
fn Strchug(string String) String
```

#### `Strcmp0`

Compares @str1 and @str2 like `strcmp()`.

```foundation
fn Strcmp0(str1 String, str2 String) i32
```

#### `Strcompress`

Makes a copy of a string replacing C string-style escape sequences with their
one byte equivalent: - `\b` → [U+0008
Backspace](https://en.wikipedia.org/wiki/Backspace) - `\f` → [U+000C Form
Feed](https://en.wikipedia.org/wiki/Form_feed) - `\n` → [U+000A Line
Feed](https://en.wikipedia.org/wiki/Newline) - `\r` → [U+000D Carriage
Return](https://en.wikipedia.org/wiki/Carriage_return) - `\t` → [U+0009
Horizontal Tabulation](https://en.wikipedia.org/wiki/Tab_character) - `\v`
→ [U+000B Vertical Tabulation](https://en.wikipedia.org/wiki/Vertical_Tab)
- `\` followed by one to three octal digits → the numeric value (mod 256) -
`\` followed by any other character → the character as is.

```foundation
fn Strcompress(source String) String
```

#### `Strerror`

Returns a string corresponding to the given error code, e.g.

```foundation
fn Strerror(errnum i32) String
```

#### `Strescape`

It replaces the following special characters in the string @source with their
corresponding C escape sequence: | Symbol | Escape | | [U+0008
Backspace](https://en.wikipedia.org/wiki/Backspace) | `\b` | | [U+000C Form
Feed](https://en.wikipedia.org/wiki/Form_feed) | `\f` | | [U+000A Line
Feed](https://en.wikipedia.org/wiki/Newline) | `\n` | | [U+000D Carriage
Return](https://en.wikipedia.org/wiki/Carriage_return) | `\r` | | [U+0009
Horizontal Tabulation](https://en.wikipedia.org/wiki/Tab_character) | `\t` |
| [U+000B Vertical Tabulation](https://en.wikipedia.org/wiki/Vertical_Tab) |
`\v` | It also inserts a backslash (`\`) before any backslash or a double
quote (`"`).

```foundation
fn Strescape(source String, exceptions String) String
```

#### `StripContext`

An auxiliary function for gettext() support (see Q_()).

```foundation
fn StripContext(msgid String, msgval String) String
```

#### `Strlcat`

Portability wrapper that calls `strlcat()` on systems which have it, and
emulates it otherwise.

```foundation
fn Strlcat(dest String, src String, destSize usize) usize
```

#### `Strlcpy`

Portability wrapper that calls `strlcpy()` on systems which have it, and
emulates `strlcpy()` otherwise.

```foundation
fn Strlcpy(dest String, src String, destSize usize) usize
```

#### `Strndup`

Duplicates the first @n bytes of a string, returning a newly-allocated buffer
@n + 1 bytes long which will always be nul-terminated.

```foundation
fn Strndup(str String, n usize) String
```

#### `Strreverse`

Reverses all of the bytes in a string.

```foundation
fn Strreverse(string String) String
```

#### `Strrstr`

Searches the string @haystack for the last occurrence of the string @needle.

```foundation
fn Strrstr(haystack String, needle String) String
```

#### `StrrstrLen`

Searches the string @haystack for the last occurrence of the string @needle,
limiting the length of the search to @haystack_len.

```foundation
fn StrrstrLen(haystack String, haystackLen isize, needle String) String
```

#### `Strsignal`

Returns a string describing the given signal, e.g.

```foundation
fn Strsignal(signum i32) String
```

#### `StrstrLen`

Searches the string @haystack for the first occurrence of the string @needle,
limiting the length of the search to @haystack_len or a nul terminator byte
(whichever is reached first).

```foundation
fn StrstrLen(haystack String, haystackLen isize, needle String) String
```

#### `StrvGetType`

Calls g_strv_get_type.

```foundation
fn StrvGetType() usize
```

#### `TestAssertExpectedMessagesInternal`

Calls g_test_assert_expected_messages_internal.

```foundation
fn TestAssertExpectedMessagesInternal(domain String, file String, line i32, func String) void
```

#### `TestBug`

Adds a message to test reports that associates a bug URI with a test case.

```foundation
fn TestBug(bugUriSnippet String) void
```

#### `TestBugBase`

Specifies the base URI for bug reports.

```foundation
fn TestBugBase(uriPattern String) void
```

#### `TestDisableCrashReporting`

Attempts to disable system crash reporting infrastructure.

```foundation
fn TestDisableCrashReporting() void
```

#### `TestExpectMessage`

Indicates that a message with the given @log_domain and @log_level, with text
matching @pattern, is expected to be logged.

```foundation
fn TestExpectMessage(logDomain String, logLevel u32, pattern String) void
```

#### `TestFail`

Indicates that a test failed.

```foundation
fn TestFail() void
```

#### `TestFailed`

Returns whether a test has already failed.

```foundation
fn TestFailed() bool
```

#### `TestFileTypeFrom`

Returns the TestFileType for a native value.

```foundation
fn TestFileTypeFrom(value i32) TestFileType
```

#### `TestFileTypeValue`

Returns the native value of a TestFileType.

```foundation
fn TestFileTypeValue(value TestFileType) i32
```

#### `TestGetDir`

Gets the pathname of the directory containing test files of the type
specified by @file_type.

```foundation
fn TestGetDir(fileType TestFileType) String
```

#### `TestGetPath`

Gets the test path for the test currently being run.

```foundation
fn TestGetPath() String
```

#### `TestIncomplete`

Indicates that a test failed because of some incomplete functionality.

```foundation
fn TestIncomplete(msg String) void
```

#### `TestLogTypeFrom`

Returns the TestLogType for a native value.

```foundation
fn TestLogTypeFrom(value i32) TestLogType
```

#### `TestLogTypeName`

Calls g_test_log_type_name.

```foundation
fn TestLogTypeName(logType TestLogType) String
```

#### `TestLogTypeValue`

Returns the native value of a TestLogType.

```foundation
fn TestLogTypeValue(value TestLogType) i32
```

#### `TestRandDouble`

Gets a reproducible random floating point number.

```foundation
fn TestRandDouble() f64
```

#### `TestRandDoubleRange`

Gets a reproducible random floating point number out of a specified range.

```foundation
fn TestRandDoubleRange(rangeStart f64, rangeEnd f64) f64
```

#### `TestRandInt`

Gets a reproducible random integer number.

```foundation
fn TestRandInt() i32
```

#### `TestRandIntRange`

Gets a reproducible random integer number out of a specified range.

```foundation
fn TestRandIntRange(begin i32, end i32) i32
```

#### `TestResultFrom`

Returns the TestResult for a native value.

```foundation
fn TestResultFrom(value i32) TestResult
```

#### `TestResultValue`

Returns the native value of a TestResult.

```foundation
fn TestResultValue(value TestResult) i32
```

#### `TestRun`

Runs all tests under the toplevel suite.

```foundation
fn TestRun() i32
```

#### `TestSetNonfatalAssertions`

Changes the behaviour of the various assertion macros.

```foundation
fn TestSetNonfatalAssertions() void
```

#### `TestSkip`

Indicates that a test was skipped.

```foundation
fn TestSkip(msg String) void
```

#### `TestSubprocess`

Returns true if the test program is running under
[func@GLib.test_trap_subprocess].

```foundation
fn TestSubprocess() bool
```

#### `TestSubprocessFlagsDefault`

The Default flag of TestSubprocessFlags.

```foundation
fn TestSubprocessFlagsDefault() u32
```

#### `TestSubprocessFlagsInheritDescriptors`

The InheritDescriptors flag of TestSubprocessFlags.

```foundation
fn TestSubprocessFlagsInheritDescriptors() u32
```

#### `TestSubprocessFlagsInheritStderr`

The InheritStderr flag of TestSubprocessFlags.

```foundation
fn TestSubprocessFlagsInheritStderr() u32
```

#### `TestSubprocessFlagsInheritStdin`

The InheritStdin flag of TestSubprocessFlags.

```foundation
fn TestSubprocessFlagsInheritStdin() u32
```

#### `TestSubprocessFlagsInheritStdout`

The InheritStdout flag of TestSubprocessFlags.

```foundation
fn TestSubprocessFlagsInheritStdout() u32
```

#### `TestSummary`

Sets the summary for a test.

```foundation
fn TestSummary(summary String) void
```

#### `TestTimerElapsed`

Gets the number of seconds since the last start of the timer with
[func@GLib.test_timer_start].

```foundation
fn TestTimerElapsed() f64
```

#### `TestTimerLast`

Reports the last result of [func@GLib.test_timer_elapsed].

```foundation
fn TestTimerLast() f64
```

#### `TestTimerStart`

Starts a timing test.

```foundation
fn TestTimerStart() void
```

#### `TestTrapAssertions`

Calls g_test_trap_assertions.

```foundation
fn TestTrapAssertions(domain String, file String, line i32, func String, assertionFlags u64, pattern String) void
```

#### `TestTrapHasPassed`

Checks the result of the last [func@GLib.test_trap_subprocess] call.

```foundation
fn TestTrapHasPassed() bool
```

#### `TestTrapHasSkipped`

Checks the result of the last [func@GLib.test_trap_subprocess] call.

```foundation
fn TestTrapHasSkipped() bool
```

#### `TestTrapReachedTimeout`

Checks the result of the last [func@GLib.test_trap_subprocess] call.

```foundation
fn TestTrapReachedTimeout() bool
```

#### `TestTrapSubprocess`

Respawns the test program to run only @test_path in a subprocess.

```foundation
fn TestTrapSubprocess(testPath String, usecTimeout u64, testFlags u32) void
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

#### `TextListFromFull`

Copies a vector transferred to the caller and releases it with
g_strfreev. A null pointer gives an empty list.

SAFETY: the pointer must be null or a g_malloc NULL-terminated vector
owned by the caller.

```foundation
fn TextListFromFull(pointer **u8) own List<String>
```

#### `TextListFromPointer`

Copies a NULL-terminated native text vector; the vector stays owned by
the caller. A null pointer gives an empty list.

SAFETY: the pointer must be null or a valid NULL-terminated vector of
UTF-8 texts.

```foundation
fn TextListFromPointer(pointer **const u8) own List<String>
```

#### `ThreadErrorFrom`

Returns the ThreadError for a native value.

```foundation
fn ThreadErrorFrom(value i32) ThreadError
```

#### `ThreadErrorValue`

Returns the native value of a ThreadError.

```foundation
fn ThreadErrorValue(value ThreadError) i32
```

#### `TimeTypeFrom`

Returns the TimeType for a native value.

```foundation
fn TimeTypeFrom(value i32) TimeType
```

#### `TimeTypeValue`

Returns the native value of a TimeType.

```foundation
fn TimeTypeValue(value TimeType) i32
```

#### `TimeoutAddFull`

Sets a function to be called at regular intervals, with the given priority.

```foundation
fn TimeoutAddFull(priority i32, interval u32, $function fn() bool) u32
```

#### `TimeoutAddSecondsFull`

Sets a function to be called at regular intervals, with @priority.

```foundation
fn TimeoutAddSecondsFull(priority i32, interval u32, $function fn() bool) u32
```

#### `TokenTypeFrom`

Returns the TokenType for a native value.

```foundation
fn TokenTypeFrom(value i32) TokenType
```

#### `TokenTypeValue`

Returns the native value of a TokenType.

```foundation
fn TokenTypeValue(value TokenType) i32
```

#### `TraverseFlagsAll`

The All flag of TraverseFlags.

```foundation
fn TraverseFlagsAll() u32
```

#### `TraverseFlagsLeafs`

The Leafs flag of TraverseFlags.

```foundation
fn TraverseFlagsLeafs() u32
```

#### `TraverseFlagsLeaves`

The Leaves flag of TraverseFlags.

```foundation
fn TraverseFlagsLeaves() u32
```

#### `TraverseFlagsMask`

The Mask flag of TraverseFlags.

```foundation
fn TraverseFlagsMask() u32
```

#### `TraverseFlagsNonLeafs`

The NonLeafs flag of TraverseFlags.

```foundation
fn TraverseFlagsNonLeafs() u32
```

#### `TraverseFlagsNonLeaves`

The NonLeaves flag of TraverseFlags.

```foundation
fn TraverseFlagsNonLeaves() u32
```

#### `TraverseTypeFrom`

Returns the TraverseType for a native value.

```foundation
fn TraverseTypeFrom(value i32) TraverseType
```

#### `TraverseTypeValue`

Returns the native value of a TraverseType.

```foundation
fn TraverseTypeValue(value TraverseType) i32
```

#### `UnicharBreakType`

Determines the break type of @c.

```foundation
fn UnicharBreakType(c u32) UnicodeBreakType
```

#### `UnicharCombiningClass`

Determines the canonical combining class of a Unicode character.

```foundation
fn UnicharCombiningClass(uc u32) i32
```

#### `UnicharDigitValue`

Determines the numeric value of a character as a decimal digit.

```foundation
fn UnicharDigitValue(c u32) i32
```

#### `UnicharGetScript`

Looks up the #GUnicodeScript for a particular character (as defined by
Unicode Standard Annex \#24).

```foundation
fn UnicharGetScript(ch u32) UnicodeScript
```

#### `UnicharIsalnum`

Determines whether a character is alphanumeric.

```foundation
fn UnicharIsalnum(c u32) bool
```

#### `UnicharIsalpha`

Determines whether a character is alphabetic (i.e.

```foundation
fn UnicharIsalpha(c u32) bool
```

#### `UnicharIscntrl`

Determines whether a character is a control character.

```foundation
fn UnicharIscntrl(c u32) bool
```

#### `UnicharIsdefined`

Determines if a given character is assigned in the Unicode standard.

```foundation
fn UnicharIsdefined(c u32) bool
```

#### `UnicharIsdigit`

Determines whether a character is numeric (i.e.

```foundation
fn UnicharIsdigit(c u32) bool
```

#### `UnicharIsgraph`

Determines whether a character is printable and not a space (returns false
for control characters, format characters, and spaces).

```foundation
fn UnicharIsgraph(c u32) bool
```

#### `UnicharIslower`

Determines whether a character is a lowercase letter.

```foundation
fn UnicharIslower(c u32) bool
```

#### `UnicharIsmark`

Determines whether a character is a mark (non-spacing mark, combining mark,
or enclosing mark in Unicode speak).

```foundation
fn UnicharIsmark(c u32) bool
```

#### `UnicharIsprint`

Determines whether a character is printable.

```foundation
fn UnicharIsprint(c u32) bool
```

#### `UnicharIspunct`

Determines whether a character is punctuation or a symbol.

```foundation
fn UnicharIspunct(c u32) bool
```

#### `UnicharIsspace`

Determines whether a character is a space, tab, or line separator (newline,
carriage return, etc.).

```foundation
fn UnicharIsspace(c u32) bool
```

#### `UnicharIstitle`

Determines if a character is titlecase.

```foundation
fn UnicharIstitle(c u32) bool
```

#### `UnicharIsupper`

Reports whether a character is an upper case letter.

```foundation
fn UnicharIsupper(c u32) bool
```

#### `UnicharIswide`

Determines if a character is typically rendered in a double-width cell.

```foundation
fn UnicharIswide(c u32) bool
```

#### `UnicharIswideCjk`

Determines if a character is typically rendered in a double-width cell under
legacy East Asian locales.

```foundation
fn UnicharIswideCjk(c u32) bool
```

#### `UnicharIsxdigit`

Determines if a character is a hexadecimal digit.

```foundation
fn UnicharIsxdigit(c u32) bool
```

#### `UnicharIszerowidth`

Determines if a given character typically takes zero width when rendered.

```foundation
fn UnicharIszerowidth(c u32) bool
```

#### `UnicharToUtf8`

Encodes a character as UTF-8.

```foundation
fn UnicharToUtf8(c u32) String
```

#### `UnicharTolower`

Converts a character to lower case.

```foundation
fn UnicharTolower(c u32) u32
```

#### `UnicharTotitle`

Converts a character to the titlecase.

```foundation
fn UnicharTotitle(c u32) u32
```

#### `UnicharToupper`

Converts a character to uppercase.

```foundation
fn UnicharToupper(c u32) u32
```

#### `UnicharType`

Classifies a Unicode character by type.

```foundation
fn UnicharType(c u32) UnicodeType
```

#### `UnicharValidate`

Checks whether @ch is a valid Unicode character.

```foundation
fn UnicharValidate(ch u32) bool
```

#### `UnicharXdigitValue`

Determines the numeric value of a character as a hexadecimal digit.

```foundation
fn UnicharXdigitValue(c u32) i32
```

#### `UnicodeBreakTypeFrom`

Returns the UnicodeBreakType for a native value.

```foundation
fn UnicodeBreakTypeFrom(value i32) UnicodeBreakType
```

#### `UnicodeBreakTypeValue`

Returns the native value of a UnicodeBreakType.

```foundation
fn UnicodeBreakTypeValue(value UnicodeBreakType) i32
```

#### `UnicodeScriptFrom`

Returns the UnicodeScript for a native value.

```foundation
fn UnicodeScriptFrom(value i32) UnicodeScript
```

#### `UnicodeScriptValue`

Returns the native value of a UnicodeScript.

```foundation
fn UnicodeScriptValue(value UnicodeScript) i32
```

#### `UnicodeTypeFrom`

Returns the UnicodeType for a native value.

```foundation
fn UnicodeTypeFrom(value i32) UnicodeType
```

#### `UnicodeTypeValue`

Returns the native value of a UnicodeType.

```foundation
fn UnicodeTypeValue(value UnicodeType) i32
```

#### `UnixFromIso8601`

Reads an ISO 8601 date and time as seconds since 1970; a time without
an offset is taken as UTC. None when the text is not ISO 8601.

```foundation
fn UnixFromIso8601(value String) Option<i64>
```

#### `Unlink`

A wrapper for the POSIX unlink() function.

```foundation
fn Unlink(filename String) i32
```

#### `Unsetenv`

Removes an environment variable from the environment.

```foundation
fn Unsetenv(variable String) void
```

#### `UriErrorFrom`

Returns the UriError for a native value.

```foundation
fn UriErrorFrom(value i32) UriError
```

#### `UriErrorValue`

Returns the native value of a UriError.

```foundation
fn UriErrorValue(value UriError) i32
```

#### `UriEscapeString`

Escapes a string for use in a URI.

```foundation
fn UriEscapeString(unescaped String, reservedCharsAllowed String, allowUtf8 bool) String
```

#### `UriFlagsEncoded`

The Encoded flag of UriFlags.

```foundation
fn UriFlagsEncoded() u32
```

#### `UriFlagsEncodedFragment`

The EncodedFragment flag of UriFlags.

```foundation
fn UriFlagsEncodedFragment() u32
```

#### `UriFlagsEncodedPath`

The EncodedPath flag of UriFlags.

```foundation
fn UriFlagsEncodedPath() u32
```

#### `UriFlagsEncodedQuery`

The EncodedQuery flag of UriFlags.

```foundation
fn UriFlagsEncodedQuery() u32
```

#### `UriFlagsHasAuthParams`

The HasAuthParams flag of UriFlags.

```foundation
fn UriFlagsHasAuthParams() u32
```

#### `UriFlagsHasPassword`

The HasPassword flag of UriFlags.

```foundation
fn UriFlagsHasPassword() u32
```

#### `UriFlagsNonDns`

The NonDns flag of UriFlags.

```foundation
fn UriFlagsNonDns() u32
```

#### `UriFlagsNone`

The None flag of UriFlags.

```foundation
fn UriFlagsNone() u32
```

#### `UriFlagsParseRelaxed`

The ParseRelaxed flag of UriFlags.

```foundation
fn UriFlagsParseRelaxed() u32
```

#### `UriFlagsSchemeNormalize`

The SchemeNormalize flag of UriFlags.

```foundation
fn UriFlagsSchemeNormalize() u32
```

#### `UriHideFlagsAuthParams`

The AuthParams flag of UriHideFlags.

```foundation
fn UriHideFlagsAuthParams() u32
```

#### `UriHideFlagsFragment`

The Fragment flag of UriHideFlags.

```foundation
fn UriHideFlagsFragment() u32
```

#### `UriHideFlagsNone`

The None flag of UriHideFlags.

```foundation
fn UriHideFlagsNone() u32
```

#### `UriHideFlagsPassword`

The Password flag of UriHideFlags.

```foundation
fn UriHideFlagsPassword() u32
```

#### `UriHideFlagsQuery`

The Query flag of UriHideFlags.

```foundation
fn UriHideFlagsQuery() u32
```

#### `UriHideFlagsUserinfo`

The Userinfo flag of UriHideFlags.

```foundation
fn UriHideFlagsUserinfo() u32
```

#### `UriParamsFlagsCaseInsensitive`

The CaseInsensitive flag of UriParamsFlags.

```foundation
fn UriParamsFlagsCaseInsensitive() u32
```

#### `UriParamsFlagsNone`

The None flag of UriParamsFlags.

```foundation
fn UriParamsFlagsNone() u32
```

#### `UriParamsFlagsParseRelaxed`

The ParseRelaxed flag of UriParamsFlags.

```foundation
fn UriParamsFlagsParseRelaxed() u32
```

#### `UriParamsFlagsWwwForm`

The WwwForm flag of UriParamsFlags.

```foundation
fn UriParamsFlagsWwwForm() u32
```

#### `UriParse`

Parses an absolute URI; flags come from the UriFlags functions combined
with |.

```foundation
fn UriParse(value String, flags u32) Result<Uri, Error>
```

#### `UserDirectoryFrom`

Returns the UserDirectory for a native value.

```foundation
fn UserDirectoryFrom(value i32) UserDirectory
```

#### `UserDirectoryValue`

Returns the native value of a UserDirectory.

```foundation
fn UserDirectoryValue(value UserDirectory) i32
```

#### `Usleep`

Pauses the current thread for the given number of microseconds.

```foundation
fn Usleep(microseconds u64) void
```

#### `UtcTimeOf`

Returns the moment given in UTC, read in the local time zone.

```foundation
fn UtcTimeOf(year i32, month i32, day i32, hour i32, minute i32, second i32) Option<LocalTime>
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

#### `Utf8CollateKey`

Converts a string into a collation key that can be compared with other
collation keys produced by the same function using strcmp().

```foundation
fn Utf8CollateKey(str String, len isize) String
```

#### `Utf8CollateKeyForFilename`

Converts a string into a collation key that can be compared with other
collation keys produced by the same function using strcmp().

```foundation
fn Utf8CollateKeyForFilename(str String, len isize) String
```

#### `Utf8FindNextChar`

Finds the start of the next UTF-8 character in the string after @p.

```foundation
fn Utf8FindNextChar(p String, end String) String
```

#### `Utf8FindPrevChar`

Given a position @p with a UTF-8 encoded string @str, find the start of the
previous UTF-8 character starting before @p.

```foundation
fn Utf8FindPrevChar(str String, p String) String
```

#### `Utf8GetChar`

Converts a sequence of bytes encoded as UTF-8 to a Unicode character.

```foundation
fn Utf8GetChar(p String) u32
```

#### `Utf8GetCharValidated`

Convert a sequence of bytes encoded as UTF-8 to a Unicode character.

```foundation
fn Utf8GetCharValidated(p String, maxLen isize) u32
```

#### `Utf8MakeValid`

If the provided string is valid UTF-8, return a copy of it.

```foundation
fn Utf8MakeValid(str String, len isize) String
```

#### `Utf8Normalize`

Converts a string into canonical form, standardizing such issues as whether a
character with an accent is represented as a base character and combining
accent or as a single precomposed character.

```foundation
fn Utf8Normalize(str String, len isize, mode NormalizeMode) String
```

#### `Utf8OffsetToPointer`

Converts from an integer character offset to a pointer to a position within
the string.

```foundation
fn Utf8OffsetToPointer(str String, offset i64) String
```

#### `Utf8PointerToOffset`

Converts from a pointer to position within a string to an integer character
offset.

```foundation
fn Utf8PointerToOffset(str String, pos String) i64
```

#### `Utf8PrevChar`

Finds the previous UTF-8 character in the string before @p.

```foundation
fn Utf8PrevChar(p String) String
```

#### `Utf8Strchr`

Finds the leftmost occurrence of the given Unicode character in a UTF-8
encoded string, while limiting the search to @len bytes.

```foundation
fn Utf8Strchr(p String, len isize, c u32) String
```

#### `Utf8Strdown`

Converts all Unicode characters in the string that have a case to lowercase.

```foundation
fn Utf8Strdown(str String, len isize) String
```

#### `Utf8Strlen`

Computes the length of the string in characters, not including the
terminating nul character.

```foundation
fn Utf8Strlen(p String, max isize) i64
```

#### `Utf8Strncpy`

Like the standard C [`strncpy()`](man:strncpy) function, but copies a given
number of characters instead of a given number of bytes.

```foundation
fn Utf8Strncpy(dest String, src String, n usize) String
```

#### `Utf8Strrchr`

Find the rightmost occurrence of the given Unicode character in a UTF-8
encoded string, while limiting the search to @len bytes.

```foundation
fn Utf8Strrchr(p String, len isize, c u32) String
```

#### `Utf8Strreverse`

Reverses a UTF-8 string.

```foundation
fn Utf8Strreverse(str String, len isize) String
```

#### `Utf8Strup`

Converts all Unicode characters in the string that have a case to uppercase.

```foundation
fn Utf8Strup(str String, len isize) String
```

#### `Utf8Substring`

Copies a substring out of a UTF-8 encoded string.

```foundation
fn Utf8Substring(str String, startPos i64, endPos i64) String
```

#### `Utf8TruncateMiddle`

Cuts off the middle of the string, preserving half of @truncate_length
characters at the beginning and half at the end.

```foundation
fn Utf8TruncateMiddle(string String, truncateLength usize) String
```

#### `UuidStringIsValid`

Parses the string @str and verify if it is a UUID.

```foundation
fn UuidStringIsValid(str String) bool
```

#### `UuidStringRandom`

Generates a random UUID (RFC 4122 version 4) as a string.

```foundation
fn UuidStringRandom() String
```

#### `VariantClassFrom`

Returns the VariantClass for a native value.

```foundation
fn VariantClassFrom(value i32) VariantClass
```

#### `VariantClassValue`

Returns the native value of a VariantClass.

```foundation
fn VariantClassValue(value VariantClass) i32
```

#### `VariantGetGtype`

Calls g_variant_get_gtype.

```foundation
fn VariantGetGtype() usize
```

#### `VariantHandle`

Makes a floating GVariant handle, an index into the file descriptors
sent with a D-Bus call.

SAFETY: the caller sinks or passes on the floating reference.

```foundation
fn VariantHandle(index i32) *void
```

#### `VariantParseErrorFrom`

Returns the VariantParseError for a native value.

```foundation
fn VariantParseErrorFrom(value i32) VariantParseError
```

#### `VariantParseErrorValue`

Returns the native value of a VariantParseError.

```foundation
fn VariantParseErrorValue(value VariantParseError) i32
```

#### `VariantTypeText`

Returns a GVariant type as text, such as "as", or an empty text for a null
type.

SAFETY: kind is null or a GVariantType that stays valid during the call.

```foundation
fn VariantTypeText(kind *const void) String
```

#### `Warning`

Logs a warning.

```foundation
fn Warning(domain String, message String) void
```

#### `WatchChild`

Reaps a DO_NOT_REAP_CHILD process and reports its raw wait status.

```foundation
fn WatchChild(pid i32, $finished fn(i32, i32) void) void
```

#### `ZeroedMemory`

Returns zeroed native storage of a size, released with FreeMemory.

SAFETY: the caller owns the storage and releases it exactly once.

```foundation
fn ZeroedMemory(size usize) *u8
```

#### `ZonedTimeOf`

Returns the moment given in a named time zone, read in the local time
zone; an unknown zone name is taken as the local zone.

```foundation
fn ZonedTimeOf(zoneName String, year i32, month i32, day i32, hour i32, minute i32, second i32) Option<LocalTime>
```
