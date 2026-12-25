# Foundation API Reference

## Package `qrcode`

### Types

#### `Code`

A code: a square of dark and light fields.

```foundation
struct Code
```

Fields:

- `Version u64`

  Tells the size, from 1 to 40.
- `Level Level`

  Tells how much of the code may be lost.
- `Mask u64`

  Tells which of the eight patterns lies over the content.

##### Methods

###### `IsDark`

Tells whether a field is dark. Fields outside of the code are light.

```foundation
fn IsDark(self, x usize, y usize) bool
```

###### `SVG`

Draws the code as an SVG image, dark on white, with the free border that
readers need. It has a size of its own only in relation, so give it one
where you show it.

```foundation
fn SVG(self) String
```

###### `Size`

Returns how many fields a side has, without the free border.

```foundation
fn Size(self) usize
```

###### `Text`

Draws the code with block letters for a terminal, two rows of fields in
each line, with the free border that readers need. The letters stand for
the light fields, as terminals are dark. Ask for `isLight` for a terminal
with a light ground.

```foundation
fn Text(self, isLight bool) String
```

#### `Plan`

How to make a code.

```foundation
struct Plan
```

Fields:

- `Level Level`

  Holds how much of the code may be lost.
- `Raises bool`

  Tells whether to take a higher level when the code does not grow by it.
- `Least u64`

  Holds the smallest version to take, from 1 to 40.
- `Most u64`

  Holds the largest version to take, from 1 to 40.
- `Mask Option<u64>`

  Holds the pattern to take, from 0 to 7. Without it the one that is the
  easiest to read is found.
- `MarksText bool`

  Tells whether to mark a content in UTF-8 as such, when it has more than
  plain letters. Without the mark some readers guess another alphabet.

##### Methods

###### `Encode`

Makes a code of bytes.

```foundation
fn Encode(self, data Octets) Result<Code, String>
```

### Enums

#### `Level`

How much of a code may be lost before it cannot be read any more.

```foundation
enum Level
```

Variants:

- `L`

  Bears the loss of about 7 percent.
- `M`

  Bears the loss of about 15 percent.
- `Q`

  Bears the loss of about 25 percent.
- `H`

  Bears the loss of about 30 percent.

### Functions

#### `Encode`

Makes the smallest code of a text that bears the losses of a level, or more.

```foundation
fn Encode(value String, level Level) Result<Code, String>
```

#### `NewPlan`

Returns the plan that `Encode` follows.

```foundation
fn NewPlan(level Level) Plan
```
