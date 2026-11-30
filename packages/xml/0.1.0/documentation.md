# Foundation API Reference

## Package `xml`

### Types

#### `Decoder`

Reads the tokens of an XML document the way Go's encoding/xml Decoder
does in its default strict mode, error messages included. A document
that names an encoding other than UTF-8 is refused, as Go refuses it
without a CharsetReader.

```foundation
struct Decoder
```

##### Methods

###### `Depth`

Counts the elements open and the name space declarations made on
them: the depth encoding/xml refuses to decode a value past, beyond
10000.

```foundation
fn Depth(self) i32
```

###### `Ended`

Reports whether the document ended where it may end: after its last
token and outside any element.

```foundation
fn Ended(self) bool
```

###### `Skip`

Reads tokens up to the end of the element whose start was read last,
as Go's Skip does.

```foundation
fn Skip(&self) Result<void, String>
```

###### `Token`

Reads the next token, with name spaces applied to the names of
elements and attributes. Ends with the text of an error: "EOF" when
the document ended where it may, which Ended reports, or the message
Go's encoding/xml gives. Once it fails, it fails the same way again.

```foundation
fn Token(&self) Result<Token, String>
```

#### `Token`

Holds one token of a document.

```foundation
struct Token
```

Fields:

- `Kind Kind`

  Tells what the token is.
- `Space String`

  Holds the name space of an element: the URL its prefix stands for,
  or the prefix itself when no declaration names it.
- `Local String`

  Holds the local name of an element, or the target of an instruction.
- `AttributeSpaces List`

  Lists the name spaces of the attributes, in the order written.
- `AttributeNames List`

  Lists the local names of the attributes.
- `AttributeValues List`

  Lists the values of the attributes.
- `Data String`

  Holds the text of a Text, Comment, Instruction or Directive token.
- `Valid bool`

  Tells that Data holds the token's bytes: false when a comment, an
  instruction or a directive is not valid UTF-8, and Data is empty.

##### Methods

###### `Attribute`

Returns the value of the last attribute with a local name, whatever
its name space, or nothing when there is none: the attribute
encoding/xml stores in a field tagged with that name.

```foundation
fn Attribute(self, local String) String
```

###### `Has`

Reports whether an attribute with a local name is there.

```foundation
fn Has(self, local String) bool
```

###### `IsEnd`

Reports whether the token closes an element.

```foundation
fn IsEnd(self) bool
```

###### `IsStart`

Reports whether the token opens an element.

```foundation
fn IsStart(self) bool
```

### Enums

#### `Kind`

Tells what a token is.

```foundation
enum Kind
```

Variants:

- `Start`

  An element opens: `<name attribute="value">`, or the first half of
  `<name/>`.
- `End`

  An element closes: `</name>`, or the second half of `<name/>`.
- `Text`

  Character data, with entities replaced and line ends made `\n`, or a
  CDATA section as written.
- `Comment`

  A comment, without `<!--` and `-->`.
- `Instruction`

  A processing instruction: its target in Local, the rest in Data.
- `Directive`

  A directive such as `<!DOCTYPE ...>`, without `<!` and `>`, with any
  comment in it turned into one space.

### Functions

#### `NewDecoder`

Reads a document held in bytes.

```foundation
fn NewDecoder($data own Bytes) own Decoder
```
