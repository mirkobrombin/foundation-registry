# Foundation API Reference

## Package `sinty.pdfpreview`

### Functions

#### `IsPdfType`

/ Tells whether a file of this type gets its first page as the icon.

```foundation
fn IsPdfType(contentType String) bool
```

#### `PdfIconFile`

/ The PNG file that shows the first page of a document at a size in points, or nothing when it cannot be drawn. The file stays
/ in the cache folder until the document changes. It blocks, so call it from a worker.

```foundation
fn PdfIconFile(path String, size i32) String
```

#### `RenderPdfIcon`

/ Draws the first page of a document on white paper, its longer side as many pixels as asked, as PNG data.

```foundation
fn RenderPdfIcon(path String, pixels i32) Option<Octets>
```

#### `RepairHairlineContent`

/ Repairs the drawing instructions of one page; the result is null when nothing had to change.

```foundation
fn RepairHairlineContent(content Octets) Octets
```

#### `RepairHairlines`

/ Turns filled rectangles without a width or a height, which would not be seen, into thin lines. The result is null when
/ the document has none or cannot be read.

```foundation
fn RepairHairlines(data Octets, password Option<String>) Octets
```
