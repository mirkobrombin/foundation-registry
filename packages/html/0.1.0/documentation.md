# Foundation API Reference

## Package `html`

### Types

#### `Document`

A page: a tree of nodes, each with a number of its own.

```foundation
struct Document
```

##### Methods

###### `Append`

Puts a node after all others within a parent. It leaves the place where
it was.

```foundation
fn Append(&self, parent u64, node u64) void
```

###### `Attribute`

Returns the value of an attribute.

```foundation
fn Attribute(self, node u64, name String) Option<String>
```

###### `Clean`

Takes out of a node all that the rules do not let stay. Of the elements
that do not stay, those with words for people leave them in place.

```foundation
fn Clean(&self, node u64, rules Rules) void
```

###### `Contents`

Returns the nodes within a `<template>`, as a fragment.

```foundation
fn Contents(self, node u64) Option<u64>
```

###### `Data`

Returns the words of a text, a comment or an instruction.

```foundation
fn Data(self, node u64) String
```

###### `Each`

Visits a node and all below it. Each is visited twice: with true before
the nodes within it and with false after them.

```foundation
fn Each(self, node u64, visit fn(u64, bool) void) void
```

###### `EachAttribute`

Visits the attributes of a node, in order, with name and value.

```foundation
fn EachAttribute(self, node u64, visit fn(String, String) void) void
```

###### `First`

Returns the first node within one.

```foundation
fn First(self, node u64) Option<u64>
```

###### `Has`

Tells whether a node has an attribute.

```foundation
fn Has(self, node u64, name String) bool
```

###### `HasWord`

Tells whether one of the words of an attribute such as `class` is this.

```foundation
fn HasWord(self, node u64, name String, word String) bool
```

###### `Html`

Writes the whole page as HTML.

```foundation
fn Html(self) String
```

###### `HtmlOf`

Writes a node and all within it as HTML.

```foundation
fn HtmlOf(self, node u64) String
```

###### `HtmlWithin`

Writes what is within a node as HTML.

```foundation
fn HtmlWithin(self, node u64) String
```

###### `InsertAfter`

Puts a node after another one.

```foundation
fn InsertAfter(&self, node u64, previous u64) void
```

###### `InsertBefore`

Puts a node before another one.

```foundation
fn InsertBefore(&self, node u64, next u64) void
```

###### `Is`

Tells whether a node is an element of HTML with a name.

```foundation
fn Is(self, node u64, name String) bool
```

###### `Kind`

Tells what a node is.

```foundation
fn Kind(self, node u64) Kind
```

###### `Last`

Returns the last node within one.

```foundation
fn Last(self, node u64) Option<u64>
```

###### `Matches`

Tells whether a selector is for a node.

```foundation
fn Matches(self, node u64, selector Selector) bool
```

###### `Name`

Returns the name of an element, a doctype or an instruction. Those of
HTML are in small letters.

```foundation
fn Name(self, node u64) String
```

###### `NewComment`

Makes a comment that is not in the page yet.

```foundation
fn NewComment(&self, words String) u64
```

###### `NewElement`

Makes an element of HTML that is not in the page yet.

```foundation
fn NewElement(&self, name String) u64
```

###### `NewText`

Makes a text that is not in the page yet.

```foundation
fn NewText(&self, words String) u64
```

###### `Next`

Returns the node after one, in the same node around them.

```foundation
fn Next(self, node u64) Option<u64>
```

###### `Parent`

Returns the node around one.

```foundation
fn Parent(self, node u64) Option<u64>
```

###### `Previous`

Returns the node before one, in the same node around them.

```foundation
fn Previous(self, node u64) Option<u64>
```

###### `Remove`

Takes a node out of the page, with all below it.

```foundation
fn Remove(&self, node u64) void
```

###### `RemoveAttribute`

Takes an attribute away.

```foundation
fn RemoveAttribute(&self, node u64, name String) void
```

###### `Root`

Returns the node of the whole page.

```foundation
fn Root(self) u64
```

###### `Select`

Returns the elements below a node that a selector is for, in the order
of the page. Those above the node count for what a selector asks of
them.

```foundation
fn Select(self, node u64, selector Selector) Words
```

###### `SelectFirst`

Returns the first element below a node that a selector is for.

```foundation
fn SelectFirst(self, node u64, selector Selector) Option<u64>
```

###### `SetAttribute`

Changes an attribute or adds it.

```foundation
fn SetAttribute(&self, node u64, name String, value String) void
```

###### `SetText`

Changes the words of a text or a comment. Those of an element become its
only node.

```foundation
fn SetText(&self, node u64, words String) void
```

###### `Space`

Tells which language an element belongs to.

```foundation
fn Space(self, node u64) Space
```

###### `Text`

Returns all words within a node, without those of comments.

```foundation
fn Text(self, node u64) String
```

###### `Unwrap`

Takes a node out of the page but leaves the nodes within it there.

```foundation
fn Unwrap(&self, node u64) void
```

#### `Rules`

Tells what is left of a page from someone that is not trusted.

```foundation
struct Rules
```

Fields:

- `LinkRel String`

  Holds the value of `rel` that every link gets. It is empty for none.
- `KeepsRelative bool`

  Tells whether addresses without a scheme stay.

##### Methods

###### `Allow`

Lets an element stay. Those that hold programs, styles, frames, words
that are no HTML, SVG and MathML never do.

```foundation
fn Allow(&self, name String) void
```

###### `AllowAttribute`

Lets an attribute of an element stay, or of all elements for `*`. Those
that hold programs or styles never do.

```foundation
fn AllowAttribute(&self, element String, name String) void
```

###### `AllowScheme`

Lets addresses with a scheme such as `https` stay.

```foundation
fn AllowScheme(&self, name String) void
```

###### `Forbid`

Takes an element out of those that stay.

```foundation
fn Forbid(&self, name String) void
```

#### `Selector`

A selector of CSS, such as `main > p.note`, ready to be used many times.

```foundation
struct Selector
```

#### `SelectorFault`

Tells why a selector cannot be read.

```foundation
struct SelectorFault
```

Fields:

- `Message String`

  Says what is wrong.
- `At usize`

  Counts the bytes before the place.

### Enums

#### `Kind`

Tells what a node is.

```foundation
enum Kind
```

Variants:

- `Document`

  The whole page.
- `Doctype`

  The line such as `<!DOCTYPE html>`.
- `Element`

  An element such as `<p>`, with nodes within.
- `Text`

  Words.
- `Comment`

  A comment.
- `Instruction`

  An instruction such as `<?name data?>`.
- `Fragment`

  Nodes without an element around them, such as those of a `<template>`.

#### `Space`

Tells which language an element belongs to.

```foundation
enum Space
```

Variants:

- `Html`

  HTML itself.
- `Svg`

  Pictures in SVG.
- `Math`

  Formulas in MathML.

### Functions

#### `Clean`

Makes a part of a page safe to show, whoever wrote it.

```foundation
fn Clean(value String, rules Rules) String
```

#### `New`

Makes an empty page, to put nodes into.

```foundation
fn New() Document
```

#### `Parse`

Reads a page as browsers do. This never fails: whatever a page has, there
is a rule for it. Programs do not run, so what `<noscript>` holds is read.

```foundation
fn Parse(value String) Document
```

#### `ParsePart`

Reads a part of a page, such as the words of a comment.

```foundation
fn ParsePart(value String) Document
```

#### `ParseSelector`

Reads a selector of CSS.

```foundation
fn ParseSelector(value String) Result<Selector, SelectorFault>
```

#### `ParseWithin`

Reads a part of a page as it would be within an element, such as `div`. The
nodes are right within the root of the document.

```foundation
fn ParseWithin(value String, name String) Document
```

#### `WordsOnly`

Returns rules that leave nothing but words.

```foundation
fn WordsOnly() Rules
```

#### `Writing`

Returns rules for what people write, such as comments: paragraphs, lists,
tables, links, pictures and the like.

```foundation
fn Writing() Rules
```
