# Foundation API Reference

## Package `jsonpatch`

### Types

#### `Fault`

Tells why a patch does not fit. The document stays as it was.

```foundation
struct Fault
```

Fields:

- `Operation usize`

  Holds the place of the operation in the patch, counted from zero.
- `Reason String`

  Holds the reason for people.
- `IsTest bool`

  Tells that a value was not the one that the patch expects, so that
  somebody else has changed it.

### Functions

#### `Apply`

Applies a patch after RFC 6902: a list of operations, all of which must
work.

```foundation
fn Apply(document Document, patch Document) Result<Document, Fault>
```

#### `Diff`

Returns the patch that makes the second document of the first. It names what
changed as deep as it can. Lists are compared so that a value put into the
middle is one operation.

```foundation
fn Diff(from Document, to Document) Document
```

#### `Merge`

Applies a merge patch after RFC 7396: a document of which each part takes
the place of the same one, and in which null removes a key. Lists are
replaced as a whole.

```foundation
fn Merge(document Document, patch Document) Document
```

#### `MergeDiff`

Returns the merge patch that makes the second document of the first. There
is none when a key gets the value null, which such a patch cannot say.

```foundation
fn MergeDiff(from Document, to Document) Option<Document>
```
