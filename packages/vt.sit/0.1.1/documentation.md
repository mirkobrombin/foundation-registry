# Foundation API Reference

## Package `vt.sit`

### Types

#### `Events`

What happened in a terminal view since the last call to
`TerminalView.TakeEvents`.

```foundation
struct Events
```

Fields:

- `TitleChanged bool`

  Tells that the window title changed.
- `DirectoryChanged bool`

  Tells that the working directory changed.
- `Bell bool`

  Tells that the program rang the bell.
- `SelectionChanged bool`

  Tells that the selection changed.
- `Exited bool`

  Tells that the program ended.
- `ContentsChanged bool`

  Tells that the text on screen changed.
- `Resized bool`

  Tells that the size in cells changed.
- `LinkClicked bool`

  Tells that a link was clicked with Control held; read it with
  `TerminalView.ClickedLink`.

#### `TerminalView`

A terminal on screen running a program on a pseudo-terminal.

```foundation
struct TerminalView
```

##### Methods

###### `AlternateScreen`

Tells whether the program uses the alternate screen, as full-screen
programs do.

```foundation
fn AlternateScreen(self) bool
```

###### `ClickedLink`

Returns the address of the last link clicked.

```foundation
fn ClickedLink(self) String
```

###### `Columns`

Returns how many columns the screen has.

```foundation
fn Columns(self) u32
```

###### `Contents`

Returns the text of the screen and the scrollback, as plain text.

```foundation
fn Contents(self) String
```

###### `Copy`

Puts the selection on the clipboard.

```foundation
fn Copy(self) void
```

###### `CurrentDirectory`

Returns the directory the shell announced, as a file URI.

```foundation
fn CurrentDirectory(self) String
```

###### `CursorColumn`

Returns the column of the cursor.

```foundation
fn CursorColumn(self) u32
```

###### `CursorRow`

Returns the row of the cursor on the screen.

```foundation
fn CursorRow(self) u32
```

###### `Descriptor`

Returns the descriptor of the pseudo-terminal.

```foundation
fn Descriptor(self) i32
```

###### `ExitStatus`

Returns the exit status of the program once it ended.

```foundation
fn ExitStatus(self) i32
```

###### `Feed`

Shows text as if the program wrote it.

```foundation
fn Feed(&self, value String) void
```

###### `FirstLine`

Returns the oldest line kept, as a negative number when the
scrollback holds lines; screen rows count from 0.

```foundation
fn FirstLine(self) i64
```

###### `ForegroundGroup`

Returns the process group in the foreground, such as an editor the
shell started.

```foundation
fn ForegroundGroup(self) Result<i32, Error>
```

###### `FormattedContents`

Returns the screen and the scrollback with their colours, as escape
sequences.

```foundation
fn FormattedContents(self) String
```

###### `GrabFocus`

Moves the keyboard focus to the terminal.

```foundation
fn GrabFocus(self) bool
```

###### `Handle`

Handles a message that `Owns` claimed.

```foundation
fn Handle(&self, code u64) void
```

###### `HasFocus`

Tells whether the view has the keyboard focus.

```foundation
fn HasFocus(self) bool
```

###### `HasSelection`

Tells whether some text is selected.

```foundation
fn HasSelection(self) bool
```

###### `IsSource`

Tells whether an event item that came with an application message
is this view, so that the message belongs to it.

```foundation
fn IsSource(self, item Object) bool
```

###### `Paste`

Sends the clipboard to the program.

```foundation
fn Paste(self) void
```

###### `ProcessId`

Returns the process id of the program.

```foundation
fn ProcessId(self) i32
```

###### `Render`

Asks for the terminal to be drawn again at the next frame.

```foundation
fn Render(&self) void
```

###### `Reset`

Brings the terminal back to its first state, and also empties the
scrollback when asked.

```foundation
fn Reset(&self, clearHistory bool) void
```

###### `Rows`

Returns how many rows the screen has.

```foundation
fn Rows(self) u32
```

###### `ScrollOffset`

Returns how many lines the view is scrolled back.

```foundation
fn ScrollOffset(self) u64
```

###### `Search`

Looks for text from the selection, or the bottom, and selects it.

```foundation
fn Search(&self, needle String, backward bool) bool
```

###### `SelectAll`

Selects all text, scrollback included.

```foundation
fn SelectAll(&self) void
```

###### `SelectedText`

Returns the selected text.

```foundation
fn SelectedText(self) String
```

###### `SetBackgroundAlpha`

Changes how opaque the default background is, from 0 to 1, for
windows that show what is behind them.

```foundation
fn SetBackgroundAlpha(&self, alpha f64) void
```

###### `SetColors`

Changes the default colours and the palette, as 0xRRGGBB values.

```foundation
fn SetColors(&self, foreground u32, background u32, cursor u32, palette [u32]) void
```

###### `SetFont`

Changes the font, as a Pango description such as "Monospace 11".

```foundation
fn SetFont(&self, description String) void
```

###### `SetInputEnabled`

Tells whether keys and pastes reach the program; a paused view
keeps showing output.

```foundation
fn SetInputEnabled(&self, enabled bool) void
```

###### `SetPadding`

Changes the space between the edges of the view and the text.

```foundation
fn SetPadding(&self, top i64, right i64, bottom i64, left i64) void
```

###### `SetScrollOffset`

Scrolls the view back by a number of lines; zero follows the output.

```foundation
fn SetScrollOffset(&self, lines u64) void
```

###### `SetScrollbackLines`

Changes how many lines the scrollback keeps.

```foundation
fn SetScrollbackLines(&self, lines u32) void
```

###### `Snapshot`

Saves what the view shows as a PNG image.

```foundation
fn Snapshot(&self, path String) bool
```

###### `TakeEvents`

Returns what happened since the last call, and forgets it.

```foundation
fn TakeEvents(&self) Events
```

###### `TextRange`

Returns the text between two positions, both included, as plain
text or with escape sequences for its colours and styles.

```foundation
fn TextRange(self, from Position, to Position, formatted bool) String
```

###### `Title`

Returns the title the program set.

```foundation
fn Title(self) String
```

###### `Widget`

Returns the widget to put in a window.

```foundation
fn Widget(self) Widget
```

###### `Write`

Sends text to the program as if typed.

```foundation
fn Write(&self, value String) void
```

### Functions

#### `CopyClipboard`

Copies the selection to the clipboard.

SAFETY: handle is null or live.

```foundation
extern c fn CopyClipboard(handle *void) void
```

#### `FeedChild`

Sends text to the program running in the terminal.

SAFETY: handle is null or live. text is null or NUL-terminated.

```foundation
extern c fn FeedChild(handle *void, text *const u8) void
```

#### `Free`

Releases the terminal and its callbacks.

SAFETY: handle is null or an owned live pointer. Release it once.

```foundation
extern c fn Free(handle *void) void
```

#### `GetWidget`

Returns the borrowed widget for a terminal.

SAFETY: handle is null or live. The widget is valid until free.

```foundation
extern c fn GetWidget(handle *void) *void
```

#### `GrabFocus`

Moves input focus to the terminal.

SAFETY: handle is null or live.

```foundation
extern c fn GrabFocus(handle *void) i32
```

#### `New`

Creates a terminal view running a program in `directory`.

`arguments` holds the program followed by its arguments, each ended by
a NUL byte; when empty, the user's shell runs. `environment` holds
NAME=value entries, each ended by a NUL byte; when empty, the program
gets the environment of this process. TERM, COLORTERM and TERM_PROGRAM
are always set for the terminal.

```foundation
fn New(emitter Emitter, arguments String, environment String, directory String) Result<own TerminalView, String>
```

#### `Owns`

Tells whether an application message belongs to a terminal view.

```foundation
fn Owns(code u64) bool
```

#### `PasteClipboard`

Pastes clipboard text into the running program.

SAFETY: handle is null or live.

```foundation
extern c fn PasteClipboard(handle *void) void
```

#### `Reset`

Resets the terminal and clears history when requested.

SAFETY: handle is null or live.

```foundation
extern c fn Reset(handle *void, clearHistory i32) void
```

#### `SelectAll`

Selects the current terminal contents.

SAFETY: handle is null or live.

```foundation
extern c fn SelectAll(handle *void) void
```

#### `SetColors`

Sets the foreground, background, cursor and ANSI palette.

SAFETY: handle is null or live. palette is null or has 16 colors.

```foundation
extern c fn SetColors(handle *void, foreground u32, background u32, cursor u32, palette *const u32) void
```

#### `SetFont`

Updates the terminal font using a Pango font description.

SAFETY: handle is null or live. description is null or NUL-terminated.

```foundation
extern c fn SetFont(handle *void, description *const u8) void
```

#### `SetScrollbackLines`

Sets the maximum number of scrollback lines.

SAFETY: handle is null or live.

```foundation
extern c fn SetScrollbackLines(handle *void, lines u32) void
```

#### `Spawn`

Starts a program in a SIT terminal and returns its owned handle.

SAFETY: argv is a terminated array of terminated strings. directory
is null or terminated. The callback and data outlive the handle.

```foundation
extern c fn Spawn(argv **const u8, directory *const u8, exited extern c fn(*void, i32, *void) void, data *void) *void
```
