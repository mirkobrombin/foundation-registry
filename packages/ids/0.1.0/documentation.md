# Foundation API Reference

## Package `ids`

### Types

#### `KSUID`

An identifier of 27 letters and digits whose order is that of the seconds.

```foundation
struct KSUID
```

Fields:

- `Data Octets`

  Holds the 20 bytes. The first four count the seconds since May 2014.

##### Methods

###### `String`

Writes the identifier.

```foundation
fn String(self) String
```

###### `Time`

Returns when it was made, in seconds since 1970.

```foundation
fn Time(self) u64
```

#### `Snowflake`

What a number made by `Snowflakes` holds.

```foundation
struct Snowflake
```

Fields:

- `Time u64`

  Holds when it was made, in thousandths of a second since 1970.
- `Node u64`

  Holds the number of the maker, below 1024.
- `Place u64`

  Holds its place among those of the same time, below 4096.

#### `Snowflakes`

Makes numbers of 63 bits whose order is that of the time. Makers with
different numbers never make the same one, without asking each other.

```foundation
struct Snowflakes
```

##### Methods

###### `Next`

Makes the next number. It counts on when the clock stands still or goes
back, and when more than 4096 are made at the same time.

```foundation
fn Next(&self) u64
```

###### `Read`

Takes a number apart.

```foundation
fn Read(self, value u64) Snowflake
```

#### `TypeID`

An identifier that says what it is for, such as
`user_01h455vb4pex5vsknk084sn02q`.

```foundation
struct TypeID
```

Fields:

- `Prefix String`

  Holds what it is for, in small letters with lines between words, or
  nothing.
- `ID UUID`

  Holds the identifier itself.

##### Methods

###### `String`

Writes the identifier.

```foundation
fn String(self) String
```

#### `ULID`

An identifier of 26 letters and digits whose order is that of the time.

```foundation
struct ULID
```

Fields:

- `High u64`

  Holds the first eight bytes. The first six of them are the time.
- `Low u64`

  Holds the last eight bytes.

##### Methods

###### `Compare`

Returns a negative number when this one comes first, zero when both are
the same, and a positive number otherwise.

```foundation
fn Compare(self, other ULID) i32
```

###### `String`

Writes the identifier in capitals.

```foundation
fn String(self) String
```

###### `Time`

Returns when it was made, in thousandths of a second since 1970.

```foundation
fn Time(self) u64
```

###### `UUID`

Returns the same bytes as a UUID, for a column of a database.

```foundation
fn UUID(self) UUID
```

#### `ULIDs`

Makes identifiers of which each comes after the one before.

```foundation
struct ULIDs
```

##### Methods

###### `Next`

Makes the next identifier. It counts on when the clock stands still or
goes back.

```foundation
fn Next(&self) ULID
```

### Functions

#### `FromUUID`

Returns the bytes of a UUID as an identifier of this kind.

```foundation
fn FromUUID(from UUID) ULID
```

#### `Nano`

Returns a random text of small and large letters, digits, lines and
underlines, which fits into addresses. Text of 21 signs is as hard to guess
as a random UUID.

```foundation
fn Nano(size usize) String
```

#### `NanoOf`

Returns a random text of the characters given, each as likely as the
others. There must be at least one.

```foundation
fn NanoOf(size usize, characters String) String
```

#### `NewKSUID`

Makes an identifier.

```foundation
fn NewKSUID() KSUID
```

#### `NewSnowflakes`

Starts a maker. Each one that runs at the same time needs a number of its
own below 1024. The epoch is when time starts, in thousandths of a second
since 1970: numbers last for 69 years from then. It must stay the same for
ever, and that of Twitter is 1288834974657.

```foundation
fn NewSnowflakes(node u64, epoch u64) Option<Snowflakes>
```

#### `NewTypeID`

Makes an identifier whose order is that of the time. It gives nothing when
the prefix has other than small letters, a line at an end, or more than 63
signs.

```foundation
fn NewTypeID(prefix String) Option<TypeID>
```

#### `NewULID`

Makes an identifier. Two of the same thousandth of a second have no order;
`ULIDs` gives them one.

```foundation
fn NewULID() ULID
```

#### `NewULIDs`

Starts a row of identifiers.

```foundation
fn NewULIDs() ULIDs
```

#### `ParseKSUID`

Reads an identifier.

```foundation
fn ParseKSUID(value String) Option<KSUID>
```

#### `ParseTypeID`

Reads an identifier. Compare its prefix with the one that belongs there.

```foundation
fn ParseTypeID(value String) Option<TypeID>
```

#### `ParseULID`

Reads an identifier in capitals or small letters. The letters I and L count
as 1 and O as 0, as people mix them up.

```foundation
fn ParseULID(value String) Option<ULID>
```

#### `Typed`

Puts a prefix to an identifier that is there already, under the same rules.

```foundation
fn Typed(prefix String, id UUID) Option<TypeID>
```
