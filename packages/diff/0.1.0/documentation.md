# Foundation API Reference

## Package `diff`

### Types

#### `Edit`

A run of values that share one fate.

```foundation
struct Edit
```

Fields:

- `Kind Kind`

  Holds what happens to them.
- `Old usize`

  Holds where the run starts on the old side.
- `New usize`

  Holds where the run starts on the new side.
- `Count usize`

  Holds how many values it has.

#### `Merged`

What became of two sets of changes to one text.

```foundation
struct Merged
```

Fields:

- `Text String`

  Holds the text with both sets of changes.
- `Conflicts usize`

  Counts the places where they contradict each other. The text holds
  both sides there, between marks.

#### `Piece`

A piece of text with what happens to it.

```foundation
struct Piece
```

Fields:

- `Kind Kind`

  Holds what happens to the text.
- `Text String`

  Holds the text.

### Enums

#### `Kind`

Tells what an edit does.

```foundation
enum Kind
```

Variants:

- `Keep`

  Both sides have the same.
- `Delete`

  Only the old side has it.
- `Insert`

  Only the new side has it.

### Functions

#### `Apply`

Changes a text as a patch in the unified format says, and returns the new
text. Hunks may have moved: each is put at the nearest place where all its
lines fit. When one fits nowhere, nothing is changed and the error names
it. The patch must be about one file.

```foundation
fn Apply(old String, patch String) Result<String, String>
```

#### `Compare`

Finds the fewest values to take out and put in that turn one list into
another. Equal numbers stand for equal values. Lists that differ in
thousands of places may get a few more than the fewest.

```foundation
fn Compare(old Words, fresh Words) Vec<Edit>
```

#### `Lines`

Compares two texts line by line. The places and counts of the edits are
those of lines.

```foundation
fn Lines(old String, fresh String) Vec<Edit>
```

#### `Merge`

Brings the changes of two sides to one text together. Where only one side
changed something, or both did the same, that is taken. Where they
contradict each other both are kept between marks, as version control shows
them, with the names of the sides.

```foundation
fn Merge(base String, ours String, theirs String, oursName String, theirsName String) Merged
```

#### `Unified`

Writes what changed between two texts in the unified format, which `patch`
and `git apply` read, with some lines of context around every change. Equal
texts give an empty one.

```foundation
fn Unified(oldName String, newName String, old String, fresh String, context usize) String
```

#### `Words`

Compares two texts word by word, to show what changed inside a line. The
pieces that are kept or deleted make the old text, those kept or inserted
the new one.

```foundation
fn Words(old String, fresh String) Vec<Piece>
```
