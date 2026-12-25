# Foundation API Reference

## Package `ical`

### Types

#### `Component`

A part of a file, such as a calendar, an event or the card of a person.

```foundation
struct Component
```

Fields:

- `Name String`

  Holds the name in capital letters, such as `VEVENT`.
- `Properties Vec<Property>`

  Holds the lines, in the order of the file.
- `Parts Vec<Component>`

  Holds the parts inside of this one, such as the events of a calendar.

##### Methods

###### `AddFields`

Adds a property with several fields, such as the names of a person.

```foundation
fn AddFields(&self, name String, fields [String]) void
```

###### `AddParameter`

Adds a setting to the last property.

```foundation
fn AddParameter(&self, name String, value String) void
```

###### `AddRaw`

Adds a property whose value has its form already, such as a rule or an
address. Line ends in it are left out.

```foundation
fn AddRaw(&self, name String, value String) void
```

###### `AddText`

Adds a property with a text, which gets the escapes that it needs.

```foundation
fn AddText(&self, name String, value String) void
```

###### `AddWhen`

Adds a property with a time.

```foundation
fn AddWhen(&self, name String, value When) void
```

###### `Copy`

Returns the same part again, with all that is inside.

```foundation
fn Copy(self) Component
```

###### `Each`

Hands every property of a name to a function.

```foundation
fn Each(self, name String, visit fn(Property) void) void
```

###### `EachPart`

Hands every part of a name to a function.

```foundation
fn EachPart(self, name String, visit fn(Component) void) void
```

###### `Property`

Returns the first property of a name, or nothing.

```foundation
fn Property(self, name String) Option<Property>
```

###### `Remove`

Removes all properties of a name.

```foundation
fn Remove(&self, name String) void
```

###### `Text`

Returns the text of the first property of a name, or an empty one.

```foundation
fn Text(self, name String) String
```

###### `When`

Reads the time of a property such as `DTSTART`.

```foundation
fn When(self, name String) Result<When, String>
```

###### `Write`

Writes the part as a file has it, in lines of at most 75 bytes.

```foundation
fn Write(self) String
```

#### `Occurrence`

One time at which an event takes place.

```foundation
struct Occurrence
```

Fields:

- `Event Component`

  Holds the event, with the changes made for this time alone.
- `Start When`

  Holds the start by the clock of the event.
- `End When`

  Holds the end. Of a whole day it is the day after the last one.
- `From Stamp`

  Holds the moment of the start.
- `To Stamp`

  Holds the moment of the end.

#### `Parameter`

A setting of a property, such as `TZID=Europe/Rome`.

```foundation
struct Parameter
```

Fields:

- `Name String`

  Holds the name in capital letters.
- `Value String`

  Holds the value without its quotes. Several values keep their commas.

#### `Property`

One line of a file.

```foundation
struct Property
```

Fields:

- `Name String`

  Holds the name in capital letters, such as `SUMMARY`.
- `Group String`

  Holds the name of the group that cards put before a property, or an
  empty text.
- `Parameters Vec<Parameter>`

  Holds the settings.
- `Raw String`

  Holds the value as it stands in the file, with its escapes.

##### Methods

###### `Copy`

Returns the same property again.

```foundation
fn Copy(self) Property
```

###### `Fields`

Returns the fields of a value that has semicolons between them, such as
the names of a person or an address.

```foundation
fn Fields(self) Vec<String>
```

###### `List`

Returns the values of a list, which has commas between them.

```foundation
fn List(self) Vec<String>
```

###### `Parameter`

Returns a setting, or nothing when it is not there.

```foundation
fn Parameter(self, name String) Option<String>
```

###### `Text`

Returns the value as text, without escapes.

```foundation
fn Text(self) String
```

###### `When`

Reads the value as a time.

```foundation
fn When(self) Result<When, String>
```

#### `Rule`

How an event repeats, as in `FREQ=WEEKLY;BYDAY=MO,WE`.

```foundation
struct Rule
```

Fields:

- `Frequency Frequency`

  Holds how often it repeats.
- `Interval i64`

  Holds how many periods lie from one to the next. It is at least 1.
- `Count i64`

  Holds how many times there are, or 0 without such an end.
- `Until Option<When>`

  Holds the last moment, or nothing.

##### Methods

###### `Copy`

Returns the same rule again.

```foundation
fn Copy(self) Rule
```

###### `Times`

Lists the times of the rule for something that starts at a time, from
there up to and with an end, but not more than some. All times are read
by the same clock.

```foundation
fn Times(self, start When, end When, most usize) Vec<When>
```

#### `When`

A time as calendars have it: a day, or a time of day by the clock of some
place.

```foundation
struct When
```

Fields:

- `Date Date`

  Holds the day.
- `Clock Clock`

  Holds the time of day. A whole day begins at midnight.
- `IsDay bool`

  Tells that this is a whole day.
- `Zone String`

  Holds the name of the time zone, such as `Europe/Rome` or `UTC`. It is
  empty when the time is by the clock of whoever reads it.

##### Methods

###### `Copy`

Returns the same time again.

```foundation
fn Copy(self) When
```

###### `Text`

Writes the time as the value of a property.

```foundation
fn Text(self) String
```

### Enums

#### `Frequency`

How often a rule repeats.

```foundation
enum Frequency
```

Variants:

- `Secondly`

  Every second.
- `Minutely`

  Every minute.
- `Hourly`

  Every hour.
- `Daily`

  Every day.
- `Weekly`

  Every week.
- `Monthly`

  Every month.
- `Yearly`

  Every year.

### Functions

#### `Between`

Lists all times at which the events of a calendar take place between two
moments, in order, with events that began before and have not ended. Rules,
added times and exceptions are followed. `home` is the zone of the reader,
for whole days and for times without a zone.

```foundation
fn Between(calendar Component, from Stamp, to Stamp, home String) Result<Vec<Occurrence>, String>
```

#### `Day`

Makes a whole day.

```foundation
fn Day(date Date) When
```

#### `Local`

Makes a time by the clocks of a zone such as `Europe/Rome`. An empty name
means the clock of whoever reads it.

```foundation
fn Local(date Date, clock Clock, zone String) When
```

#### `New`

Starts a part, such as a `VCALENDAR` or a `VEVENT`.

```foundation
fn New(name String) Component
```

#### `Parse`

Reads a file with calendars or with cards. The error tells the line, counted
after folded lines were joined.

```foundation
fn Parse(source String) Result<Vec<Component>, String>
```

#### `ParseDuration`

Reads a length such as `PT1H30M`, `-P1D` or `P2W`, in seconds.

```foundation
fn ParseDuration(value String) Option<i64>
```

#### `ParseRule`

Reads a rule such as `FREQ=MONTHLY;BYDAY=-1FR;COUNT=10`.

```foundation
fn ParseRule(source String) Result<Rule, String>
```

#### `UTC`

Makes a time in UTC.

```foundation
fn UTC(stamp Stamp) When
```
