# Foundation API Reference

## Package `sit.poppler`

### Types

#### `Document`

A PDF opened through GIO.

```foundation
struct Document
```

##### Methods

###### `PageAt`

Looks up a page by its zero-based index.

```foundation
fn PageAt(self, index i32) Option<Page>
```

###### `PageCount`

Returns the number of pages in this document.

```foundation
fn PageCount(self) i32
```

###### `Pointer`

Returns a borrowed native document.

SAFETY: the pointer is valid while this document is alive.

```foundation
fn Pointer(self) *void
```

#### `Page`

A PDF page with its dimensions in points.

```foundation
struct Page
```

Fields:

- `Width f64`

  Page width in points.
- `Height f64`

  Page height in points.

##### Methods

###### `Render`

Renders using the current transformation of the drawing context.

```foundation
fn Render(self, context Context) void
```

### Functions

#### `DocumentFrom`

Wraps a PDF document, taking the supplied reference when full is true.

SAFETY: pointer must be a live PopplerDocument.

```foundation
fn DocumentFrom(pointer *void, full bool) Document
```

#### `OpenFile`

Opens a PDF without prompting for a password.

```foundation
fn OpenFile(file IsFile, cancel IsCancellable) Result<Document, Error>
```
