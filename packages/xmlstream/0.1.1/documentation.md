# Foundation API Reference

## Package `xmlstream`

### Types

#### `Attribute`

An attribute of an element.

```foundation
struct Attribute
```

Fields:

- `Name String`

  Holds the name as it is written, with its prefix.
- `Value String`

  Holds the value, with references such as `&lt;` replaced.

#### `Error`

Tells what is wrong with a document, and where.

```foundation
struct Error
```

Fields:

- `Line usize`

  Counts lines from one.
- `Column usize`

  Counts bytes from one, from the start of the line.
- `Message String`

  Tells what is wrong.

##### Methods

###### `Copy`

Returns the same error again.

```foundation
fn Copy(self) Error
```

#### `Reader`

Reads a document from its start to its end.

```foundation
struct Reader
```

##### Methods

###### `AddInside`

Adds all the text in the element that has begun to some bytes, and goes
to its end.

```foundation
fn AddInside(&self, &out Octets) Result<void, Error>
```

###### `AddText`

Adds the text to some bytes. This is faster than `Text`.

```foundation
fn AddText(self, &out Octets) void
```

###### `Attribute`

Returns an attribute of the element that begins, by its name as it is
written.

```foundation
fn Attribute(self, name String) Option<String>
```

###### `AttributeAt`

Returns the attribute at a place, counted from zero. A place that is not
there panics.

```foundation
fn AttributeAt(self, index usize) Attribute
```

###### `AttributeOr`

Returns an attribute, or another text when there is none.

```foundation
fn AttributeOr(self, name String, fallback String) String
```

###### `Count`

Counts the attributes of the element that begins.

```foundation
fn Count(self) usize
```

###### `Depth`

Counts the elements that have begun and not ended.

```foundation
fn Depth(self) usize
```

###### `Inside`

Returns all the text in the element that has begun, that of the elements
inside too, and goes to its end.

```foundation
fn Inside(&self) Result<String, Error>
```

###### `Is`

Tells whether an element that begins or ends has a name. Prefixes do not
count. This is faster than `Local`.

```foundation
fn Is(self, local String) bool
```

###### `Local`

Returns the name without its prefix.

```foundation
fn Local(self) String
```

###### `Name`

Returns the name of the element that begins or ends, or of a note for a
program, as it is written.

```foundation
fn Name(self) String
```

###### `Next`

Goes to the next thing. An error is returned again each time.

```foundation
fn Next(&self) Result<Kind, Error>
```

###### `Skip`

Goes to the end of the element that has begun.

```foundation
fn Skip(&self) Result<void, Error>
```

###### `Space`

Returns the address of the name space of the element. It is empty when
the element is in none, and missing when its prefix was not declared.

```foundation
fn Space(self) Option<String>
```

###### `SpaceOf`

Returns the address that a prefix stands for here. An empty prefix asks
for elements without one.

```foundation
fn SpaceOf(self, prefix String) Option<String>
```

###### `Text`

Returns the text, the comment, or what follows the name of a note for a
program.

```foundation
fn Text(self) String
```

#### `Writer`

Writes a document from its start to its end. What cannot be written is
noted, and `Finish` returns the first such error, so the calls before need no
care.

```foundation
struct Writer
```

##### Methods

###### `Attribute`

Gives the element that has just begun an attribute.

```foundation
fn Attribute(&self, name String, value String) void
```

###### `Comment`

Writes a comment.

```foundation
fn Comment(&self, value String) void
```

###### `Declare`

Writes that this is XML in UTF-8. It belongs at the start.

```foundation
fn Declare(&self) void
```

###### `Element`

Writes an element with nothing but a text in it.

```foundation
fn Element(&self, name String, value String) void
```

###### `End`

Ends the element that has begun last.

```foundation
fn End(&self) void
```

###### `Finish`

Returns the document, or what is left of it after `Take`. Elements that
are open still are ended. Nothing can be written any more.

```foundation
fn Finish(&self) Result<Octets, String>
```

###### `Instruction`

Writes a note for a program, such as `<?xml-stylesheet ... ?>`.

```foundation
fn Instruction(&self, name String, value String) void
```

###### `Start`

Begins an element.

```foundation
fn Start(&self, name String) void
```

###### `Take`

Takes away what is ready, so that a large document does not fill the
memory. What `Finish` returns belongs behind all of it.

```foundation
fn Take(&self) Octets
```

###### `Text`

Writes text into the current element.

```foundation
fn Text(&self, value String) void
```

### Enums

#### `Kind`

Tells what the reader stands at.

```foundation
enum Kind
```

Variants:

- `Start`

  An element begins.
- `End`

  An element ends. `<a/>` begins and ends.
- `Text`

  Text between the elements, or a section of `CDATA`.
- `Comment`

  A comment.
- `Instruction`

  A note for a program, such as `<?php ... ?>`.
- `Doctype`

  The document type, which is read over.
- `Finished`

  The document is over.

### Functions

#### `IsName`

Tells whether a text can be the name of an element or an attribute.

```foundation
fn IsName(value String) bool
```

#### `IsWritable`

Tells whether XML can hold all characters of a text. Only a few cannot be
written, not even with references: most of those below the space.

```foundation
fn IsWritable(value String) bool
```

#### `NewIndented`

Begins a document that people can read well: each element is on a line of
its own and starts further to the right than the one around it. Nothing is
added next to text.

```foundation
fn NewIndented(indent String) Writer
```

#### `NewReader`

Begins to read a document. It is UTF-8 unless it says something else at its
start, by its first bytes or by an `encoding`.

```foundation
fn NewReader(data Octets) Reader
```

#### `NewWriter`

Begins a document without any blanks between the elements.

```foundation
fn NewWriter() Writer
```

#### `Reason`

Returns an error in words.

```foundation
fn Reason(error Error) String
```
