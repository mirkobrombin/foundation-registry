# Foundation API Reference

## Package `datetime`

### Types

#### `Clock`

The time of a day.

```foundation
struct Clock
```

Fields:

- `Hour i64`

  Holds the hour, from 0 to 23.
- `Minute i64`

  Holds the minute, from 0 to 59.
- `Second i64`

  Holds the second, from 0 to 59.
- `Nanosecond i64`

  Holds the part of the second in nanoseconds.

#### `Date`

A day of the Gregorian calendar, which also stands for the days before it
was adopted.

```foundation
struct Date
```

Fields:

- `Year i64`

  Holds the year. The year before 1 is 0.
- `Month i64`

  Holds the month, from 1 to 12.
- `Day i64`

  Holds the day of the month, from 1.

##### Methods

###### `AddDays`

Returns the date some days later, or earlier when they are negative.

```foundation
fn AddDays(self, days i64) Date
```

###### `AddMonths`

Returns the same day some months later, or the last one of a month
that is too short for it.

```foundation
fn AddMonths(self, months i64) Date
```

###### `Compare`

Orders two dates: -1, 0 or 1.

```foundation
fn Compare(self, other Date) i32
```

###### `Days`

Counts the days since the first of January 1970, negative before it.

```foundation
fn Days(self) i64
```

###### `Text`

Returns the date as ISO 8601 writes it, `2026-12-25`.

```foundation
fn Text(self) String
```

###### `Week`

Returns the week of the ISO 8601 calendar and the year it belongs to.

```foundation
fn Week(self) Week
```

###### `Weekday`

Returns the day of the week, from 1 for Monday to 7 for Sunday.

```foundation
fn Weekday(self) i64
```

###### `YearDay`

Returns the day of the year, from 1.

```foundation
fn YearDay(self) i64
```

#### `Stamp`

A moment, and the distance from UTC at which it is read.

```foundation
struct Stamp
```

Fields:

- `Unix i64`

  Holds the seconds since 1970 in UTC, negative before it.
- `Nanosecond i64`

  Holds the nanoseconds after them, from 0 to 999999999.
- `Offset i64`

  Holds the seconds the local time is ahead of UTC.

##### Methods

###### `AddMonths`

Returns the same local time some months later, on the last day of a
month that is too short.

```foundation
fn AddMonths(self, months i64) Stamp
```

###### `AddSeconds`

Returns the moment some seconds later, or earlier when they are
negative.

```foundation
fn AddSeconds(self, seconds i64) Stamp
```

###### `At`

Returns the same moment read at another distance from UTC.

```foundation
fn At(self, offset i64) Stamp
```

###### `Clock`

Returns the local time of day.

```foundation
fn Clock(self) Clock
```

###### `Compare`

Orders two moments: -1, 0 or 1. The offsets do not count.

```foundation
fn Compare(self, other Stamp) i32
```

###### `Date`

Returns the local date.

```foundation
fn Date(self) Date
```

###### `Text`

Returns the moment as RFC 3339 writes it, such as
`2026-12-25T09:30:00.5+01:00`. The fraction has as many digits as it
needs, and UTC is `Z`.

```foundation
fn Text(self) String
```

#### `Week`

A week of the ISO 8601 calendar, which starts on Monday.

```foundation
struct Week
```

Fields:

- `Year i64`

  Holds the year most of the week lies in.
- `Number i64`

  Holds the number of the week, from 1 to 53.

### Functions

#### `Combine`

Makes a stamp of a date and a time of day at a distance from UTC.

```foundation
fn Combine(date Date, clock Clock, offset i64) Stamp
```

#### `DaysIn`

Returns the days of a month, or zero when there is no such month.

```foundation
fn DaysIn(year i64, month i64) i64
```

#### `Format`

Writes a stamp as a pattern says, with the directives of C's strftime and
English names:

`%Y` year, `%y` its last two digits, `%m` month, `%d` day, `%F` date,
`%B` and `%b` name of the month, `%A` and `%a` name of the day, `%j` day of
the year, `%u` weekday, `%V` and `%G` ISO week and its year, `%H` hour, `%I`
hour of twelve, `%p` half of the day, `%M` minute, `%S` second, `%T` time,
`%f` microseconds, `%z` offset, `%s` seconds since 1970, `%%` a percent sign.
Any other directive writes nothing.

```foundation
fn Format(stamp Stamp, pattern String) String
```

#### `FromDays`

Returns the date some days after the first of January 1970.

```foundation
fn FromDays(days i64) Date
```

#### `FromUnix`

Makes a stamp of the seconds since 1970, in UTC.

```foundation
fn FromUnix(seconds i64) Stamp
```

#### `HTTP`

Returns a stamp as HTTP headers write it, in GMT:
`Fri, 25 Dec 2026 08:30:00 GMT`.

```foundation
fn HTTP(stamp Stamp) String
```

#### `IsLeap`

Reports whether a year of the Gregorian calendar has 366 days.

```foundation
fn IsLeap(year i64) bool
```

#### `Mail`

Returns a stamp as mail headers write it:
`Fri, 25 Dec 2026 09:30:00 +0100`.

```foundation
fn Mail(stamp Stamp) String
```

#### `NewClock`

Makes a time of day, or nothing when a part is out of range.

```foundation
fn NewClock(hour i64, minute i64, second i64, nanosecond i64) Option<Clock>
```

#### `NewDate`

Makes a date, or nothing when there is no such day.

```foundation
fn NewDate(year i64, month i64, day i64) Option<Date>
```

#### `Now`

Returns the present second, in UTC.

```foundation
fn Now() Stamp
```

#### `Parse`

Reads a stamp written as a pattern says. It takes `%Y`, `%m`, `%d`, `%B`,
`%b`, `%A`, `%a`, `%H`, `%I`, `%p`, `%M`, `%S`, `%f`, `%z`, `%F`, `%T` and
`%%`. Parts the pattern leaves out are those of 1970-01-01T00:00:00Z.

```foundation
fn Parse(value String, pattern String) Result<Stamp, String>
```

#### `ParseHTTP`

Reads a stamp as HTTP headers write it.

```foundation
fn ParseHTTP(value String) Result<Stamp, String>
```

#### `ParseMail`

Reads a stamp as mail headers write it. The day of the week and the
seconds may be missing, the day of the month may have one digit, and
`GMT` or `UT` may stand for the offset.

```foundation
fn ParseMail(value String) Result<Stamp, String>
```

#### `ParseRFC3339`

Reads a stamp as RFC 3339 writes it. The `T` and the `Z` may be lower case,
and a blank may stand for the `T`. A leap second reads as the second after.

```foundation
fn ParseRFC3339(value String) Result<Stamp, String>
```
