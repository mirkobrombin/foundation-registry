# Foundation API Reference

## Package `xlsx`

### Types

#### `Area`

A block of cells.

```foundation
struct Area
```

Fields:

- `First Place`

  Holds the cell at the upper left.
- `Last Place`

  Holds the cell at the lower right.

##### Methods

###### `Name`

Returns the name, such as `A1:C3`.

```foundation
fn Name(self) String
```

#### `Book`

A new workbook. Sheets are added to it one after the other.

```foundation
struct Book
```

##### Methods

###### `Add`

Adds a sheet behind the others. What is wrong with it, `Finish` tells.

```foundation
fn Add(&self, sheet Sheet) void
```

###### `Finish`

Returns the workbook as the bytes of a file. It needs one sheet at least
that people can see.

```foundation
fn Finish(&self) Result<Octets, Error>
```

#### `File`

A workbook that was opened. Its sheets are read when they are asked for.

```foundation
struct File
```

Fields:

- `Limit u64`

  Holds how many bytes a part of the workbook may have. A small file could
  fill the memory otherwise.

##### Methods

###### `Names`

Returns the names of all sheets in the order of their tabs.

```foundation
fn Names(self) Vec<String>
```

###### `Sheet`

Reads the sheet with a name. Large and small letters are the same.

```foundation
fn Sheet(self, name String) Result<Sheet, Error>
```

###### `SheetAt`

Reads the sheet at a place, counted from zero.

```foundation
fn SheetAt(self, index usize) Result<Sheet, Error>
```

#### `Place`

Where a cell is. The first row and the first column have the number zero, so
`B3` is in row 2 and column 1.

```foundation
struct Place
```

Fields:

- `Row usize`

  Counts the rows above.
- `Column usize`

  Counts the columns to the left.

#### `Sheet`

A sheet of a workbook in the memory. Only cells that hold something take
room.

```foundation
struct Sheet
```

Fields:

- `Name String`

  Holds the name on the tab.
- `IsHidden bool`

  Tells whether the sheet is hidden from people.
- `FrozenRows usize`

  Counts the rows at the top that stay when people go down.
- `FrozenColumns usize`

  Counts the columns at the left that stay when people go to the right.

##### Methods

###### `At`

Returns what a cell holds. Rows and columns count from zero, and every
cell that nothing was put in is empty.

```foundation
fn At(self, row usize, column usize) Value
```

###### `Columns`

Counts the columns up to the last one with something in it.

```foundation
fn Columns(self) usize
```

###### `Each`

Goes through all cells that hold something, row by row, with the row and
the column.

```foundation
fn Each(self, visit fn(usize, usize, Value) void) void
```

###### `Filter`

Puts buttons to filter and sort on the first row of a block.

```foundation
fn Filter(&self, area String) void
```

###### `Formula`

Returns the formula of a cell without the `=` at its start.

```foundation
fn Formula(self, row usize, column usize) Option<String>
```

###### `Merge`

Makes one large cell of a block. Only the value of its first cell shows.

```foundation
fn Merge(&self, area String) void
```

###### `Merged`

Returns the names of the blocks that are one large cell.

```foundation
fn Merged(self) Vec<String>
```

###### `Put`

Puts a value into a cell. What was there goes away, but the formula and
the style stay. A sheet that is wrong somewhere, because a row is past
the last one or a number is not finite, cannot be written then.

```foundation
fn Put(&self, row usize, column usize, value Value) void
```

###### `PutFormula`

Gives a cell a formula, such as `SUM(A1:A9)`. Nothing is calculated here:
programs do that when they open the workbook, and the value that was put
into the cell is what others see until then.

```foundation
fn PutFormula(&self, row usize, column usize, formula String) void
```

###### `PutStyle`

Changes how a cell looks.

```foundation
fn PutStyle(&self, row usize, column usize, style Style) void
```

###### `Rows`

Counts the rows up to the last one with something in it.

```foundation
fn Rows(self) usize
```

###### `Set`

Puts a value into a cell with a name such as `B3`.

```foundation
fn Set(&self, name String, value Value) void
```

###### `SetStyle`

Changes how all cells of a block look, such as `A1:C1`.

```foundation
fn SetStyle(&self, area String, style Style) void
```

###### `SetWidth`

Makes a column wide enough for this many digits.

```foundation
fn SetWidth(&self, column usize, size f64) void
```

###### `Style`

Returns how a cell looks. Only the format is known in a sheet that was
read.

```foundation
fn Style(self, row usize, column usize) Style
```

###### `Value`

Returns what a cell holds by its name, such as `B3`. There is nothing in
a cell with a name that is wrong.

```foundation
fn Value(self, name String) Value
```

###### `Width`

Returns for how many digits a column is wide enough, when the sheet
tells.

```foundation
fn Width(self, column usize) Option<f64>
```

###### `Words`

Returns what a cell holds in words: numbers with the digits they need,
moments as `2026-12-25T09:30:00`, and nothing for an empty cell. The
format does not count.

```foundation
fn Words(self, row usize, column usize) String
```

#### `Style`

How a cell looks.

```foundation
struct Style
```

Fields:

- `Format String`

  Holds how a number is shown, such as `0.00`, `#,##0` or `yyyy-mm-dd`.
  When it is empty, the kind of the value decides.
- `Bold bool`

  Tells whether the text is bold.
- `Italic bool`

  Tells whether the text is italic.
- `Color String`

  Holds the color of the text as six hexadecimal digits, or nothing.
- `Fill String`

  Holds the color behind the text in the same way.
- `Align String`

  Tells where the text stands: `left`, `center`, `right` or nothing.
- `Wrap bool`

  Tells whether a long text goes on in a new line in the same cell.
- `Border bool`

  Tells whether there are thin lines around the cell.

##### Methods

###### `Copy`

Returns the same style again.

```foundation
fn Copy(self) Style
```

### Enums

#### `Error`

Tells why a workbook could not be read or written.

```foundation
enum Error
```

Variants:

- `OtherKind`

  The bytes are no workbook of this kind.
- `Locked`

  The workbook has a password, or it is an old one with the ending `.xls`.
- `Damaged(what String)`

  A part of the workbook is damaged. It is named with what is wrong.
- `Missing(name String)`

  There is no sheet with this name.
- `TooLarge(part String)`

  A part of the workbook has more bytes than the limit.
- `Unwritable(reason String)`

  A sheet cannot be written like this.

#### `Value`

What a cell holds.

```foundation
enum Value
```

Variants:

- `Empty`

  There is nothing.
- `Text(words String)`

  It is a text.
- `Number(value f64)`

  It is a number. Its format may show it as a percentage or an amount.
- `Bool(value bool)`

  It is true or false.
- `Moment(stamp Stamp)`

  It is a day, or a moment of a day. Workbooks know no time zones, so this
  is a local time with the offset zero.
- `Length(seconds f64)`

  It is a time without a day, or tells how long something takes, in
  seconds.
- `Fault(code String)`

  It is what stands there when a formula fails, such as `#DIV/0!`.

### Functions

#### `AreaOf`

Reads the name of a block, such as `A1:C3`, or of a single cell.

```foundation
fn AreaOf(name String) Option<Area>
```

#### `ColumnName`

Returns the letters of a column: `A` for zero, and `AA` for 26.

```foundation
fn ColumnName(column usize) String
```

#### `InWords`

Returns a value in words, with nothing for an empty one.

```foundation
fn InWords(value Value) String
```

#### `MostColumns`

Holds how many columns a sheet can have.

```foundation
@total fn MostColumns() usize
```

#### `MostRows`

Holds how many rows a sheet can have.

```foundation
@total fn MostRows() usize
```

#### `NameOf`

Returns the name of a cell, such as `B3` for row 2 and column 1.

```foundation
fn NameOf(row usize, column usize) String
```

#### `NewBook`

Begins a workbook without sheets.

```foundation
fn NewBook() Book
```

#### `NewSheet`

Begins a sheet with nothing in it.

```foundation
fn NewSheet(name String) Sheet
```

#### `Open`

Opens a workbook, which is a file with the ending `.xlsx` or `.xlsm`.

```foundation
fn Open(data Octets) Result<File, Error>
```

#### `PlaceOf`

Reads the name of a cell. Signs such as in `$B$3` are allowed. Returns
nothing when no sheet has such a cell.

```foundation
fn PlaceOf(name String) Option<Place>
```

#### `PlainStyle`

Returns the usual style, to change what matters in it.

```foundation
fn PlainStyle() Style
```

#### `Reason`

Returns an error in words.

```foundation
fn Reason(error Error) String
```
