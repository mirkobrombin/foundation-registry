# Foundation API Reference

## Package `markdown`

### Types

#### `Document`

A text that was read: a tree of nodes, each with a number of its own.

```foundation
struct Document
```

##### Methods

###### `Address`

Returns the address of a link or of a picture.

```foundation
fn Address(self, node u64) String
```

###### `Each`

Visits a node and all within it. Each is visited twice: once with true
before the nodes within it and once with false after them.

```foundation
fn Each(self, node u64, visit fn(u64, bool) void) void
```

###### `First`

Returns the first node within one.

```foundation
fn First(self, node u64) Option<u64>
```

###### `Html`

Writes the document as HTML.

```foundation
fn Html(self, rules Rules) String
```

###### `HtmlOf`

Writes a node of the document as HTML.

```foundation
fn HtmlOf(self, root u64, rules Rules) String
```

###### `Info`

Returns all that follows the fence of a block of code.

```foundation
fn Info(self, node u64) String
```

###### `IsDone`

Tells whether the task of an item is done, if it has one.

```foundation
fn IsDone(self, node u64) Option<bool>
```

###### `IsTight`

Tells whether the items of a list have no empty lines between them.

```foundation
fn IsTight(self, node u64) bool
```

###### `Kind`

Tells what a node is.

```foundation
fn Kind(self, node u64) Kind
```

###### `Language`

Returns the language of a block of code: the first word after its fence.

```foundation
fn Language(self, node u64) String
```

###### `Level`

Returns the level of a heading, from 1 to 6, or 0.

```foundation
fn Level(self, node u64) u64
```

###### `Line`

Returns the line of the text where a block starts, from 1 on. Nodes
between words have none.

```foundation
fn Line(self, node u64) u64
```

###### `Next`

Returns the node after one, in the same node around them.

```foundation
fn Next(self, node u64) Option<u64>
```

###### `Number`

Returns the number of a note or of a sign that leads to one.

```foundation
fn Number(self, node u64) u64
```

###### `Parent`

Returns the node around one.

```foundation
fn Parent(self, node u64) Option<u64>
```

###### `Remove`

Takes a node with all within it out of the document.

```foundation
fn Remove(&self, node u64) void
```

###### `Root`

Returns the node of the whole document.

```foundation
fn Root(self) u64
```

###### `SetAddress`

Changes the address of a link or of a picture.

```foundation
fn SetAddress(&self, node u64, value String) void
```

###### `SetText`

Changes the words of a text, of code or of HTML.

```foundation
fn SetText(&self, node u64, value String) void
```

###### `Side`

Returns the side of the words of a cell.

```foundation
fn Side(self, node u64) Side
```

###### `Start`

Returns the first number of a list with numbers.

```foundation
fn Start(self, node u64) Option<u64>
```

###### `Text`

Returns the words of a text, of code or of HTML, or the name of a note.

```foundation
fn Text(self, node u64) String
```

###### `Title`

Returns the title of a link or of a picture.

```foundation
fn Title(self, node u64) String
```

###### `Words`

Returns the words within a node, without any signs.

```foundation
fn Words(self, node u64) String
```

#### `Rules`

Tells which signs beyond plain Markdown count, and how HTML is written.

```foundation
struct Rules
```

Fields:

- `HasTables bool`

  Reads tables with `|` between their cells.
- `HasStrikes bool`

  Reads `~~words~~` as struck out.
- `HasLinks bool`

  Makes links of addresses such as `www.example.com` on their own.
- `HasTasks bool`

  Reads `[ ]` and `[x]` at the start of an item as a task.
- `HasNotes bool`

  Reads `[^name]` as a sign that leads to a footnote.
- `HasNames bool`

  Gives each heading a name that links can lead to.
- `KeepsHtml bool`

  Keeps HTML and all addresses as they were written. Do so only with texts
  that you trust: they can hold programs. Otherwise HTML is left out, and
  so are addresses that would run one.
- `HasFilter bool`

  Makes tags harmless that change how all after them is read, such as
  `<script>` and `<title>`, when HTML is kept.

### Enums

#### `Kind`

Tells what a node of a document is.

```foundation
enum Kind
```

Variants:

- `Document`

  The whole document.
- `Quote`

  A quote, with blocks within.
- `List`

  A list, whose nodes are items.
- `Item`

  An item of a list, with blocks within.
- `Code`

  A block of code.
- `Html`

  A block of HTML as it was written.
- `Heading`

  A heading.
- `Paragraph`

  A paragraph.
- `Rule`

  A line across the page.
- `Table`

  A table, whose nodes are rows. The first row holds the headings.
- `Row`

  A row of a table, whose nodes are cells.
- `Cell`

  A cell of a table.
- `Note`

  A footnote, with blocks within.
- `Text`

  Words.
- `SoftBreak`

  The end of a line that a page may show as a space.
- `HardBreak`

  The end of a line that a page has to show.
- `CodeSpan`

  Code between words.
- `Tag`

  A tag of HTML between words as it was written.
- `Emphasis`

  Words with stress.
- `Strong`

  Words with strong stress.
- `Strike`

  Words that were struck out.
- `Link`

  A link around words.
- `Image`

  A picture, whose nodes are the words to show in place of it.
- `NoteLink`

  A sign in the text that leads to a footnote.

#### `Side`

Tells on which side the words of a cell are.

```foundation
enum Side
```

Variants:

- `Any`

  The table does not say.
- `Left`

  On the left.
- `Middle`

  In the middle.
- `Right`

  On the right.

### Functions

#### `Address`

Writes an address as a page needs it: signs that it cannot hold become
numbers such as `%20`.

```foundation
fn Address(address String) String
```

#### `GitHub`

Returns the rules of the Markdown of GitHub, with tables, tasks, footnotes,
links without signs and words that are struck out.

```foundation
fn GitHub() Rules
```

#### `NameOf`

Returns the name that a page gives to a heading, as GitHub makes it: small
letters, with `-` for spaces and without other signs.

```foundation
fn NameOf(words String) String
```

#### `Parse`

Reads a text. This never fails: every text is Markdown.

```foundation
fn Parse(value String, rules Rules) Document
```

#### `Plain`

Returns the rules of plain Markdown, as CommonMark has them.

```foundation
fn Plain() Rules
```

#### `ToHtml`

Writes a text as HTML with the rules of GitHub. It is safe for texts of
strangers: HTML within them is left out.

```foundation
fn ToHtml(value String) String
```
