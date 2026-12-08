# Foundation API Reference

## Package `vt`

### Types

#### `Cell`

One cell as the display needs it.

```foundation
struct Cell
```

Fields:

- `Code u32`

  Holds the character, zero for an empty cell.
- `Cluster u32`

  Identifies a character with combining marks, zero for none; read it
  with `Terminal.ClusterText`.
- `Wide bool`

  Tells that the character takes this cell and the next one.
- `Spacer bool`

  Tells that the cell is the right half of a wide character.
- `Style u64`

  Identifies the style; read it with `Terminal.Style`.

#### `Changes`

Tells what changed since the last call to `Terminal.TakeChanges`.

```foundation
struct Changes
```

Fields:

- `Title bool`

  Tells that the window title changed.
- `Directory bool`

  Tells that the working directory the shell announced changed.
- `Bells u64`

  Tells how many times the program rang the bell.
- `Clipboard bool`

  Tells that the program asked to put text on the clipboard.
- `Contents bool`

  Tells that anything on screen changed.
- `Colors bool`

  Tells that the colours of the palette changed.
- `Reset bool`

  Tells that the terminal was reset.
- `Scrolled u64`

  Tells how many lines went into the scrollback.

#### `Line`

The cells of one line.

```foundation
struct Line
```

Fields:

- `Wrapped bool`

  Tells that the line continues on the next one.

##### Methods

###### `Cell`

Returns one cell.

```foundation
fn Cell(self, column u32) Cell
```

###### `Columns`

Returns how many cells the line has.

```foundation
fn Columns(self) u32
```

###### `Hash`

Returns a number that changes whenever the content of the line
changes, to cache what was drawn for it.

```foundation
fn Hash(self) u64
```

###### `SameStyle`

Tells whether a cell holds the same character and style as the one
before it, so that both can be drawn together.

```foundation
fn SameStyle(self, column u32) bool
```

#### `Modifiers`

The modifier keys held with a key or a click.

```foundation
struct Modifiers
```

Fields:

- `Shift bool`

  Tells that Shift is held.
- `Alt bool`

  Tells that Alt is held.
- `Control bool`

  Tells that Control is held.
- `Super bool`

  Tells that Super is held.

#### `Position`

A place in the terminal: a line, as `Terminal.CellAt` counts them, and
a column.

```foundation
struct Position
```

Fields:

- `Line i64`

  Holds the line; negative lines are in the scrollback.
- `Column u32`

  Holds the column.

#### `RowStore`

Keeps copies of drawn lines, so that a view can tell whether a line it
drew before still looks the same.

```foundation
struct RowStore
```

##### Methods

###### `Capacity`

Returns how many lines the store keeps.

```foundation
fn Capacity(self) u64
```

###### `Matches`

Tells whether `slot` holds a copy of `line`, whose hash is `hash`.

```foundation
fn Matches(self, slot u64, line Line, hash u64) bool
```

###### `Store`

Keeps a copy of `line` in `slot`.

```foundation
fn Store(&self, slot u64, line Line, hash u64) void
```

#### `Style`

The look of a cell.

```foundation
struct Style
```

Fields:

- `Foreground Color`

  Holds the text colour.
- `Background Color`

  Holds the cell background.
- `Decoration Color`

  Holds the underline colour; `Default` follows the text.
- `Bold bool`

  Draws heavier glyphs.
- `Dim bool`

  Draws fainter glyphs.
- `Italic bool`

  Draws slanted glyphs.
- `Underline Underline`

  Tells how the text is underlined.
- `Blink bool`

  Makes the text blink.
- `Inverse bool`

  Swaps text and background colours.
- `Hidden bool`

  Hides the text.
- `Strike bool`

  Strikes the text through.
- `Overline bool`

  Draws a line above the text.
- `Link u32`

  Identifies the hyperlink of the cell, zero for none.

#### `Terminal`

A terminal emulator without a display: it reads what a program writes,
keeps the screen and the scrollback, and tells what to answer.

```foundation
struct Terminal
```

##### Methods

###### `AlternateScreen`

Tells whether the alternate screen of full-screen programs is shown.

```foundation
fn AlternateScreen(self) bool
```

###### `BackgroundColor`

Returns the default background colour as 0xRRGGBB.

```foundation
fn BackgroundColor(self) u32
```

###### `CellAt`

Returns the cell at a line and column. Line zero is the top of the
screen; negative lines reach into the scrollback.

```foundation
fn CellAt(self, line i64, column u32) Cell
```

###### `ClearDamage`

Forgets which lines changed.

```foundation
fn ClearDamage(&self) void
```

###### `ClipboardTargets`

Returns the clipboard selections the last request named, such as
`c` or `p`.

```foundation
fn ClipboardTargets(self) String
```

###### `ClipboardText`

Returns the text the program asked to put on the clipboard and the
selections it named.

```foundation
fn ClipboardText(self) String
```

###### `ClusterText`

Returns the text of a character with combining marks.

```foundation
fn ClusterText(self, cluster u32) String
```

###### `Columns`

Returns the width in cells.

```foundation
fn Columns(self) u32
```

###### `CurrentDirectory`

Returns the working directory the shell announced, as a file URI.

```foundation
fn CurrentDirectory(self) String
```

###### `CurrentFile`

Returns the document the program announced, as a file URI.

```foundation
fn CurrentFile(self) String
```

###### `CursorBlinks`

Tells whether the program wants the cursor to blink.

```foundation
fn CursorBlinks(self) bool
```

###### `CursorColor`

Returns the cursor colour as 0xRRGGBB.

```foundation
fn CursorColor(self) u32
```

###### `CursorColumn`

Returns the cursor column.

```foundation
fn CursorColumn(self) u32
```

###### `CursorRow`

Returns the cursor line, counted from the top of the screen.

```foundation
fn CursorRow(self) u32
```

###### `CursorShape`

Returns how the program wants the cursor drawn.

```foundation
fn CursorShape(self) CursorShape
```

###### `CursorVisible`

Tells whether the program shows the cursor.

```foundation
fn CursorVisible(self) bool
```

###### `EncodeFocus`

Returns the bytes that tell the program the window gained or lost
focus, or nothing when it did not ask.

```foundation
fn EncodeFocus(self, focused bool) String
```

###### `EncodeKey`

Returns the bytes a key sends to the program.

```foundation
fn EncodeKey(self, key Key, modifiers Modifiers) String
```

###### `EncodeMouse`

Returns the bytes a mouse event sends, or nothing when the program
does not want it. Columns and lines count from zero; `x` and `y` are
pixels inside the terminal.

```foundation
fn EncodeMouse(self, kind MouseAction, button MouseButton, column u32, line u32, x u32, y u32, modifiers Modifiers) String
```

###### `EncodePaste`

Returns the bytes a paste sends, wrapped for programs that asked
to tell pastes from typing.

```foundation
fn EncodePaste(self, value String) String
```

###### `Feed`

Reads what the program wrote.

```foundation
fn Feed(&self, data Bytes) void
```

###### `FeedPointer`

Reads `length` bytes the program wrote, starting at `address`.
SAFETY: `address` must point at `length` readable bytes.

```foundation
fn FeedPointer(&self, address *const u8, length u64) void
```

###### `FeedText`

Reads what the program wrote, as text.

```foundation
fn FeedText(&self, value String) void
```

###### `Find`

Looks for `needle` from a position onward, or backward, and returns
where it starts. Letters match regardless of case.

```foundation
fn Find(self, needle String, from Position, backward bool) Option<Position>
```

###### `FirstLine`

Returns the first line that still exists, a negative number when
the scrollback holds lines.

```foundation
fn FirstLine(self) i64
```

###### `ForegroundColor`

Returns the default text colour as 0xRRGGBB.

```foundation
fn ForegroundColor(self) u32
```

###### `FormattedContents`

Returns the whole scrollback and screen with colours and
attributes.

```foundation
fn FormattedContents(self) String
```

###### `FormattedText`

Returns the text between two positions with its colours and
attributes as escape sequences, so that feeding it to a terminal
shows it the same way.

```foundation
fn FormattedText(self, from Position, to Position) String
```

###### `IconTitle`

Returns the icon title the program set.

```foundation
fn IconTitle(self) String
```

###### `Line`

Returns a whole line for drawing.

```foundation
fn Line(self, line i64) Line
```

###### `LineDamaged`

Tells whether a screen line changed since `ClearDamage`.

```foundation
fn LineDamaged(self, row u32) bool
```

###### `LineText`

Returns the text of one line without trailing blanks.

```foundation
fn LineText(self, line i64) String
```

###### `LinkTarget`

Returns the address a hyperlink points to.

```foundation
fn LinkTarget(self, link u32) String
```

###### `MouseTracking`

Returns which mouse events the program wants.

```foundation
fn MouseTracking(self) MouseTracking
```

###### `PaletteColor`

Returns a palette entry as 0xRRGGBB.

```foundation
fn PaletteColor(self, index u8) u32
```

###### `Reset`

Brings the terminal back to the state it started in, keeping the
scrollback.

```foundation
fn Reset(&self) void
```

###### `Resize`

Changes the size of the terminal. Lines of the main screen and the
scrollback flow again to the new width.

```foundation
fn Resize(&self, columns u32, rows u32) void
```

###### `Resolve`

Returns the colour a style colour shows as 0xRRGGBB, with `fallback`
for the default.

```foundation
fn Resolve(self, color Color, fallback u32) u32
```

###### `ReverseVideo`

Tells whether the screen colours are swapped.

```foundation
fn ReverseVideo(self) bool
```

###### `Rows`

Returns the height in cells.

```foundation
fn Rows(self) u32
```

###### `ScrollbackBytes`

Returns the bytes the scrollback takes in memory.

```foundation
fn ScrollbackBytes(self) u64
```

###### `ScrollbackLines`

Returns how many lines the scrollback holds now.

```foundation
fn ScrollbackLines(self) u64
```

###### `SetCellSize`

Tells the terminal how many pixels a cell takes, for programs that
ask.

```foundation
fn SetCellSize(&self, width u32, height u32) void
```

###### `SetColors`

Sets the default colours and the palette, as 0xRRGGBB values. An
empty palette keeps the current one; otherwise up to 256 entries are
taken in order.

```foundation
fn SetColors(&self, foreground u32, background u32, cursor u32, palette [u32]) void
```

###### `SetScrollbackLimit`

Changes how many lines the scrollback keeps.

```foundation
fn SetScrollbackLimit(&self, lines u32) void
```

###### `Style`

Returns the style with the given identifier.

```foundation
fn Style(self, id u64) Style
```

###### `Synchronized`

Tells whether the program asked to hold redraws until it finishes a
frame.

```foundation
fn Synchronized(self) bool
```

###### `TakeChanges`

Returns what changed since the last call and forgets it.

```foundation
fn TakeChanges(&self) Changes
```

###### `TakeReply`

Returns what must be written back to the program, and forgets it.

```foundation
fn TakeReply(&self) String
```

###### `Text`

Returns the text between two positions, both included. A block
selection takes the same columns from every line.

```foundation
fn Text(self, from Position, to Position, block bool) String
```

###### `Title`

Returns the window title the program set.

```foundation
fn Title(self) String
```

###### `WheelSendsArrows`

Tells whether the wheel should scroll a full-screen program with
arrow keys when it does not track the mouse.

```foundation
fn WheelSendsArrows(self) bool
```

### Enums

#### `Color`

A colour as the terminal stores it: the default, a palette entry or an
exact RGB value.

```foundation
enum Color
```

Variants:

- `Default`

  The colour the terminal uses when none is set.
- `Palette(u8)`

  An entry of the 256 colour palette.
- `Rgb(u32)`

  An exact colour packed as 0xRRGGBB.

#### `CursorShape`

How the cursor is drawn.

```foundation
enum CursorShape
```

Variants:

- `Block`

  A box filling the cell.
- `Underline`

  A line under the cell.
- `Bar`

  A thin bar before the cell.

#### `Key`

A key the user pressed.

```foundation
enum Key
```

Variants:

- `Character(u32)`

  A printable character, as a Unicode code point.
- `Enter`

  The Return key.
- `Tab`

  The Tab key.
- `Backspace`

  The Backspace key.
- `Escape`

  The Escape key.
- `Up`

  The up arrow.
- `Down`

  The down arrow.
- `Left`

  The left arrow.
- `Right`

  The right arrow.
- `Home`

  The Home key.
- `End`

  The End key.
- `PageUp`

  The Page Up key.
- `PageDown`

  The Page Down key.
- `Insert`

  The Insert key.
- `Delete`

  The Delete key.
- `Function(u8)`

  A function key, numbered from 1.
- `KeypadDigit(u8)`

  A keypad digit from 0 to 9.
- `KeypadEnter`

  The keypad Enter key.
- `KeypadPlus`

  The keypad plus key.
- `KeypadMinus`

  The keypad minus key.
- `KeypadMultiply`

  The keypad multiply key.
- `KeypadDivide`

  The keypad divide key.
- `KeypadPoint`

  The keypad decimal point.

#### `MouseAction`

What the mouse did.

```foundation
enum MouseAction
```

Variants:

- `Press`

  A button went down.
- `Release`

  A button went up.
- `Motion`

  The pointer moved.

#### `MouseButton`

The mouse button involved, or `None` for plain motion.

```foundation
enum MouseButton
```

Variants:

- `None`

  No button, for plain motion.
- `Left`

  The left button.
- `Middle`

  The middle button.
- `Right`

  The right button.
- `WheelUp`

  The wheel turned up.
- `WheelDown`

  The wheel turned down.
- `WheelLeft`

  The wheel tilted left.
- `WheelRight`

  The wheel tilted right.

#### `MouseTracking`

Which mouse events the program asked for.

```foundation
enum MouseTracking
```

Variants:

- `Off`

  No mouse reports.
- `Clicks`

  Button presses only (mode 9).
- `Presses`

  Presses and releases (mode 1000).
- `Drags`

  Presses, releases and motion with a button held (mode 1002).
- `Motion`

  Every press, release and motion (mode 1003).

#### `Underline`

How text is underlined.

```foundation
enum Underline
```

Variants:

- `None`

  No underline.
- `Single`

  One straight line.
- `Double`

  Two straight lines.
- `Curly`

  A wavy line.
- `Dotted`

  A dotted line.
- `Dashed`

  A dashed line.

### Functions

#### `NewRowStore`

Creates a store for `capacity` lines of `columns` cells.

```foundation
fn NewRowStore(capacity u64, columns u64) own RowStore
```

#### `NewTerminal`

Creates a terminal of the given size that keeps up to `scrollback`
lines that scroll off the top.

```foundation
fn NewTerminal(columns u32, rows u32, scrollback u32) own Terminal
```

#### `PlainStyle`

Returns the style of text nobody has styled.

```foundation
fn PlainStyle() Style
```
