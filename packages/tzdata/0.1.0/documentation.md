# Foundation API Reference

## Package `tzdata`

### Types

#### `Moment`

What a local time means in a zone.

```foundation
struct Moment
```

Fields:

- `Showing Showing`

  Holds how often the clock shows the time.
- `Before Stamp`

  Holds the moment read with the offset from before the change.
- `After Stamp`

  Holds the moment read with the offset from after the change. Without a
  change it is the same.

#### `Period`

The way a zone reads its clocks for a time.

```foundation
struct Period
```

Fields:

- `Offset i64`

  Holds the seconds local time is ahead of UTC.
- `Name String`

  Holds the abbreviation in use, such as `CET`.
- `Daylight bool`

  Tells whether this is daylight saving time.

#### `Zone`

A time zone, with every change of its clocks.

```foundation
struct Zone
```

##### Methods

###### `At`

Returns the period in force at a moment, given in seconds since 1970.

```foundation
fn At(self, unix i64) Period
```

###### `Local`

Returns a moment as the clocks of the zone show it.

```foundation
fn Local(self, stamp Stamp) Stamp
```

###### `Name`

Returns the name of the zone.

```foundation
fn Name(self) String
```

###### `Resolve`

Finds the moment at which the clocks of the zone show a date and time.

```foundation
fn Resolve(self, date Date, clock Clock) Moment
```

### Enums

#### `Showing`

Tells how often a wall clock shows a time.

```foundation
enum Showing
```

Variants:

- `Once`

  The clock shows it once, as nearly always.
- `Twice`

  The clock was set back and shows it a second time.
- `Never`

  The clock was set forward past it.

### Functions

#### `FromTZif`

Reads a zone from the contents of a TZif file, as they lie under
`/usr/share/zoneinfo`.

```foundation
fn FromTZif(name String, data Bytes) Result<Zone, String>
```

#### `Load`

Finds a zone by its name in the IANA database, such as `Europe/Rome`.

```foundation
fn Load(name String) Result<Zone, String>
```

#### `Names`

Lists the names of every zone, in order.

```foundation
fn Names() Vec<String>
```

#### `Version`

Returns the release of the database these zones come from.

```foundation
fn Version() String
```
