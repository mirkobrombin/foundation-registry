# Foundation API Reference

## Package `textwrap`

### Types

#### `Layout`

How to break a text into lines.

```foundation
struct Layout
```

Fields:

- `Width u64`

  Holds the most columns of a line, with what stands before it.
- `First String`

  Holds what stands before the first line, such as `- `.
- `Rest String`

  Holds what stands before every other line.
- `Breaks bool`

  Tells whether to cut words that are longer than a line.
- `Even bool`

  Tells whether to make the lines about as long as each other. Otherwise
  each line takes as much as it can.

##### Methods

###### `Fill`

Breaks a text into lines, and returns them with line breaks between them.

```foundation
fn Fill(self, value String) String
```

###### `Wrap`

Breaks a text into lines. A line break of the text stays one, and other
blanks between words become a single one.

```foundation
fn Wrap(self, value String) Vec<String>
```

### Functions

#### `Dedent`

Takes away the blanks that all lines start with. Lines of only blanks do not
count, and become empty.

```foundation
fn Dedent(value String) String
```

#### `Fill`

Breaks a text as `Wrap`, and returns the lines with line breaks between them.

```foundation
fn Fill(value String, width u64) String
```

#### `Indent`

Puts something before every line that is not blank.

```foundation
fn Indent(value String, start String) String
```

#### `NewLayout`

Returns a layout of some columns, without anything before the lines, that
cuts words that are too long.

```foundation
fn NewLayout(width u64) Layout
```

#### `Shorten`

Brings a text into one line of at most some columns. Words that have no room
are left out at the end, and a mark such as ` ...` stands for them.

```foundation
fn Shorten(value String, width u64, mark String) String
```

#### `Wrap`

Breaks a text into lines of at most some columns.

```foundation
fn Wrap(value String, width u64) Vec<String>
```
