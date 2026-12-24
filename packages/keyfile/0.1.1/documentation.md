# Foundation API Reference

## Package `keyfile`

### Types

#### `Flags`

Chooses what a key file keeps when it is read.

```foundation
struct Flags
```

Fields:

- `KeepComments bool`

  Keeps comments and blank lines, so that writing the file back
  leaves them in place.
- `KeepTranslations bool`

  Keeps the translations of every locale, not only those of the
  languages the user reads.

#### `KeyFile`

A key file: groups of keys with values, the format of desktop entries
and of GSettings' keyfile backend, read and written as GLib's
`GKeyFile` does.

The file is held as its entries in order: group headers, key and value
pairs, and the comment or blank lines that sit between them. A key that
appears twice in a group keeps both lines; the later one is the one read
and changed.

```foundation
struct KeyFile
```

##### Methods

###### `Boolean`

Returns the value of a key as a boolean: `true` or `1`, `false` or
`0`, trailing white space allowed.

```foundation
fn Boolean(self, group String, key String) Result<bool, Problem>
```

###### `Double`

Returns the value of a key as a floating point number.

```foundation
fn Double(self, group String, key String) Result<f64, Problem>
```

###### `GroupComment`

Returns the comment above a group: the comment and blank lines that
end what comes before it.

```foundation
fn GroupComment(self, group String) Result<Option<String>, Problem>
```

###### `Groups`

Lists the names of the groups in the order of the file.

```foundation
fn Groups(self) List
```

###### `HasGroup`

Reports whether the file has a group.

```foundation
fn HasGroup(self, group String) bool
```

###### `HasKey`

Reports whether a group has a key.

```foundation
fn HasKey(self, group String, key String) bool
```

###### `Int64`

Returns the value of a key as a 64-bit integer. A value too large
for one gives the largest it holds, as with GLib.

```foundation
fn Int64(self, group String, key String) Result<i64, Problem>
```

###### `Integer`

Returns the value of a key as a 32-bit integer.

```foundation
fn Integer(self, group String, key String) Result<i32, Problem>
```

###### `KeyComment`

Returns the comment above a key.

```foundation
fn KeyComment(self, group String, key String) Result<Option<String>, Problem>
```

###### `Keys`

Lists the keys of a group in the order of the file, translations
and repeated keys included.

```foundation
fn Keys(self, group String) Result<List, Problem>
```

###### `Locale`

Returns the locale `LocaleString` takes its value from: a language
of the user, `C` for the key itself, or nothing.

```foundation
fn Locale(self, group String, key String) Option<String>
```

###### `LocaleFor`

Returns the locale `LocaleStringFor` takes its value from, or
nothing when the key is not translated for it.

```foundation
fn LocaleFor(self, group String, key String, locale String) Option<String>
```

###### `LocaleString`

Returns the translation of a key for the languages the user reads,
or the key itself when none is translated.

```foundation
fn LocaleString(self, group String, key String) Result<String, Problem>
```

###### `LocaleStringFor`

Returns the translation of a key for a locale and its variants, or
the key itself when none is translated.

```foundation
fn LocaleStringFor(self, group String, key String, locale String) Result<String, Problem>
```

###### `LocaleStringList`

Returns the translated list of a key for the languages the user
reads, or the list of the key itself.

```foundation
fn LocaleStringList(self, group String, key String) Result<List, Problem>
```

###### `LocaleStringListFor`

Returns the translated list of a key for a locale and its variants,
or the list of the key itself.

```foundation
fn LocaleStringListFor(self, group String, key String, locale String) Result<List, Problem>
```

###### `RemoveGroup`

Removes a group with all of its lines.

```foundation
fn RemoveGroup(&self, group String) Result<void, Problem>
```

###### `RemoveGroupComment`

Removes the comment above a group.

```foundation
fn RemoveGroupComment(&self, group String) Result<void, Problem>
```

###### `RemoveKey`

Removes a key. A line an earlier repeat of the key left stays in the
file but is no longer read, as with GLib.

```foundation
fn RemoveKey(&self, group String, key String) Result<void, Problem>
```

###### `RemoveKeyComment`

Removes the comment above a key.

```foundation
fn RemoveKeyComment(&self, group String, key String) Result<void, Problem>
```

###### `RemoveTopComment`

Removes the comment at the top of the file.

```foundation
fn RemoveTopComment(&self) void
```

###### `Set`

Sets the value of a key as it is to be written, creating the group
and the key when they are missing. A new key goes after the last
key of its group, before the comments that end it.

```foundation
fn Set(&self, group String, key String, value String) Result<void, Problem>
```

###### `SetBoolean`

Sets a key to `true` or `false`.

```foundation
fn SetBoolean(&self, group String, key String, value bool) Result<void, Problem>
```

###### `SetGroupComment`

Replaces the comment above a group.

```foundation
fn SetGroupComment(&self, group String, comment String) Result<void, Problem>
```

###### `SetInt64`

Sets a key to an integer.

```foundation
fn SetInt64(&self, group String, key String, value i64) Result<void, Problem>
```

###### `SetKeyComment`

Replaces the comment above a key.

```foundation
fn SetKeyComment(&self, group String, key String, comment String) Result<void, Problem>
```

###### `SetLocaleString`

Sets the translation of a key for a locale.

```foundation
fn SetLocaleString(&self, group String, key String, locale String, value String) Result<void, Problem>
```

###### `SetString`

Sets a key to a string, escaping what the format needs escaped.

```foundation
fn SetString(&self, group String, key String, value String) Result<void, Problem>
```

###### `SetStringList`

Sets a key to a list of strings, each followed by a semicolon.

```foundation
fn SetStringList(&self, group String, key String, items List) Result<void, Problem>
```

###### `SetTopComment`

Replaces the comment at the top of the file. Each line is written
after a `#`.

```foundation
fn SetTopComment(&self, comment String) void
```

###### `SetUint64`

Sets a key to an unsigned integer.

```foundation
fn SetUint64(&self, group String, key String, value u64) Result<void, Problem>
```

###### `Start`

Returns the first group of the file, or nothing when it has none.

```foundation
fn Start(self) Option<String>
```

###### `String`

Returns the value of a key as a string, its escapes undone.

```foundation
fn String(self, group String, key String) Result<String, Problem>
```

###### `StringList`

Returns the value of a key as a list of strings, split at the
semicolons that are not escaped.

```foundation
fn StringList(self, group String, key String) Result<List, Problem>
```

###### `Text`

Writes the file out.

```foundation
fn Text(self) String
```

###### `TopComment`

Returns the comment at the top of the file, before any group.

```foundation
fn TopComment(self) Option<String>
```

###### `Uint64`

Returns the value of a key as an unsigned 64-bit integer. A negative
value wraps around, as with GLib.

```foundation
fn Uint64(self, group String, key String) Result<u64, Problem>
```

###### `Value`

Returns the value of a key as it is written, escapes and all.

```foundation
fn Value(self, group String, key String) Result<String, Problem>
```

#### `Problem`

A failure and the message GLib gives for it.

```foundation
struct Problem
```

Fields:

- `Kind Failure`

  Holds the kind of failure.
- `Message String`

  Holds the message, worded as GLib words it.

### Enums

#### `Failure`

Says what kind of failure a key file operation met, as the codes of
GLib's `GKeyFileError` do.

```foundation
enum Failure
```

Variants:

- `UnknownEncoding`

  A value is not UTF-8.
- `Parse`

  A line is malformed, or a group or key name is invalid.
- `NotFound`

  The file could not be read.
- `KeyNotFound`

  A group lacks the key asked for.
- `GroupNotFound`

  The file lacks the group asked for.
- `InvalidValue`

  A value cannot be read as the type asked for, or a name given to
  set is invalid.

### Functions

#### `FromBytes`

Reads a key file from bytes. Bytes that are not UTF-8 are kept as the
replacement character U+FFFD, and a value that held some cannot be read
as a string, as with GLib.

```foundation
fn FromBytes(data Bytes, flags Flags) Result<KeyFile, Problem>
```

#### `LanguageNames`

Lists the languages the user reads messages in, most wanted first, as
GLib's `g_get_language_names` does: the first of `LANGUAGE`, `LC_ALL`,
`LC_MESSAGES` and `LANG` that is set, its aliases resolved through
`locale.alias`, each with its variants, and `C` last.

```foundation
fn LanguageNames() List
```

#### `LocaleVariants`

Lists the locale names to try for a locale, most specific first, as
GLib's `g_get_locale_variants` does: `de_DE.UTF-8@euro` gives
`de_DE.UTF-8@euro`, `de_DE@euro`, `de.UTF-8@euro`, `de@euro`,
`de_DE.UTF-8`, `de_DE`, `de.UTF-8` and `de`.

```foundation
fn LocaleVariants(locale String) List
```

#### `New`

Creates a key file with nothing in it.

```foundation
fn New() KeyFile
```

#### `NoFlags`

Keeps neither comments nor the translations the user does not read,
as `G_KEY_FILE_NONE`.

```foundation
fn NoFlags() Flags
```

#### `Open`

Reads a key file from disk, following symbolic links.

```foundation
fn Open(path String, flags Flags) Result<KeyFile, Problem>
```

#### `Parse`

Reads a key file from text.

```foundation
fn Parse(source String, flags Flags) Result<KeyFile, Problem>
```
