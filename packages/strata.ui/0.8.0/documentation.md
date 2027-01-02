# Foundation API Reference

## Package `strata.ui`

### Types

#### `Amount`

A number with its label, a field and a slider. All three show the same value.

```foundation
struct Amount
```

Fields:

- `Label String`
- `Low f64 = 0.0`
- `High f64 = 1.0`
- `Step f64 = 0.01`
- `Digits i32 = 2`

##### Methods

###### `Draw`

Returns true when somebody changed it.

```foundation
fn Draw(self, &screen Screen, &value f64) bool
```

#### `Block`

A button that is a block. A game changes its values, or keeps one in a component of its own and changes its paint.

```foundation
struct Block
```

Implements: `Component`.

Fields:

- `Label String`
- `Kind Kind = .Plain`
- `Deep i32 = 5`
- `Height i32 = 40`
- `Pad i32 = 18`
- `Effect Effect = .Light`
- `Name String = ""`

  What a screen reader says in place of the label.

##### Methods

###### `Draw`

Returns true when somebody pressed it.

```foundation
fn Draw(self, &screen Screen) bool
```

###### `Paint`

The values of this block in a look.

```foundation
fn Paint(self, look Look) Paint
```

#### `Chooser`

One of a list that opens under a block.

```foundation
struct Chooser
```

Fields:

- `Label String`

##### Methods

###### `Draw`

Returns true when somebody chose another one.

```foundation
fn Draw(self, &screen Screen, options [String], &chosen usize, &open bool) bool
```

#### `Slab`

A panel that is a block. `Draw` opens it and `End` of the screen closes it.

```foundation
struct Slab
```

Fields:

- `Name String = ""`
- `Deep i32 = 8`
- `Pad i32 = 20`
- `Gap i32 = 12`

##### Methods

###### `Draw`

```foundation
fn Draw(self, &screen Screen) void
```

###### `Paint`

```foundation
fn Paint(self, look Look) Paint
```

### Enums

#### `Kind`

What a block is for.

```foundation
enum Kind
```

Variants:

- `Plain`

  An action among others, in the color of the panel.
- `Main`

  The action that most people want, in the accent.
- `Own(Color)`

  A color of its own, with white letters.

#### `Way`

What a player does in a menu with the arrows or with a gamepad.

```foundation
enum Way
```

Variants:

- `Up`
- `Down`
- `Left`
- `Right`
- `Choose`
- `Back`

### Functions

#### `Blend`

A color between two others, with this many hundredths of the second one.

```foundation
fn Blend(from Color, to Color, share i32) Color
```

#### `Button`

Draws a plain block. Returns true when somebody pressed it.

```foundation
fn Button(&screen Screen, label String) bool
```

#### `Carve`

Gives a component the two sides of a block, `deep` pixels wide. Light comes from above, so the upper one is lighter and the
right one darker than the front.

```foundation
fn Carve(paint Paint, deep i32) Paint
```

#### `Looks`

The colors of Strata on a light ground and on a dark one. A game starts from them, and changes them with `With`.

```foundation
fn Looks() Looks
```

#### `MainButton`

Draws a block in the accent. Returns true when somebody pressed it.

```foundation
fn MainButton(&screen Screen, label String) bool
```

#### `Panel`

Opens a panel. `End` of the screen closes it.

```foundation
fn Panel(&screen Screen, name String) void
```

#### `Walk`

Moves through a menu: up and down go from one component to another, left and right change the one that has the keyboard, and
Choose presses it. In an open list, up and down go from line to line. Returns true when the picture is another one.

```foundation
fn Walk<S>(&session Session<S>, frame Frame, way Way) bool
```
