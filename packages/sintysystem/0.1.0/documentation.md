# Foundation API Reference

## Package `sintysystem`

### Types

#### `ChipTime`

What the clock chip of the machine shows: a date and a time of day
with no time zone.

```foundation
struct ChipTime
```

Fields:

- `Year i64`

  Holds the year in full, as in 2026.
- `Month i64`

  Counts from 1 for January.
- `Day i64`

  Counts the day of the month from 1.
- `Hour i64`

  Counts the hour from 0 to 23.
- `Minute i64`

  Counts the minute from 0 to 59.
- `Second i64`

  Counts the second from 0 to 59.

### Enums

#### `Error`

Why the system library could not do what it was asked.

```foundation
enum Error
```

Variants:

- `NotFound`

  The thing asked about is not there: no clock chip, no service
  manager.
- `Permission`

  This user may not do it.
- `Invalid`

  The arguments make no sense.
- `Other(i32)`

  The kernel gave another error, kept as its number.

### Functions

#### `ClockSynchronized`

Reports whether the kernel holds the clock of the system to be
synchronized with a time source.

```foundation
fn ClockSynchronized() Result<bool, Error>
```

#### `ControlService`

Asks the service manager to do something with a unit: `start`, `stop`,
`restart`.

```foundation
fn ControlService(verb String, unit String) Result<void, Error>
```

#### `Describe`

Says an error in a few words for a log line.

```foundation
fn Describe(error Error) String
```

#### `ReadChip`

Reads the clock chip of the machine.

```foundation
fn ReadChip() Result<ChipTime, Error>
```

#### `ServiceState`

Asks the service manager for the state of a unit, such as `active` or
`inactive`.

```foundation
fn ServiceState(unit String) Result<String, Error>
```

#### `WriteChip`

Sets the clock chip of the machine.

```foundation
fn WriteChip(moment ChipTime) Result<void, Error>
```
