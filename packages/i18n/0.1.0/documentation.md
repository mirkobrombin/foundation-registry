# Foundation API Reference

## Package `i18n`

### Types

#### `Catalog`

The messages of a program in one language, by names.

```foundation
struct Catalog
```

Fields:

- `Locale Locale`

  Writes the values.

##### Methods

###### `Add`

Adds a message. One that has the name already is replaced.

```foundation
fn Add(&self, name String, source String) Result<void, String>
```

###### `Has`

Tells whether there is a message of this name.

```foundation
fn Has(self, name String) bool
```

###### `Say`

Writes a message with some values.

```foundation
fn Say(self, name String, values Values) Result<String, String>
```

#### `Locale`

The customs of a language, or of a language in a country. Making one reads
its data, so keep it when you need it often.

```foundation
struct Locale
```

Fields:

- `Tag String`

  Holds the name of the data that was found, such as `it` or `it-CH`.

##### Methods

###### `And`

Joins words as in `one, two, and three`.

```foundation
fn And(self, words [String]) String
```

###### `Currency`

Returns the sign of a currency, such as `€` for `EUR`. A currency
without one gives its letters back.

```foundation
fn Currency(self, code String) String
```

###### `Date`

Writes the date of a moment. The calendar is the Gregorian one in all
languages.

```foundation
fn Date(self, date Date, size Size) String
```

###### `DateTime`

Writes the date and the time of a moment, read at its own distance from
UTC.

```foundation
fn DateTime(self, stamp Stamp, date Size, time Size) String
```

###### `Fixed`

Writes a number with exactly some digits after the point.

```foundation
fn Fixed(self, value Decimal, places usize) String
```

###### `Integer`

Writes a whole number.

```foundation
fn Integer(self, value i64) String
```

###### `Money`

Writes an amount of money in a currency such as `EUR`, with as many
digits after the point as the currency has.

```foundation
fn Money(self, value Decimal, currency String) String
```

###### `Month`

Returns the name of a month from 1 to 12, as it stands alone.

```foundation
fn Month(self, month i64, isShort bool) String
```

###### `Near`

Does the same, but says `yesterday` or `next year` where the language has
such words.

```foundation
fn Near(self, count i64, unit Unit) String
```

###### `Number`

Writes a number with at most some digits after the point, and without
zeros at its end. Halves are rounded away from zero, as here in all
methods.

```foundation
fn Number(self, value Decimal, most usize) String
```

###### `Or`

Joins words as in `one, two, or three`.

```foundation
fn Or(self, words [String]) String
```

###### `Ordinal`

Tells which form a place in a row needs, as in 1st, 2nd and 3rd.

```foundation
fn Ordinal(self, place i64) String
```

###### `Percent`

Writes a share as percents with at most some digits after the point, so
that 0.25 is `25%`.

```foundation
fn Percent(self, value Decimal, most usize) String
```

###### `Plural`

Tells which form of a word a count needs: `zero`, `one`, `two`, `few`,
`many` or `other`. The places count, so `1` and `1.0` may differ.

```foundation
fn Plural(self, count Decimal) String
```

###### `Relative`

Tells how far away something is, such as `in 3 days` or, below zero,
`3 days ago`.

```foundation
fn Relative(self, count i64, unit Unit) String
```

###### `Time`

Writes a time of day, `Short` without its seconds and all other sizes
with them.

```foundation
fn Time(self, stamp Stamp, size Size) String
```

###### `Weekday`

Returns the name of a day of the week from 1 for Monday to 7 for Sunday,
as it stands alone.

```foundation
fn Weekday(self, day i64, isShort bool) String
```

#### `Message`

A text of a program that was read, with places for values.

```foundation
struct Message
```

##### Methods

###### `Write`

Writes the message with some values, the way a locale has them. A value
that is missing or of another kind is a mistake.

```foundation
fn Write(self, locale Locale, values Values) Result<String, String>
```

#### `Values`

The values that a message puts into its places.

```foundation
struct Values
```

##### Methods

###### `Integer`

Sets a whole number.

```foundation
fn Integer(&self, name String, value i64) void
```

###### `Number`

Sets a number.

```foundation
fn Number(&self, name String, value Decimal) void
```

###### `Stamp`

Sets a moment.

```foundation
fn Stamp(&self, name String, value Stamp) void
```

###### `Text`

Sets a text.

```foundation
fn Text(&self, name String, value String) void
```

### Enums

#### `Size`

How long a date or a time is written.

```foundation
enum Size
```

Variants:

- `Full`

  As in `Friday, December 25, 2026`.
- `Long`

  As in `December 25, 2026`.
- `Medium`

  As in `Dec 25, 2026`.
- `Short`

  As in `12/25/26`.

#### `Unit`

Something that time is counted in.

```foundation
enum Unit
```

Variants:

- `Second`

  The shortest unit.
- `Minute`

  Sixty seconds.
- `Hour`

  Sixty minutes.
- `Day`

  A day.
- `Week`

  Seven days.
- `Month`

  A month of the calendar.
- `Quarter`

  Three months.
- `Year`

  The longest unit.

### Functions

#### `Choose`

Chooses among the locales that a program has the one that fits best to the
header `Accept-Language` of a request, or to the name of a locale. When none
fits it gives the first one offered.

```foundation
fn Choose(accepted String, offered [String]) String
```

#### `Find`

Finds the customs of a locale. Names such as `it`, `de-AT`, `zh_Hant_HK` and
`en_US.UTF-8` are understood. A country that is not known gives the language
alone. Returns nothing when the language is not known.

```foundation
fn Find(tag String) Option<Locale>
```

#### `NewCatalog`

Starts without messages.

```foundation
fn NewCatalog($locale Locale) Catalog
```

#### `NewValues`

Starts without values.

```foundation
fn NewValues() Values
```

#### `ParseMessage`

Reads a message in the format of ICU, such as
`{count, plural, one {# file} other {# files}} by {name}`.

```foundation
fn ParseMessage(source String) Result<Message, String>
```
