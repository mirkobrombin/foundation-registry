# Foundation API Reference

## Package `search`

### Types

#### `Hit`

A document that fits a query.

```foundation
struct Hit
```

Fields:

- `ID String`

  Holds the name that the document was added with.
- `Score f64`

  Tells how well the document fits. The number has a meaning only next to
  others of the same query.

#### `Index`

The documents that can be searched, with the places of all their words.

```foundation
struct Index
```

##### Methods

###### `Add`

Adds a document under a name, or puts it in the place of the one that has
the name.

```foundation
fn Add(&self, id String, value String) void
```

###### `AddTexts`

Adds a document of several texts that count differently, such as a title
and a body.

```foundation
fn AddTexts(&self, id String, texts Vec<Text>) void
```

###### `Has`

Tells whether there is a document of a name.

```foundation
fn Has(self, id String) bool
```

###### `Len`

Counts the documents.

```foundation
fn Len(self) u64
```

###### `Remove`

Takes a document out. Returns whether it was there.

```foundation
fn Remove(&self, id String) bool
```

###### `Search`

Finds the documents that fit a query the best, at most some of them. A
query has words, `"words in a row"`, `sta*` for the start of a word, and
`+` or `-` before what must or must not be there.

```foundation
fn Search(self, query String, most usize) Vec<Hit>
```

#### `Text`

A text of a document and how much its words count.

```foundation
struct Text
```

Fields:

- `Value String`

  Holds the text.
- `Weight u64`

  Tells how often each word counts, such as 3 for a title and 1 for the
  rest. The most is 65535.

### Functions

#### `New`

Starts without any documents.

```foundation
fn New() Index
```
