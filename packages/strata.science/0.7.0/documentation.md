# Foundation API Reference

## Package `strata.science`

### Types

#### `Ampere`

```foundation
struct Ampere
```

#### `Axis`

One direction of a chart.

```foundation
struct Axis
```

#### `Bytes`

Bytes in one block of memory that grows as needed. It works like an array: index it, take its length, lend it to a `[u8]` parameter.

```foundation
struct Bytes
```

Fields:

- `Items *u8`
- `Count usize`

##### Methods

###### `Push`

Adds a byte at the end.

```foundation
fn Push(&self, value u8) void
```

#### `Candela`

```foundation
struct Candela
```

#### `Chart`

A chart that becomes an SVG file: two axes with units, lines, dots, bands and a legend with their names. The colours are
those of M. Okabe and K. Ito, which people who confuse some colours can tell apart, without their green ones.

```foundation
struct Chart
```

##### Methods

###### `Annotation`

Adds a vertical line with a name at its top.

```foundation
fn Annotation(&self, name String, across f64) void
```

###### `Band`

Adds the space between two lines, for example the lowest and the highest of many runs.

```foundation
fn Band(&self, name String, across [f64], low [f64], high [f64]) void
```

###### `HorizontalAxis`

Names the horizontal axis and says what it covers. The unit cannot be empty: a number without one has the unit 1.

```foundation
fn HorizontalAxis(&self, name String, unit String, low f64, high f64) void
```

###### `Line`

Adds a line through points. A NaN interrupts it.

```foundation
fn Line(&self, name String, across [f64], upright [f64]) void
```

###### `LogarithmicHorizontal`

Gives the horizontal axis equal distances for equal factors. Call it before adding something to the chart.

```foundation
fn LogarithmicHorizontal(&self) void
```

###### `LogarithmicVertical`

The same for the vertical axis.

```foundation
fn LogarithmicVertical(&self) void
```

###### `Points`

Adds dots, for example those of a measure.

```foundation
fn Points(&self, name String, across [f64], upright [f64]) void
```

###### `Svg`

The chart as an SVG file.

```foundation
fn Svg(self) String
```

###### `VerticalAxis`

The same for the vertical axis.

```foundation
fn VerticalAxis(&self, name String, unit String, low f64, high f64) void
```

#### `Digits`

```foundation
struct Digits
```

#### `Draws`

Random numbers that are the same on every machine: the generator MRG32k3a of P. L'Ecuyer (1999), which only uses whole numbers below 2^53.

```foundation
struct Draws
```

##### Methods

###### `Normal`

A number from the normal distribution with the mean 0 and the deviation 1, by the method of G. Box and M. Muller (1958).

```foundation
fn Normal(&self) f64
```

###### `Uniform`

A number between 0 and 1, never 0 or 1 itself.

```foundation
fn Uniform(&self) f64
```

#### `ExactSum`

A sum without rounding. It keeps every bit of what it adds, and rounds once when `Value` reads it. So the result has the
same digits in any order, and with the work split in any way.

```foundation
struct ExactSum
```

##### Methods

###### `Add`

Adds a number.

```foundation
fn Add(&self, value f64) void
```

###### `AddAll`

Adds every number of a list.

```foundation
fn AddAll(&self, values [f64]) void
```

###### `Join`

Adds another sum, for example the one of another thread.

```foundation
fn Join(&self, other ExactSum) void
```

###### `Value`

The f64 closest to the exact sum. A tie goes to the even one. It is a NaN after an infinity or a NaN came in.

```foundation
fn Value(self) f64
```

#### `Fingerprint`

The SHA-256 of what was added. Two results with the same fingerprint have the same bits.

```foundation
struct Fingerprint
```

##### Methods

###### `AddByte`

Adds one byte.

```foundation
fn AddByte(&self, value u8) void
```

###### `AddBytes`

Adds every byte of a list.

```foundation
fn AddBytes(&self, values [u8]) void
```

###### `AddNumber`

Adds the bits of a number, the lowest byte first. Every NaN counts as the same one.

```foundation
fn AddNumber(&self, value f64) void
```

###### `AddNumbers`

Adds every number of a list.

```foundation
fn AddNumbers(&self, values [f64]) void
```

###### `AddText`

Adds the bytes of a text.

```foundation
fn AddText(&self, words String) void
```

###### `Text`

The fingerprint as 64 hexadecimal digits.

```foundation
fn Text(self) String
```

#### `Kelvin`

```foundation
struct Kelvin
```

#### `Kilogram`

```foundation
struct Kilogram
```

#### `Large`

Whole numbers of up to 4,800 bits, the lowest 32 bits first.

```foundation
struct Large
```

#### `Metre`

Base units. They hold nothing: only the compiler reads them.

```foundation
struct Metre
```

#### `Mole`

```foundation
struct Mole
```

#### `NetCdf`

A file in the classic format of NetCDF with 64-bit offsets. Programs that read NetCDF-3 or NetCDF-4 open it. The names of the attributes follow the CF
conventions, version 1.8. Numbers are stored as f64, and a NaN is a missing value.

```foundation
struct NetCdf
```

##### Methods

###### `Axis`

Adds a dimension and the variable with its coordinates, and returns its number. Units of an axis are for example `degrees_north`, `degrees_east`, `m`
or `seconds since 2011-03-11 05:46:24`.

```foundation
fn Axis(&self, name String, units String, meaning String, values [f64]) usize
```

###### `Bytes`

The whole file.

```foundation
fn Bytes(self) Bytes
```

###### `Note`

Adds an attribute of the whole file, such as `source`, `references` or `history`.

```foundation
fn Note(&self, name String, words String) void
```

###### `Variable`

Adds a variable over the axes with these numbers. The last axis runs fastest.

```foundation
fn Variable(&self, name String, units String, meaning String, axes [usize], values [f64]) void
```

#### `Numbers`

A list of f64 in one block of memory that grows as needed. It works like an array: index it, take its
length, lend it to a `[f64]` parameter. The block goes back when the list ends.

```foundation
struct Numbers
```

Fields:

- `Items *f64`
- `Count usize`

##### Methods

###### `Push`

Adds a number at the end.

```foundation
fn Push(&self, value f64) void
```

#### `One`

A number without a unit.

```foundation
struct One
```

#### `Per`

The unit A over the unit B, for example `Per<Metre, Second>`.

```foundation
struct Per<A, B>
```

#### `Quantity`

A number with a unit. The compiler refuses to add or compare quantities of different units, or to pass one for the
other. While the program runs it is one f64.

```foundation
struct Quantity<U>
```

Fields:

- `Value f64`

  The number, in the unit U.

##### Methods

###### `Greater`

```foundation
fn Greater<U>(self, other Quantity<U>) bool
```

###### `Minus`

```foundation
fn Minus<U>(self, other Quantity<U>) Quantity<U>
```

###### `Plus`

```foundation
fn Plus<U>(self, other Quantity<U>) Quantity<U>
```

###### `Ratio`

How many times the other quantity fits in this one.

```foundation
fn Ratio<U>(self, other Quantity<U>) f64
```

###### `Scale`

This quantity `by` times.

```foundation
fn Scale<U>(self, by f64) Quantity<U>
```

#### `Radian`

Angles.

```foundation
struct Radian
```

#### `Record`

What a calculation used and what it gave, as lines of text. Someone else runs the calculation again, makes a record of it
and compares the two.

```foundation
struct Record
```

##### Methods

###### `Fingerprint`

The fingerprint of a list of numbers that came out.

```foundation
fn Fingerprint(&self, name String, values [f64]) void
```

###### `Input`

A file that the calculation read: its fingerprint and where it comes from.

```foundation
fn Input(&self, name String, fingerprint String, source String) void
```

###### `Note`

Something about the calculation that is a text.

```foundation
fn Note(&self, name String, value String) void
```

###### `Parameter`

A parameter of the calculation, with all its digits.

```foundation
fn Parameter(&self, name String, value f64) void
```

###### `Result`

A number that came out.

```foundation
fn Result(&self, name String, value f64) void
```

###### `ResultFingerprint`

The fingerprint of something that came out in parts.

```foundation
fn ResultFingerprint(&self, name String, print Fingerprint) void
```

###### `Text`

The whole record. The last line is the fingerprint of those before it.

```foundation
fn Text(self) String
```

#### `Second`

```foundation
struct Second
```

#### `Table`

Columns of numbers with names, as in a CSV file. An empty field is a NaN.

```foundation
struct Table
```

Fields:

- `Names String`

  The names of the columns, with commas between them.
- `Notes String`

  The lines before the names that start with `#`, without that sign.
- `Columns usize`
- `Rows usize`
- `Numbers Numbers`

  The numbers, one column after the other.

##### Methods

###### `At`

```foundation
fn At(self, column usize, row usize) f64
```

###### `Column`

The numbers of a column. A name that is not there panics.

```foundation
fn Column(self, name String) Numbers
```

###### `Find`

The position of a column.

```foundation
fn Find(self, name String) Option<usize>
```

###### `Name`

The name of a column.

```foundation
fn Name(self, column usize) String
```

###### `Set`

```foundation
fn Set(&self, column usize, row usize, value f64) void
```

###### `Text`

The table as a CSV file. Each number has as many digits as reading the same one again needs.

```foundation
fn Text(self) String
```

#### `Times`

The unit A times the unit B.

```foundation
struct Times<A, B>
```

### Functions

#### `AsSpeedSquare`

Reads an acceleration times a length as the square of a speed, which is the same unit.

```foundation
fn AsSpeedSquare<A, B>(value Quantity<Times<Per<Per<A, B>, B>, A>>) Quantity<Times<Per<A, B>, Per<A, B>>>
```

#### `Bits`

The 64 bits of a number as IEEE 754 stores them.

```foundation
fn Bits(value f64) u64
```

#### `CopyBytes`

Copies bytes that belong to C, Python or a page. `from` has to point to `count` bytes.

```foundation
fn CopyBytes(from *const u8, count usize) Bytes
```

#### `CopyNumbers`

Copies numbers that belong to C, Python or a page. `from` has to point to `count` numbers.

```foundation
fn CopyNumbers(from *const f64, count usize) Numbers
```

#### `CopyText`

Copies a text that belongs to C, Python or a page: UTF-8 with a zero at the end. A wrong byte becomes U+FFFD.

```foundation
fn CopyText(from *const u8) String
```

#### `Days`

```foundation
fn Days(value f64) Quantity<Second>
```

#### `Degrees`

```foundation
fn Degrees(value f64) Quantity<Radian>
```

#### `Differences`

Tells how two records differ, one line each: `-` before what only the first has and `+` before what only the second has.
An empty text means that parameters, inputs and results are the same to the last bit.

```foundation
fn Differences(first Record, second Record) String
```

#### `Divide`

Divides: metres over seconds give metres per second.

```foundation
fn Divide<A, B>(top Quantity<A>, bottom Quantity<B>) Quantity<Per<A, B>>
```

#### `DivideByRate`

Divides by a rate: metres at some metres per second take seconds.

```foundation
fn DivideByRate<A, B>(whole Quantity<A>, rate Quantity<Per<A, B>>) Quantity<B>
```

#### `FixedText`

Writes a number with this many digits after the point, up to 15.

```foundation
fn FixedText(value f64, digits i32) String
```

#### `Floor`

The largest whole number that is not above the value.

```foundation
fn Floor(value f64) f64
```

#### `FromBits`

The number with these 64 bits.

```foundation
fn FromBits(value u64) f64
```

#### `GiveText`

Copies a text to a new block of the C library, with a zero at the end. The reader gives the block back with `free`.

```foundation
fn GiveText(words String) *u8
```

#### `Hours`

```foundation
fn Hours(value f64) Quantity<Second>
```

#### `Kilograms`

```foundation
fn Kilograms(value f64) Quantity<Kilogram>
```

#### `Kilometres`

```foundation
fn Kilometres(value f64) Quantity<Metre>
```

#### `Metres`

```foundation
fn Metres(value f64) Quantity<Metre>
```

#### `Minutes`

```foundation
fn Minutes(value f64) Quantity<Second>
```

#### `Multiply`

Multiplies: metres by metres give square metres.

```foundation
fn Multiply<A, B>(left Quantity<A>, right Quantity<B>) Quantity<Times<A, B>>
```

#### `MultiplyRate`

Multiplies a rate by what it is counted in: metres per second for some seconds give metres.

```foundation
fn MultiplyRate<A, B>(rate Quantity<Per<A, B>>, span Quantity<B>) Quantity<A>
```

#### `NewBytes`

Makes an empty list of bytes.

```foundation
fn NewBytes() Bytes
```

#### `NewChart`

Makes an empty chart of this size in pixels. A legend that needs more than one row makes it higher.

```foundation
fn NewChart(title String, width f64, height f64, dark bool) Chart
```

#### `NewDraws`

Random numbers from a seed, a whole number from 1 to 4294944442.

```foundation
fn NewDraws(seed f64) Draws
```

#### `NewExactSum`

An empty sum.

```foundation
fn NewExactSum() ExactSum
```

#### `NewFingerprint`

A fingerprint of nothing yet.

```foundation
fn NewFingerprint() Fingerprint
```

#### `NewNetCdf`

Makes a file without variables.

```foundation
fn NewNetCdf(title String) NetCdf
```

#### `NewRecord`

Starts a record with the program that makes it.

```foundation
fn NewRecord(program String, version String) Record
```

#### `NewTable`

Makes a table of zeros. The names have commas between them, and so tell how many columns there are.

```foundation
fn NewTable(names String, rows usize) Table
```

#### `Of`

Gives a unit to a number, as in `Of<Per<Metre, Second>>(200.0)`.

```foundation
fn Of<U>(value f64) Quantity<U>
```

#### `Parse`

Reads a decimal number, such as `-12.5e-3`, and returns the f64 closest to it. A tie goes to the even one. The result is
empty when the text is anything else. More than 700 digits are not read.

```foundation
fn Parse(words String) Option<f64>
```

#### `Radians`

```foundation
fn Radians(value f64) Quantity<Radian>
```

#### `ReadRecord`

Reads a record. It is empty when the text is another thing, or when a line changed after the record was written.

```foundation
fn ReadRecord(words String) Option<Record>
```

#### `ReadTable`

Reads a CSV file of numbers. It is empty when a row has too few or too many fields, or a field that is not a number.

```foundation
fn ReadTable(words String) Option<Table>
```

#### `Real`

A count as a number. Counts above 2 to the power of 53 panic, because not all of them have one.

```foundation
fn Real(count usize) f64
```

#### `Seconds`

```foundation
fn Seconds(value f64) Quantity<Second>
```

#### `ShortestText`

Writes a number with as few digits as `Parse` needs to read the same one.

```foundation
fn ShortestText(value f64) String
```

#### `Single`

The closest f32, for pictures and for files that need less room. A number too small for an f32 becomes 0, and one too large a NaN.

```foundation
fn Single(value f64) f32
```

#### `Square`

A quantity times itself.

```foundation
fn Square<A>(value Quantity<A>) Quantity<Times<A, A>>
```

#### `SquareRoot`

The square root of a square: square metres give metres.

```foundation
fn SquareRoot<A>(square Quantity<Times<A, A>>) Quantity<A>
```

#### `ToDays`

A time as a number of days.

```foundation
fn ToDays(value Quantity<Second>) f64
```

#### `ToDegrees`

An angle as a number of degrees.

```foundation
fn ToDegrees(value Quantity<Radian>) f64
```

#### `ToKilometres`

A length as a number of kilometres.

```foundation
fn ToKilometres(value Quantity<Metre>) f64
```

#### `Total`

The sum of a list, computed exactly and rounded once at the end. The order of the numbers does not change it.

```foundation
fn Total(values [f64]) f64
```

#### `Zeros`

Makes a list of zeros.

```foundation
fn Zeros(count usize) Numbers
```
