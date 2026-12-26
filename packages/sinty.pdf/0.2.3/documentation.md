# Foundation API Reference

## Package `sinty.pdf`

### Types

#### `AddedImage`

Holds an image object added from a file with its size in pixels.

```foundation
struct AddedImage
```

Fields:

- `Reference i32`

  Holds the reference to the image object.
- `Width i32`

  Holds the width in pixels.
- `Height i32`

  Holds the height in pixels.

#### `AnnotationInfo`

Holds what a reader shows about one annotation.

```foundation
struct AnnotationInfo
```

Implements: `Cloner<AnnotationInfo>`.

Fields:

- `Page i32`

  Holds the page index.
- `Reference i32`

  Holds the reference to the annotation.
- `Dictionary i32`

  Holds the annotation dictionary.
- `Subtype String`

  Holds the annotation subtype, such as Highlight or Text.
- `Box Rect`

  Holds the rectangle on the page.
- `Author String`

  Holds the name of who wrote it.
- `Contents String`

  Holds the comment text.
- `Subject String`

  Holds the subject line.
- `Modified String`

  Holds the date of the last change, as the PDF writes it.
- `Name String`

  Holds the unique name, or the icon name of a note.
- `ReplyTo i32`

  Holds the object number of the annotation this replies to, or -1.
- `Number i32`

  Holds the object number of the annotation, which replies name.
- `State String`

  Holds the review or marked state a reply sets.
- `StateModel String`

  Holds the state model: Review or Marked.
- `HasColor bool`

  Tells whether the annotation has a colour.
- `Red f64`

  Holds the red part of the colour.
- `Green f64`

  Holds the green part of the colour.
- `Blue f64`

  Holds the blue part of the colour.
- `Flags i32`

  Holds the annotation flags.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) AnnotationInfo
```

###### `IsReply`

Tells whether the annotation answers another one.

```foundation
fn IsReply(self) bool
```

#### `AttachmentInfo`

Holds one file a document carries, in its attachment list or behind a
page annotation.

```foundation
struct AttachmentInfo
```

Implements: `Cloner<AttachmentInfo>`.

Fields:

- `Name String`

  Holds the file name.
- `Description String`

  Holds the description.
- `Size i32`

  Holds the size in bytes, or -1 when unknown.
- `Page i32`

  Holds the page of the annotation, or -1 for the attachment list.
- `Spec i32`

  Holds the file specification dictionary.
- `Annotation i32`

  Holds the annotation reference, or -1.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) AttachmentInfo
```

#### `CMap`

Holds what a CMap stream says: code space ranges, the text each code
stands for, and the CID each code selects.

```foundation
struct CMap
```

Fields:

- `Cids CodeTable`

  Holds the CID each code selects.
- `HasCidRanges bool`

  Tells whether the CMap maps codes to CIDs.

##### Methods

###### `CodeFor`

Returns the code whose text is a given text, or -1; with byteOnly,
only codes under 256 count.

```foundation
fn CodeFor(self, wanted String, byteOnly bool) i32
```

###### `CodeLength`

Returns how many bytes the code starting at a position takes.

```foundation
fn CodeLength(self, data Octets, position i32) i32
```

###### `HasUnicode`

Tells whether a code has a text.

```foundation
fn HasUnicode(self, code i32) bool
```

###### `Unicode`

Returns the text a code stands for, or empty.

```foundation
fn Unicode(self, code i32) String
```

#### `Change`

Holds one difference between two documents.

```foundation
struct Change
```

Implements: `Cloner<Change>`.

Fields:

- `Kind ChangeKind`

  Holds what changed.
- `PageA i32`

  Holds the page in the first document, or -1.
- `PageB i32`

  Holds the page in the second document, or -1.
- `OldText String`

  Holds the text as it was.
- `NewText String`

  Holds the text as it is now.
- `BoxesA Vec<Rect>`

  Holds the boxes of the old words in the first document.
- `BoxesB Vec<Rect>`

  Holds the boxes of the new words in the second document.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) Change
```

#### `CodeTable`

Maps character codes to numbers, densely for codes under 65536.

```foundation
struct CodeTable
```

##### Methods

###### `Codes`

Calls visit for every code in ascending order, dense codes first.

```foundation
fn Codes(self) Numbers
```

###### `Get`

Returns the value for a code, or -1 when there is none; values are
never negative.

```foundation
fn Get(self, code i32) f64
```

###### `Has`

Tells whether a code has a number.

```foundation
fn Has(self, code i32) bool
```

###### `Len`

Counts the codes that have a number.

```foundation
fn Len(self) i32
```

###### `Put`

Sets the number for a code.

```foundation
fn Put(&self, code i32, value f64) void
```

#### `Codes`

Holds one character code read from a string and how many bytes it
took, as pairs in a list.

```foundation
struct Codes
```

Fields:

- `Values Numbers`

  Holds the codes in order.
- `Lengths Numbers`

  Holds the bytes each code took.

##### Methods

###### `Code`

Returns a code.

```foundation
fn Code(self, index i32) i32
```

###### `Len`

Counts the codes.

```foundation
fn Len(self) i32
```

###### `Length`

Returns the bytes a code took.

```foundation
fn Length(self, index i32) i32
```

#### `CompareResult`

Holds every difference found and how many of each kind.

```foundation
struct CompareResult
```

Fields:

- `Changes Vec<Change>`

  Holds the differences in reading order.
- `InsertedWords i32`

  Counts the words added.
- `DeletedWords i32`

  Counts the words removed.
- `Replaced i32`

  Counts the replacements.
- `PagesAdded i32`

  Counts the pages added.
- `PagesRemoved i32`

  Counts the pages removed.
- `PagesA i32`

  Counts the pages of the first document.
- `PagesB i32`

  Counts the pages of the second document.

##### Methods

###### `Identical`

Tells whether no difference was found.

```foundation
fn Identical(self) bool
```

#### `ComplianceIssue`

Holds one way a document breaks a standard such as PDF/A or PDF/X.

```foundation
struct ComplianceIssue
```

Implements: `Cloner<ComplianceIssue>`.

Fields:

- `Rule String`

  Holds the clause of the standard.
- `Level Severity`

  Holds how much it matters.
- `Page i32`

  Holds the page it is on, or -1 for the whole document.
- `Message String`

  Describes the issue.
- `Fixable bool`

  Tells whether a conversion can fix it.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) ComplianceIssue
```

#### `ContentStream`

Holds a content stream the interpreter read: the page itself or a form
it draws.

```foundation
struct ContentStream
```

Fields:

- `Number i32`

  Holds the object number of a form, or -1 for the page.
- `Stream i32`

  Holds the form stream, or -1 for the page.
- `Operations Operations`

  Holds the operators.
- `Resources i32`

  Holds the resources the operators use.
- `Modified bool`

  Tells whether the operators changed since reading.

#### `Conversion`

Holds the issues left after a conversion and the options the document
must be saved with to conform.

```foundation
struct Conversion
```

Fields:

- `Issues Vec<ComplianceIssue>`

  Holds what still breaks the standard.
- `Save SaveOptions`

  Holds how to save the converted document.

#### `CsvRow`

Holds the cells of one CSV row.

```foundation
struct CsvRow
```

Implements: `Cloner<CsvRow>`.

Fields:

- `Cells Vec<String>`

  Holds the cells in order.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) CsvRow
```

#### `DetectedField`

Holds a place on a page that looks like it wants a field.

```foundation
struct DetectedField
```

Implements: `Cloner<DetectedField>`.

Fields:

- `Kind FieldType`

  Holds the kind of field it looks like.
- `Page i32`

  Holds the page index.
- `Box Rect`

  Holds the rectangle the field would take.
- `Name String`

  Holds a name read from the label next to it.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) DetectedField
```

#### `Document`

Holds a PDF file: its bytes, the values read from it and the table
that says where each numbered object lives. Values are read when first
asked for; edits replace them and saving writes the result.

```foundation
struct Document
```

Fields:

- `Objects Objects`

  Holds every value read or made for this document.
- `Trailer i32`

  Holds the trailer dictionary.
- `Version String`

  Holds the PDF version, such as 1.7.
- `Repaired bool`

  Tells that the cross-reference table was rebuilt from a scan.
- `Fonts FontRegistry`

  Holds the fonts embedded for new text until the document is saved.

##### Methods

###### `Add`

Adds a value as a new indirect object and returns its number.

```foundation
fn Add(&self, value i32) i32
```

###### `AddReference`

Adds a value as a new indirect object and returns a reference to it.

```foundation
fn AddReference(&self, value i32) i32
```

###### `AppendPageContent`

Adds content after the page content, or before it with prepend; the
page content is wrapped in a saved graphics state when appending.

```foundation
fn AppendPageContent(&self, index i32, content Octets, prepend bool) void
```

###### `Catalog`

Returns the document catalog.

```foundation
fn Catalog(&self) i32
```

###### `Changed`

Tells whether an object differs from what was read.

```foundation
fn Changed(self, number i32) bool
```

###### `Corners`

Reads the four corners that an array holds, or nothing when it is no rectangle.

```foundation
fn Corners(&self, box i32) Option<Rect>
```

###### `Data`

Returns the bytes the document was read from.

```foundation
fn Data(self) Octets
```

###### `Delete`

Marks an object as deleted.

```foundation
fn Delete(&self, number i32) void
```

###### `Deleted`

Tells whether an object was deleted.

```foundation
fn Deleted(self, number i32) bool
```

###### `Encrypted`

Tells whether the document is encrypted.

```foundation
fn Encrypted(self) bool
```

###### `Fetch`

Returns an object by number, reading it on first use; -1 when the
object is missing, deleted or unreadable.

```foundation
fn Fetch(&self, number i32) i32
```

###### `Generation`

Returns the generation of an object.

```foundation
fn Generation(self, number i32) i32
```

###### `HasChanges`

Tells whether anything changed since the document was read or saved.

```foundation
fn HasChanges(self) bool
```

###### `Info`

Returns the document information dictionary, making one if needed.

```foundation
fn Info(&self) i32
```

###### `InfoIfPresent`

Returns the information dictionary, or -1 when there is none.

```foundation
fn InfoIfPresent(&self) i32
```

###### `InvalidatePages`

Forgets the page list after the page tree changed.

```foundation
fn InvalidatePages(&self) void
```

###### `Known`

Tells whether the table has an entry for an object number.

```foundation
fn Known(self, number i32) bool
```

###### `LoadAll`

Reads every object.

```foundation
fn LoadAll(&self) void
```

###### `Lookup`

Returns the resolved value of a dictionary entry, or a null value.

```foundation
fn Lookup(&self, dictionary i32, key String) i32
```

###### `MakeStream`

Makes a stream holding content, compressed when that helps.

```foundation
fn MakeStream(&self, content Octets, compress bool) i32
```

###### `NextNumber`

Returns the smallest object number not in use.

```foundation
fn NextNumber(self) i32
```

###### `Numbers`

Returns the object numbers that have an entry.

```foundation
fn Numbers(self) Numbers
```

###### `OwnerAccess`

Tells whether the owner password or a certificate opened the document.

```foundation
fn OwnerAccess(self) bool
```

###### `Page`

Returns the dictionary of a page.

```foundation
fn Page(&self, index i32) i32
```

###### `PageAttribute`

Returns a page entry, looking up the page tree for inherited
ones.

```foundation
fn PageAttribute(&self, page i32, key String) i32
```

###### `PageBox`

Returns a page box as left, bottom, right and top, falling back to
the media box and then to US Letter.

```foundation
fn PageBox(&self, index i32, key String) Numbers
```

###### `PageContent`

Returns the decoded content of a page, its streams joined.

```foundation
fn PageContent(&self, index i32) Octets
```

###### `PageCount`

Counts the pages.

```foundation
fn PageCount(&self) i32
```

###### `PageNumberOf`

Returns the index of the page with an object number, or -1.

```foundation
fn PageNumberOf(&self, number i32) i32
```

###### `PageReferences`

Returns references to every page in order.

```foundation
fn PageReferences(&self) Numbers
```

###### `PageResources`

Returns the resources of a page; with create the page gets its own
copy of inherited ones or a new empty set.

```foundation
fn PageResources(&self, index i32, create bool) i32
```

###### `PageRotation`

Returns the page rotation in degrees from 0 to 270.

```foundation
fn PageRotation(&self, index i32) i32
```

###### `Permissions`

Returns the permission bits of an encrypted document, or all of them.

```foundation
fn Permissions(self) i32
```

###### `Protection`

Returns how the document is encrypted; the empty security when it is not.

```foundation
fn Protection(self) Security
```

###### `Reachable`

Returns the numbers of the objects reachable from the trailer.

```foundation
fn Reachable(&self) Numbers
```

###### `Replace`

Replaces the value of an object.

```foundation
fn Replace(&self, number i32, value i32) void
```

###### `Resolve`

Follows references to the value they name, giving up after 32.

```foundation
fn Resolve(&self, value i32) i32
```

###### `SetPageContent`

Replaces the content of a page.

```foundation
fn SetPageContent(&self, index i32, content Octets) void
```

###### `SetStreamData`

Replaces the data of a stream, compressed when that helps.

```foundation
fn SetStreamData(&self, stream i32, content Octets, compress bool) void
```

###### `StreamData`

Returns the decoded data of a stream, or no bytes.

```foundation
fn StreamData(&self, value i32) Octets
```

###### `SubArray`

Returns a dictionary entry that is an array, adding one if needed.

```foundation
fn SubArray(&self, parent i32, key String) i32
```

###### `SubDictionary`

Returns a dictionary entry that is a dictionary, adding one if needed.

```foundation
fn SubDictionary(&self, parent i32, key String) i32
```

###### `UnlockWithCertificate`

Opens a document encrypted for certificates; unlock receives the
recipient envelopes and returns the decrypted seed.

```foundation
fn UnlockWithCertificate(&self, unlock fn(Recipients) Result<Octets, String>) Result<void, PdfError>
```

#### `EditResult`

Tells how a text edit went.

```foundation
struct EditResult
```

Fields:

- `Substituted bool`

  Tells whether another font had to stand in for the original.
- `FontFamily String`

  Holds the family of the font the new text is drawn with.
- `Message String`

  Holds why the edit failed, or empty.

#### `EmbeddedFont`

Holds a font embedded for new text. The document owns its file.

```foundation
struct EmbeddedFont
```

Fields:

- `Ready bool`

  Tells whether a font file was found and opened.
- `Slot i32`

  Holds the place of the font in the document registry.
- `Reference i32`

  Holds the reference to the font dictionary, filled in when the
  document is saved.
- `PostScriptName String`

  Holds the PostScript name of the font.
- `Cff bool`

  Tells whether the glyphs are CFF outlines.
- `Ascent f64`

  Holds the ascent in glyph units.
- `Descent f64`

  Holds the descent in glyph units.
- `CapHeight f64`

  Holds the height of capital letters in glyph units.
- `Box Numbers`

  Holds the box every glyph fits in.
- `Path String`

  Holds the path of the font file.

##### Methods

###### `Advance`

Returns the advance of a character in thousandths of an em.

```foundation
fn Advance(self, character i32) f64
```

###### `Covers`

Tells whether the font draws every visible character of a text.

```foundation
fn Covers(self, value String) bool
```

###### `Encode`

Writes text as two-byte glyph numbers, recording the glyphs used.

```foundation
fn Encode(self, &document Document, value String) Octets
```

###### `Family`

Returns the family name of the font file, or its PostScript name.

```foundation
fn Family(self) String
```

###### `Hex`

Writes text as a hex string operand.

```foundation
fn Hex(self, &document Document, value String) String
```

###### `Measure`

Returns the width of a text at a size.

```foundation
fn Measure(self, value String, size f64) f64
```

#### `EncodedText`

Holds text written in a font's codes.

```foundation
struct EncodedText
```

Fields:

- `Data Octets`

  Holds the encoded bytes.
- `Complete bool`

  Tells whether every character had a code.

#### `ExtractedImage`

Holds the data of an image as a file and its extension.

```foundation
struct ExtractedImage
```

Fields:

- `Data Octets`

  Holds the file data.
- `Extension String`

  Holds the extension without a dot: jpg, jp2 or png.

#### `FieldChanges`

Holds the properties SetFieldProperties changes; a None leaves one
as it is.

```foundation
struct FieldChanges
```

Fields:

- `Name Option<String>`

  Holds a new name.
- `Tooltip Option<String>`

  Holds a new tooltip; an empty one removes it.
- `Required Option<bool>`

  Holds whether the field must be filled in.
- `ReadOnly Option<bool>`

  Holds whether the field cannot be changed.
- `Multiline Option<bool>`

  Holds whether a text field takes several lines.
- `MaxLen i32`

  Holds the most characters: above 0 sets it, 0 removes it, below 0
  leaves it.
- `Options Option<Vec<String>>`

  Holds new choices.

#### `FieldInfo`

Holds what a form field is and what it holds.

```foundation
struct FieldInfo
```

Implements: `Cloner<FieldInfo>`.

Fields:

- `Name String`

  Holds the full name, parts joined with dots.
- `Partial String`

  Holds the last part of the name.
- `Kind FieldType`

  Holds the kind of field.
- `Value String`

  Holds the value; list fields with several choices join them with
  new lines.
- `DefaultValue String`

  Holds the value a reset goes back to.
- `Options Vec<String>`

  Holds the values a choice field offers.
- `OptionLabels Vec<String>`

  Holds the label shown for each option.
- `Reference i32`

  Holds the reference to the field.
- `Dictionary i32`

  Holds the field dictionary.
- `Widgets Vec<FieldWidget>`

  Holds the places the field shows.
- `Flags i32`

  Holds the field flags.
- `MaxLen i32`

  Holds the most characters a text field takes, or 0.
- `Quadding i32`

  Holds the alignment: 0 left, 1 centred, 2 right.
- `Look String`

  Holds the default appearance operators.
- `Tooltip String`

  Holds the description shown as a tooltip.
- `FormatScript String`

  Holds the format script.
- `CalculateScript String`

  Holds the calculate script.
- `ValidateScript String`

  Holds the validate script.
- `KeystrokeScript String`

  Holds the keystroke script.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) FieldInfo
```

###### `Comb`

Tells whether a text field spreads its characters over equal cells.

```foundation
fn Comb(self) bool
```

###### `EditableCombo`

Tells whether a combo box also takes typed values.

```foundation
fn EditableCombo(self) bool
```

###### `MultiSelect`

Tells whether a list takes several choices.

```foundation
fn MultiSelect(self) bool
```

###### `Multiline`

Tells whether a text field takes several lines.

```foundation
fn Multiline(self) bool
```

###### `Password`

Tells whether a text field hides what is typed.

```foundation
fn Password(self) bool
```

###### `ReadOnly`

Tells whether the field cannot be changed.

```foundation
fn ReadOnly(self) bool
```

###### `Required`

Tells whether the field must be filled in.

```foundation
fn Required(self) bool
```

#### `FieldLook`

Holds the font, size and colour a default appearance string sets.

```foundation
struct FieldLook
```

Fields:

- `Font String`

  Holds the font resource name.
- `Size f64`

  Holds the size, 0 meaning fit the field.
- `Red f64`

  Holds the red part of the colour.
- `Green f64`

  Holds the green part of the colour.
- `Blue f64`

  Holds the blue part of the colour.

#### `FieldWidget`

Holds one place on a page where a field shows.

```foundation
struct FieldWidget
```

Implements: `Cloner<FieldWidget>`.

Fields:

- `Page i32`

  Holds the page index, or -1 when the widget is on no page.
- `Box Rect`

  Holds the rectangle on the page.
- `Reference i32`

  Holds the reference to the widget annotation.
- `Dictionary i32`

  Holds the widget dictionary.
- `OnState String`

  Holds the name of the on appearance of a check box or radio button.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) FieldWidget
```

#### `FontFile`

Holds an OpenType or TrueType font program, read with HarfBuzz. Its
owner frees it with Close.

```foundation
struct FontFile
```

##### Methods

###### `Advance`

Returns the advance of a glyph in font units.

```foundation
fn Advance(self, glyph u32) i32
```

###### `Close`

Frees the font program; copies of this value must not be used
afterwards.

```foundation
fn Close(&self) void
```

###### `Data`

Returns the whole font program.

```foundation
fn Data(self) Octets
```

###### `Family`

Returns the family name the font file gives, or empty.

```foundation
fn Family(self) String
```

###### `Glyph`

Returns the glyph for a character, or 0 when the font lacks it.

```foundation
fn Glyph(self, code u32) u32
```

###### `IsCff`

Tells whether the outlines are CFF rather than TrueType.

```foundation
fn IsCff(self) bool
```

###### `Metric`

Returns a metric in font units: 0 ascent, 1 descent, 2 cap height,
then the bounding box left, bottom, right and top.

```foundation
fn Metric(self, which i32) i32
```

###### `PostScriptName`

Returns the PostScript name with characters PDF names forbid
removed.

```foundation
fn PostScriptName(self) String
```

###### `Ready`

Tells whether a font program was read.

```foundation
fn Ready(self) bool
```

###### `Subset`

Returns the font program with only the given glyphs, keeping glyph
numbers, or an empty run when HarfBuzz cannot subset it.

```foundation
fn Subset(self, glyphs Numbers) Octets
```

###### `Upem`

Returns the font units per em.

```foundation
fn Upem(self) i32
```

#### `FontInfo`

Holds what is known about a font a page uses, for reading its text and
widths and for writing new text with it.

```foundation
struct FontInfo
```

Implements: `Cloner<FontInfo>`.

Fields:

- `ResourceName String`

  Holds the name the page resources give the font.
- `Subtype String`

  Holds the font subtype, such as Type1 or Type0.
- `BaseFont String`

  Holds the PostScript name of the font.
- `IsCid bool`

  Tells whether the font uses multi-byte CID codes.
- `IsType3 bool`

  Tells whether glyphs are drawn by content streams.
- `Embedded bool`

  Tells whether the font file is in the document.
- `Subset bool`

  Tells whether the embedded font holds only some glyphs.
- `Symbolic bool`

  Tells whether the font uses its own character set.
- `HasEncoding bool`

  Tells whether Encoding holds a CMap.
- `Encoding CMap`

  Holds the CMap a CID font reads codes with.
- `Identity bool`

  Tells whether codes are two byte CIDs as they are.
- `HasToUnicode bool`

  Tells whether ToUnicode holds a CMap.
- `ToUnicode CMap`

  Holds the text each code stands for.
- `Widths CodeTable`

  Holds the width of each code in glyph units.
- `DefaultWidth f64`

  Holds the width of CIDs with no own width.
- `MissingWidth f64`

  Holds the width of codes with no own width.
- `Ascent f64`

  Holds how far glyphs reach above the baseline.
- `Descent f64`

  Holds how far glyphs reach below the baseline.
- `FontMatrix Numbers`

  Holds the matrix from glyph space to text space.
- `Dictionary i32`

  Holds the font dictionary.

##### Methods

###### `CidFor`

Returns the CID a code selects.

```foundation
fn CidFor(self, code i32) i32
```

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) FontInfo
```

###### `Close`

Frees the font programs this font opened.

```foundation
fn Close(&self) void
```

###### `Decode`

Splits a string operand into character codes.

```foundation
fn Decode(self, data Octets) Codes
```

###### `Encode`

Writes text in this font's codes; Complete tells whether every
character could be written.

```foundation
fn Encode(self, value String) EncodedText
```

###### `EncodeCharacter`

Returns the code that writes a character, or -1.

```foundation
fn EncodeCharacter(self, character i32) i32
```

###### `FamilyHint`

Returns a fontconfig pattern for an installed font that looks like
this one.

```foundation
fn FamilyHint(self) String
```

###### `HasGlyph`

Tells whether the font can draw a character, which subset fonts
often cannot.

```foundation
fn HasGlyph(self, character i32) bool
```

###### `Unicode`

Returns the text a code stands for, or empty.

```foundation
fn Unicode(self, code i32) String
```

###### `Width`

Returns the advance of a code in thousandths of an em.

```foundation
fn Width(self, code i32) f64
```

#### `FontMatch`

Holds the file fontconfig picked for a pattern.

```foundation
struct FontMatch
```

Fields:

- `Path String`

  Holds the path of the font file.
- `Index i32`

  Holds the face index inside the file.

#### `FontRegistry`

Keeps the fonts a document embeds while it is edited: their files and
the glyphs written with them, until FinishFonts writes them out.

```foundation
struct FontRegistry
```

##### Methods

###### `Len`

Counts the fonts embedded so far.

```foundation
fn Len(self) i32
```

###### `Use`

Records that a glyph was written with a font, once.

```foundation
fn Use(&self, slot i32, glyph u32, character i32) void
```

#### `Glyph`

Holds one character drawn by a text operator.

```foundation
struct Glyph
```

Implements: `Cloner<Glyph>`.

Fields:

- `Element i32`

  Holds the position of the string in a TJ array, or 0.
- `Offset i32`

  Holds the byte offset of the code in its string.
- `Length i32`

  Holds how many bytes the code took in the string.
- `Code i32`

  Holds the character code.
- `Text String`

  Holds the text the code stands for.
- `Box Rect`

  Holds the box the glyph covers on the page.
- `Width f64`

  Holds the width in text space units.
- `Advance f64`

  Holds how far the next glyph starts, spacing included.
- `Space bool`

  Tells whether the glyph is a space.
- `OriginX f64`

  Holds the horizontal page position of its origin.
- `OriginY f64`

  Holds the vertical page position of its origin.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) Glyph
```

#### `HeaderFooter`

Describes headers, footers and Bates numbers to print on pages. Each
text may hold the fields <<page>>, <<pages>>, <<date>>, <<time>>,
<<bates>> and <<file>>.

```foundation
struct HeaderFooter
```

Fields:

- `TopLeft String`

  Holds the text at the top left.
- `TopCenter String`

  Holds the text at the top centre.
- `TopRight String`

  Holds the text at the top right.
- `BottomLeft String`

  Holds the text at the bottom left.
- `BottomCenter String`

  Holds the text at the bottom centre.
- `BottomRight String`

  Holds the text at the bottom right.
- `Family String`

  Holds the font pattern.
- `Size f64`

  Holds the font size.
- `Red f64`

  Holds the red part of the colour.
- `Green f64`

  Holds the green part of the colour.
- `Blue f64`

  Holds the blue part of the colour.
- `MarginX f64`

  Holds the distance from the left and right edges.
- `MarginY f64`

  Holds the distance from the top and bottom edges.
- `FirstPage i32`

  Holds the first page index.
- `LastPage i32`

  Holds the last page index, or -1 for the last page.
- `StartNumber i32`

  Holds the number the first page shows.
- `BatesPrefix String`

  Holds the text before a Bates number.
- `BatesSuffix String`

  Holds the text after a Bates number.
- `BatesDigits i32`

  Holds the digits a Bates number is padded to.
- `BatesStart i32`

  Holds the first Bates number.
- `FileName String`

  Holds the file name the <<file>> field shows.

#### `HiddenInfo`

Chooses which kinds of hidden information Sanitize removes.

```foundation
struct HiddenInfo
```

Fields:

- `Metadata bool`

  Selects the document information and XMP metadata.
- `JavaScript bool`

  Selects document and form scripts.
- `Attachments bool`

  Selects embedded files.
- `Comments bool`

  Selects comments and their popups.
- `HiddenLayers bool`

  Selects layers that are switched off.
- `HiddenText bool`

  Selects invisible text, such as an OCR layer.
- `FormActions bool`

  Selects actions that run, launch or submit something.
- `ExternalLinks bool`

  Selects links to web pages and other files.
- `PrivateData bool`

  Selects application data, thumbnails and templates.
- `Bookmarks bool`

  Selects bookmarks.

#### `ImageInfo`

Describes one image a page draws.

```foundation
struct ImageInfo
```

Implements: `Cloner<ImageInfo>`.

Fields:

- `Page i32`

  Holds the page index.
- `Item Item`

  Holds the content item that draws the image.
- `Name String`

  Holds the resource name of an image object, or empty for an inline
  image.
- `XObject i32`

  Holds the image object as found in the resources, or -1.
- `PixelWidth i32`

  Holds the width in pixels.
- `PixelHeight i32`

  Holds the height in pixels.
- `Filter String`

  Holds the last filter of the image data, such as DCTDecode.
- `DpiX f64`

  Holds the horizontal resolution on the page in dots per inch.
- `DpiY f64`

  Holds the vertical resolution on the page in dots per inch.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) ImageInfo
```

#### `Interpreter`

Runs the operators of a page and records what each one draws, where,
and with which font, so text can be read, found and changed.

```foundation
struct Interpreter
```

Fields:

- `Page i32`

  Holds the page index last read.
- `Items Vec<Item>`

  Holds what the page draws, in drawing order.

##### Methods

###### `Close`

Frees the font programs read for this page.

```foundation
fn Close(&self) void
```

###### `CommitForms`

Writes back the forms whose operators were changed.

```foundation
fn CommitForms(&self, &document Document) void
```

###### `ContentCount`

Counts the content streams: the page and the forms it draws.

```foundation
fn ContentCount(self) i32
```

###### `FontAt`

Returns a copy of a font the page uses.

```foundation
fn FontAt(self, index i32) FontInfo
```

###### `FontCount`

Counts the fonts read so far.

```foundation
fn FontCount(self) i32
```

###### `FontNamed`

Returns the font a resource name selects, reading it once.

```foundation
fn FontNamed(&self, &document Document, resources i32, name String, content i32) i32
```

###### `PageFont`

Returns the font a resource name selects in the page resources.

```foundation
fn PageFont(&self, &document Document, name String) i32
```

###### `PageText`

Returns the text of the page in reading order of its operators,
with line breaks and spaces where glyphs jump.

```foundation
fn PageText(self) String
```

###### `PutContent`

Gives back a content stream taken with TakeContent.

```foundation
fn PutContent(&self, index i32, $content ContentStream) void
```

###### `RunOperations`

Reads a list of operators with given resources as if they were a
page.

```foundation
fn RunOperations(&self, &document Document, $list Operations, resources i32) void
```

###### `RunPage`

Reads the content of a page.

```foundation
fn RunPage(&self, &document Document, index i32) void
```

###### `TakeContent`

Moves a content stream out to read or change it; PutContent must
give it back.

```foundation
fn TakeContent(&self, index i32) ContentStream
```

#### `Item`

Holds one thing a page draws: a run of text, an image, a filled or
stroked path, or a shading.

```foundation
struct Item
```

Implements: `Cloner<Item>`.

Fields:

- `Kind ItemKind`

  Holds what the item is.
- `Operation i32`

  Holds the operator that draws it.
- `Start i32`

  Holds the first operator of a path.
- `Content i32`

  Holds the content it lives in: 0 for the page, more for a form.
- `Box Rect`

  Holds the box it covers on the page.
- `XObject String`

  Holds the resource name of a drawn picture.
- `Font i32`

  Holds the font in the interpreter, or -1.
- `FontSize f64`

  Holds the font size of a text item.
- `RenderMode i32`

  Holds the text render mode; 3 is invisible.
- `Ctm Matrix`

  Holds the transformation matrix in effect.
- `TextMatrix Matrix`

  Holds the text matrix at the start of a text item.
- `CharSpacing f64`

  Holds the extra space after each character.
- `WordSpacing f64`

  Holds the extra space after each space.
- `HorizontalScale f64`

  Holds the horizontal scale in percent.
- `Rise f64`

  Holds the text rise.
- `Red f64`

  Holds the red part of the fill colour.
- `Green f64`

  Holds the green part of the fill colour.
- `Blue f64`

  Holds the blue part of the fill colour.
- `Block i32`

  Holds the text block the item belongs to, or -1.
- `Top i32`

  Holds the page operator that leads to it through forms.
- `Mcid i32`

  Holds the marked content id it sits in, or -1.
- `Artifact bool`

  Tells whether it sits in an artifact, such as a header.
- `Glyphs Vec<Glyph>`

  Holds the glyphs of a text item.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) Item
```

###### `Text`

Returns the text of a text item.

```foundation
fn Text(self) String
```

#### `JpegHeader`

Holds what the header of a JPEG file tells.

```foundation
struct JpegHeader
```

Fields:

- `Width i32`

  Holds the width in pixels.
- `Height i32`

  Holds the height in pixels.
- `Components i32`

  Holds 1 for grey, 3 for colour, 4 for CMYK.
- `Adobe bool`

  Tells whether an Adobe marker inverts CMYK values.

#### `Lexer`

Reads PDF tokens and values out of part of a byte run.

```foundation
struct Lexer
```

Fields:

- `Position i32`

  Holds the next byte to read.
- `End i32`

  Holds the byte after the last one to read.

##### Methods

###### `AtEnd`

Tells whether the whole part was read.

```foundation
fn AtEnd(self) bool
```

###### `Parse`

Reads one value into a set of values.

```foundation
fn Parse(&self, data Octets, &objects Objects) Result<i32, PdfError>
```

###### `PeekWord`

Reads the next bare word and goes back.

```foundation
fn PeekWord(&self, data Octets) String
```

###### `ReadHex`

Reads a hex string at its opening angle bracket.

```foundation
fn ReadHex(&self, data Octets) Octets
```

###### `ReadLiteral`

Reads a literal string at its opening parenthesis.

```foundation
fn ReadLiteral(&self, data Octets) Octets
```

###### `ReadName`

Reads a name after its slash, decoding #xx escapes.

```foundation
fn ReadName(&self, data Octets) String
```

###### `SkipSpace`

Skips white space and comments.

```foundation
fn SkipSpace(&self, data Octets) void
```

###### `Word`

Reads the next bare word.

```foundation
fn Word(&self, data Octets) String
```

#### `Matrix`

Holds a PDF transformation matrix [a b c d e f].

```foundation
struct Matrix
```

Fields:

- `A f64`

  Holds the horizontal scale part.
- `B f64`

  Holds the vertical shear part.
- `C f64`

  Holds the horizontal shear part.
- `D f64`

  Holds the vertical scale part.
- `E f64`

  Holds the horizontal move.
- `F f64`

  Holds the vertical move.

##### Methods

###### `ApplyRect`

Returns the bounds of a transformed rectangle.

```foundation
fn ApplyRect(self, left f64, bottom f64, right f64, top f64) Rect
```

###### `Inverse`

Returns the inverse, or the identity when there is none.

```foundation
fn Inverse(self) Matrix
```

###### `Multiply`

Returns this transformation followed by another.

```foundation
fn Multiply(self, other Matrix) Matrix
```

###### `ScaleX`

Returns how much the matrix stretches horizontally.

```foundation
fn ScaleX(self) f64
```

###### `ScaleY`

Returns how much the matrix stretches vertically.

```foundation
fn ScaleY(self) f64
```

###### `X`

Returns the horizontal position of a transformed point.

```foundation
fn X(self, x f64, y f64) f64
```

###### `Y`

Returns the vertical position of a transformed point.

```foundation
fn Y(self, x f64, y f64) f64
```

#### `Merger`

Builds one document out of several, one after the other, with an
optional bookmark for each.

```foundation
struct Merger
```

Fields:

- `Document Document`

  Holds the document being built.

##### Methods

###### `Add`

Appends every page of a document; an empty title adds no bookmark.

```foundation
fn Add(&self, &source Document, title String) void
```

###### `Finish`

Writes the bookmarks and returns the result.

```foundation
fn Finish(&self) void
```

#### `NewField`

Describes a field to create.

```foundation
struct NewField
```

Fields:

- `Page i32`

  Holds the page index.
- `Kind FieldType`

  Holds the kind of field.
- `Name String`

  Holds the name; radio buttons sharing a name form one group.
- `Box Rect`

  Holds the rectangle on the page.
- `Options Vec<String>`

  Holds the choices, or the on state of a check box or radio button.
- `Tooltip String`

  Holds the description shown as a tooltip.
- `Flags i32`

  Holds flags added to the ones the kind sets.

#### `NewText`

Holds where and how new text is drawn.

```foundation
struct NewText
```

Fields:

- `X f64`

  Holds the left edge of the first baseline.
- `Y f64`

  Holds the height of the first baseline.
- `Value String`

  Holds the text; line breaks start new lines.
- `Family String`

  Holds a font pattern such as "serif:bold".
- `Size f64`

  Holds the font size.
- `Red f64`

  Holds the red part of the colour, from 0 to 1.
- `Green f64`

  Holds the green part of the colour, from 0 to 1.
- `Blue f64`

  Holds the blue part of the colour, from 0 to 1.
- `Width f64`

  Holds the width to wrap at, or 0 to keep lines as given.

#### `Objects`

Holds PDF values in flat lists; a value is its position. Strings and
stream data live in one byte heap, names and keywords as texts, and
arrays and dictionaries as linked lists of their items.

```foundation
struct Objects
```

##### Methods

###### `Add`

Adds an item at the end of an array.

```foundation
fn Add(&self, list i32, value i32) void
```

###### `Array`

Makes an empty array.

```foundation
fn Array(&self) i32
```

###### `At`

Returns the item of an array at a position, or a null value.

```foundation
fn At(&self, value i32, position i32) i32
```

###### `Boolean`

Makes a boolean.

```foundation
fn Boolean(&self, value bool) i32
```

###### `BooleanOf`

Returns a boolean, or the fallback when the value is not one.

```foundation
fn BooleanOf(self, value i32, fallback bool) bool
```

###### `Clone`

Copies a value and everything inside it.

```foundation
fn Clone(&self, value i32) i32
```

###### `Count`

Counts the values ever made.

```foundation
fn Count(self) i32
```

###### `Data`

Copies out the bytes of a string or stream.

```foundation
fn Data(self, value i32) Octets
```

###### `DataAt`

Returns the byte at a position of a string or stream.

```foundation
fn DataAt(self, value i32, position i32) i32
```

###### `DataLength`

Counts the bytes of a string or stream.

```foundation
fn DataLength(self, value i32) i32
```

###### `Dictionary`

Makes an empty dictionary.

```foundation
fn Dictionary(&self) i32
```

###### `Get`

Returns the value of a dictionary entry, or -1 when it has none.

```foundation
fn Get(self, dictionary i32, key String) i32
```

###### `Has`

Tells whether a dictionary has an entry.

```foundation
fn Has(self, dictionary i32, key String) bool
```

###### `Integer`

Makes a whole number.

```foundation
fn Integer(&self, value i64) i32
```

###### `IntegerOf`

Returns a whole number, or the fallback when the value is not one.

```foundation
fn IntegerOf(self, value i32, fallback i32) i32
```

###### `Is`

Tells whether a value is of a kind.

```foundation
fn Is(self, value i32, kind Kind) bool
```

###### `IsDictionary`

Tells whether a value holds dictionary entries.

```foundation
fn IsDictionary(self, value i32) bool
```

###### `IsHex`

Tells whether a string is written in hex.

```foundation
fn IsHex(self, value i32) bool
```

###### `IsKeyword`

Tells whether a value is a keyword, and that keyword when wanted is
set.

```foundation
fn IsKeyword(self, value i32, wanted String) bool
```

###### `IsName`

Tells whether a value is a name, and that name when wanted is set.

```foundation
fn IsName(self, value i32, wanted String) bool
```

###### `IsNumber`

Tells whether a value is a number.

```foundation
fn IsNumber(self, value i32) bool
```

###### `Items`

Returns the items of an array in order.

```foundation
fn Items(self, value i32) Numbers
```

###### `Keys`

Returns the keys of a dictionary in written order.

```foundation
fn Keys(self, dictionary i32) Vec<String>
```

###### `Keyword`

Makes an operator or other bare keyword.

```foundation
fn Keyword(&self, value String) i32
```

###### `KindOf`

Returns what a value is.

```foundation
fn KindOf(self, value i32) Kind
```

###### `Len`

Counts the items of an array or the entries of a dictionary.

```foundation
fn Len(self, value i32) i32
```

###### `Name`

Makes a name, written without its slash.

```foundation
fn Name(&self, value String) i32
```

###### `Names`

Makes an array of names.

```foundation
fn Names(&self, values Vec<String>) i32
```

###### `Null`

Makes a null value.

```foundation
fn Null(&self) i32
```

###### `Number`

Makes a whole number when the value has no fraction, else a real.

```foundation
fn Number(&self, value f64) i32
```

###### `NumberOf`

Returns a number, or the fallback when the value is not one.

```foundation
fn NumberOf(self, value i32, fallback f64) f64
```

###### `Numbers`

Makes an array of numbers.

```foundation
fn Numbers(&self, values Numbers) i32
```

###### `Real`

Makes a real number.

```foundation
fn Real(&self, value f64) i32
```

###### `Reference`

Makes a reference to an indirect object.

```foundation
fn Reference(&self, number i32, generation i32) i32
```

###### `ReferenceGeneration`

Returns the generation of a reference.

```foundation
fn ReferenceGeneration(self, value i32) i32
```

###### `ReferenceNumber`

Returns the object number of a reference.

```foundation
fn ReferenceNumber(self, value i32) i32
```

###### `Remove`

Removes a dictionary entry.

```foundation
fn Remove(&self, dictionary i32, key String) void
```

###### `Retarget`

Points every reference to an object listed in table at the object
number the table gives for it; a table entry of 0 keeps the
reference. Returns how many references changed.

```foundation
fn Retarget(&self, table Numbers) i32
```

###### `Set`

Sets a dictionary entry, keeping its place when it exists.

```foundation
fn Set(&self, dictionary i32, key String, value i32) void
```

###### `SetData`

Replaces the data of a stream or string.

```foundation
fn SetData(&self, value i32, source Octets) void
```

###### `Stream`

Makes a stream with a dictionary, which it takes, and data.

```foundation
fn Stream(&self, dictionary i32, source Octets, from i32, amount i32) i32
```

###### `String`

Makes a string out of part of a byte run; hex says how to write it.

```foundation
fn String(&self, source Octets, from i32, amount i32, hex bool) i32
```

###### `Text`

Makes a string holding a text: plain bytes when it is ASCII, else
UTF-16BE with a byte order mark.

```foundation
fn Text(&self, value String) i32
```

###### `TextOf`

Returns the text of a name or string, decoding PDF text strings.

```foundation
fn TextOf(self, value i32) String
```

###### `ToText`

Returns a value written in PDF syntax.

```foundation
fn ToText(self, value i32) String
```

###### `WordOf`

Returns the name or keyword of a value, or an empty text.

```foundation
fn WordOf(self, value i32) String
```

###### `Write`

Writes a value in PDF syntax; a stream writes its dictionary only.

```foundation
fn Write(self, value i32, &out Octets) void
```

#### `OcrWord`

Holds a word read from a scanned page and where it is on the page.

```foundation
struct OcrWord
```

Implements: `Cloner<OcrWord>`.

Fields:

- `Text String`

  Holds the text.
- `Box Rect`

  Holds the box on the page.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) OcrWord
```

#### `Operations`

Holds the operators of a content stream. Operands live in Objects; an
operator is its position, and inline image data sits in one byte run.

```foundation
struct Operations
```

Fields:

- `Objects Objects`

  Holds the values the operands point to.

##### Methods

###### `Add`

Adds an operator with its operands.

```foundation
fn Add(&self, name String, operands Numbers) i32
```

###### `AddInline`

Adds an inline image with its dictionary and data.

```foundation
fn AddInline(&self, dictionary i32, data Octets, from i32, amount i32) i32
```

###### `Count`

Counts the operands of an operator.

```foundation
fn Count(self, index i32) i32
```

###### `InlineData`

Returns the data of an inline image operator.

```foundation
fn InlineData(self, index i32) Octets
```

###### `Insert`

Inserts an operator before the one at a position.

```foundation
fn Insert(&self, at i32, name String, operands Numbers) void
```

###### `Len`

Counts the operators.

```foundation
fn Len(self) i32
```

###### `Name`

Returns the name of an operator, such as Tj.

```foundation
fn Name(self, index i32) String
```

###### `Number`

Returns an operand as a number, or 0.

```foundation
fn Number(self, index i32, position i32) f64
```

###### `Operand`

Returns an operand, or -1 when there is none at that position.

```foundation
fn Operand(self, index i32, position i32) i32
```

###### `RemoveAt`

Removes the operator at a position.

```foundation
fn RemoveAt(&self, index i32) void
```

###### `Replace`

Replaces an operator and its operands, keeping its place.

```foundation
fn Replace(&self, index i32, name String, operands Numbers) void
```

###### `Serialize`

Writes every operator, skipping those marked in skipped.

```foundation
fn Serialize(self, skipped Numbers) Octets
```

###### `WriteOperation`

Writes one operator in content stream syntax.

```foundation
fn WriteOperation(self, index i32, &out Octets) void
```

#### `OptimizeOptions`

Holds the choices for making a document smaller.

```foundation
struct OptimizeOptions
```

Fields:

- `ColorDpi i32`

  Holds the resolution colour images are brought down to.
- `JpegQuality i32`

  Holds the JPEG quality of images brought down, from 1 to 100.
- `Downsample bool`

  Tells whether images above the resolution are brought down.
- `Deduplicate bool`

  Tells whether identical streams are stored once.
- `Compress bool`

  Tells whether streams are compressed.
- `ObjectStreams bool`

  Tells whether small objects are packed into object streams.
- `RemoveMetadata bool`

  Tells whether document information and XMP metadata are removed.
- `RemoveThumbnails bool`

  Tells whether page thumbnails are removed.
- `RecompressLzw bool`

  Tells whether LZW streams are compressed again with Flate.

#### `OptimizeReport`

Tells what an optimization did.

```foundation
struct OptimizeReport
```

Fields:

- `Before i32`

  Holds the size in bytes before.
- `After i32`

  Holds the size in bytes after.
- `ImagesResampled i32`

  Counts the images brought down to a lower resolution.
- `DuplicatesMerged i32`

  Counts the duplicate streams merged.
- `StreamsCompressed i32`

  Counts the streams compressed again.

#### `Optimized`

Holds a smaller copy of a document and what was done to get it.

```foundation
struct Optimized
```

Fields:

- `Data Octets`

  Holds the saved document.
- `Report OptimizeReport`

  Tells what was done.

#### `OutlineItem`

Holds one bookmark. A list of bookmarks is kept in reading order, each
with its depth: an item is the child of the closest earlier item one
level up.

```foundation
struct OutlineItem
```

Implements: `Cloner<OutlineItem>`.

Fields:

- `Title String`

  Holds the title.
- `Page i32`

  Holds the page index, or -1 when the bookmark goes elsewhere.
- `Top f64`

  Holds the height to scroll to on the page, or -1.
- `Uri String`

  Holds the link or file a bookmark opens instead of a page.
- `Depth i32`

  Holds the level, 0 for the top.
- `Open bool`

  Tells whether its children show when the file opens.
- `Bold bool`

  Tells whether the title is bold.
- `Italic bool`

  Tells whether the title is italic.
- `HasColor bool`

  Tells whether the title has a colour.
- `Red f64`

  Holds the red part of the colour.
- `Green f64`

  Holds the green part of the colour.
- `Blue f64`

  Holds the blue part of the colour.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) OutlineItem
```

#### `OutlineSplit`

Holds the parts of a split by bookmarks: page ranges and titles.

```foundation
struct OutlineSplit
```

Fields:

- `Ranges Numbers`

  Holds first and last page index pairs.
- `Titles Vec<String>`

  Holds the title of each range.

#### `PageWords`

Holds the words of one page in reading order.

```foundation
struct PageWords
```

Implements: `Cloner<PageWords>`.

Fields:

- `Words Vec<Word>`

  Holds the words.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) PageWords
```

#### `PdfError`

Holds why reading or writing a PDF failed.

```foundation
struct PdfError
```

Fields:

- `Kind Failure`

  Holds what went wrong.
- `Message String`

  Holds a description for logs.

#### `PreparedSignature`

Holds a document saved with room for a signature, waiting for the
signature bytes.

```foundation
struct PreparedSignature
```

Fields:

- `Data Octets`

  Holds the whole file.
- `ByteRange Numbers`

  Holds the four byte range numbers: two runs that leave out the
  signature.
- `ContentsOffset i32`

  Holds where the hexadecimal signature starts.
- `ContentsLength i32`

  Holds how many hexadecimal digits fit.

##### Methods

###### `Finish`

Writes the signature into its place and returns the signed file.

```foundation
fn Finish(&self, signature Octets) Result<Octets, PdfError>
```

###### `SignedBytes`

Returns the bytes the signature must cover.

```foundation
fn SignedBytes(self) Octets
```

#### `Recipients`

Holds the recipient envelopes of a certificate-encrypted document, one
after the other in one run.

```foundation
struct Recipients
```

Fields:

- `Data Octets`

  Holds every envelope, one after the other.
- `Lengths Numbers`

  Holds the length of each envelope.

##### Methods

###### `Add`

Adds an envelope.

```foundation
fn Add(&self, envelope Octets) void
```

###### `At`

Copies out one envelope.

```foundation
fn At(self, index i32) Octets
```

###### `Len`

Counts the envelopes.

```foundation
fn Len(self) i32
```

#### `Rect`

Holds a rectangle by its lower left and upper right corners.

```foundation
struct Rect
```

Implements: `Cloner<Rect>`.

Fields:

- `Left f64`

  Holds the left edge.
- `Bottom f64`

  Holds the bottom edge.
- `Right f64`

  Holds the right edge.
- `Top f64`

  Holds the top edge.

##### Methods

###### `Add`

Grows the rectangle to hold a point.

```foundation
fn Add(&self, x f64, y f64) void
```

###### `CenterInside`

Tells whether the centre of this rectangle is inside another.

```foundation
fn CenterInside(self, other Rect) bool
```

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) Rect
```

###### `Contains`

Tells whether a point is inside.

```foundation
fn Contains(self, x f64, y f64) bool
```

###### `Height`

Returns the height.

```foundation
fn Height(self) f64
```

###### `Intersects`

Tells whether two rectangles overlap.

```foundation
fn Intersects(self, other Rect) bool
```

###### `IsEmpty`

Tells whether the rectangle holds no point.

```foundation
fn IsEmpty(self) bool
```

###### `Numbers`

Returns the corners as left, bottom, right and top.

```foundation
fn Numbers(self) Numbers
```

###### `OverlapRatio`

Returns the share of this rectangle that another covers.

```foundation
fn OverlapRatio(self, other Rect) f64
```

###### `Union`

Grows the rectangle to hold another.

```foundation
fn Union(&self, other Rect) void
```

###### `Width`

Returns the width.

```foundation
fn Width(self) f64
```

#### `RedactionReport`

Tells what a redaction removed and whether anything is still visible
under the redacted areas.

```foundation
struct RedactionReport
```

Implements: `Cloner<RedactionReport>`.

Fields:

- `GlyphsRemoved i32`

  Holds how many characters were removed.
- `ImagesRemoved i32`

  Holds how many pictures were removed whole.
- `ImagesCleaned i32`

  Holds how many pictures were kept with the area painted black.
- `PathsRemoved i32`

  Holds how many drawn shapes were removed.
- `AnnotationsRemoved i32`

  Holds how many annotations were removed.
- `Verified bool`

  Tells whether a second reading found nothing left in the areas.
- `Leftovers Vec<String>`

  Describes what is still visible in the areas.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) RedactionReport
```

#### `SanitizeReport`

Counts what was found or removed, by kind.

```foundation
struct SanitizeReport
```

Fields:

- `Metadata i32`

  Counts metadata entries.
- `Scripts i32`

  Counts scripts.
- `Attachments i32`

  Counts embedded files.
- `Comments i32`

  Counts comments.
- `Layers i32`

  Counts hidden layers.
- `HiddenText i32`

  Counts runs of invisible text.
- `Actions i32`

  Counts actions.
- `Links i32`

  Counts external links.
- `PrivateData i32`

  Counts pieces of private data.
- `Bookmarks i32`

  Counts bookmarks.

##### Methods

###### `Total`

Adds every count up.

```foundation
fn Total(self) i32
```

#### `SaveOptions`

Holds the choices for saving a document.

```foundation
struct SaveOptions
```

Fields:

- `Mode SaveMode`

  Holds how the file is written.
- `CompressStreams bool`

  Tells whether plain streams get compressed.
- `GarbageCollect bool`

  Tells whether unreachable objects are dropped.
- `KeepEncryption bool`

  Tells whether an encrypted file stays encrypted.
- `RemoveSecurity bool`

  Tells whether encryption is removed.
- `NewSecurity Security`

  Holds the handler a full save encrypts with when Encrypt is set.
- `Encrypt bool`

  Tells whether a full save encrypts with NewSecurity.
- `Version String`

  Holds the PDF version to write, or empty for the document's own.
- `DeflateLevel i32`

  Holds the compression level, 1 to 9.

#### `ScanOptions`

Chooses how CleanScannedPage improves a scanned page.

```foundation
struct ScanOptions
```

Fields:

- `Deskew bool`

  Tells whether the page is turned straight.
- `Whiten bool`

  Tells whether the paper is made white.
- `RemoveBorders bool`

  Tells whether dark borders left by the scanner are removed.
- `JpegQuality i32`

  Holds the JPEG quality the cleaned image is stored with.

#### `Script`

Runs the small part of JavaScript that form scripts use: if and else,
variables, event.value and event.rc, getField, arithmetic, comparison,
logic, Math and number conversions.

```foundation
struct Script
```

Fields:

- `EventValue ScriptValue`

  Holds event.value as the script left it.
- `EventRc ScriptValue`

  Holds event.rc as the script left it.

##### Methods

###### `Run`

Runs the whole script; returns false when it used something not
handled or ran too long.

```foundation
fn Run(&self) bool
```

#### `ScriptDate`

Holds a calendar date.

```foundation
struct ScriptDate
```

Fields:

- `Year i32`

  Holds the year.
- `Month i32`

  Holds the month, from 1 to 12.
- `Day i32`

  Holds the day of the month.

#### `ScriptValue`

Holds a value the form script language works with: a number or a text.

```foundation
struct ScriptValue
```

Implements: `Cloner<ScriptValue>`.

Fields:

- `IsText bool`

  Tells whether the value is a text.
- `Number f64`

  Holds the number, or the number the text reads as.
- `Text String`

  Holds the text, or the number written out.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) ScriptValue
```

###### `Display`

Returns the value as a person reads it: whole numbers without a
decimal point.

```foundation
fn Display(self) String
```

###### `ToNumber`

Returns the value as a number; texts that are no number give 0.

```foundation
fn ToNumber(self) f64
```

###### `Truthy`

Tells whether the value counts as true.

```foundation
fn Truthy(self) bool
```

#### `Security`

Holds the keys and rules of an encrypted document.

```foundation
struct Security
```

Fields:

- `Revision i32`

  Holds the revision of the standard handler.
- `Version i32`

  Holds the version of the encryption algorithm.
- `KeyLength i32`

  Holds the key length in bytes.
- `Permissions i32`

  Holds the permission bits.
- `EncryptMetadata bool`

  Tells whether the metadata stream is encrypted too.
- `OwnerAccess bool`

  Tells whether the owner password opened the document.
- `PublicKey bool`

  Tells whether the document is encrypted for certificates.
- `StreamMethod CryptMethod`

  Holds the method streams use.
- `StringMethod CryptMethod`

  Holds the method strings use.
- `Recipients Recipients`

  Holds the certificate envelopes.

##### Methods

###### `Authenticate`

Checks a password, as owner first, and keeps the file key.

```foundation
fn Authenticate(&self, password String) bool
```

###### `Copy`

Returns an independent copy of the handler.

```foundation
fn Copy(self) Security
```

###### `Decrypt`

Decrypts a string or stream of an object.

```foundation
fn Decrypt(self, data Octets, number i32, generation i32, text bool) Octets
```

###### `Encrypt`

Encrypts a string or stream of an object.

```foundation
fn Encrypt(self, data Octets, number i32, generation i32, text bool) Octets
```

###### `SetFirstId`

Replaces the first file identifier the keys are bound to.

```foundation
fn SetFirstId(&self, id Octets) void
```

###### `ToDictionary`

Writes the encryption dictionary.

```foundation
fn ToDictionary(self, &objects Objects) i32
```

#### `SignatureInfo`

Holds what a signature in a document says.

```foundation
struct SignatureInfo
```

Implements: `Cloner<SignatureInfo>`.

Fields:

- `Field String`

  Holds the name of the signature field.
- `Signer String`

  Holds the name of the signer.
- `Reason String`

  Holds the reason for signing.
- `Location String`

  Holds where the document was signed.
- `Date String`

  Holds the signing date as the PDF writes it.
- `SubFilter String`

  Holds the signature format.
- `ByteRange Numbers`

  Holds the four byte range numbers.
- `Contents Octets`

  Holds the signature bytes without trailing padding.
- `CoversWholeFile bool`

  Tells whether the signature covers the file up to its end.
- `RevisionEnd i64`

  Holds where the signed revision ends.
- `IsTimestamp bool`

  Tells whether this is a document time stamp.
- `Page i32`

  Holds the page of the signature widget, or -1.
- `Box Rect`

  Holds the rectangle of the signature widget.
- `Certification bool`

  Tells whether this signature certifies the document.
- `DocMdp i32`

  Holds the DocMDP permission level of a certification.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) SignatureInfo
```

#### `SignatureRequest`

Describes a signature to add to a document.

```foundation
struct SignatureRequest
```

Fields:

- `FieldName String`

  Holds the name of the signature field to sign or make.
- `Page i32`

  Holds the page of a new field, or -1 for the first page.
- `Box Rect`

  Holds the rectangle of a new field; an empty one makes it invisible.
- `Signer String`

  Holds the name of the signer.
- `Reason String`

  Holds the reason for signing.
- `Location String`

  Holds where the document was signed.
- `Contact String`

  Holds how to reach the signer.
- `SubFilter String`

  Holds the signature format, such as ETSI.CAdES.detached.
- `Reserve i32`

  Holds how many bytes are kept for the signature.
- `TimestampOnly bool`

  Tells whether this is a document time stamp rather than a signature.
- `AppearanceLines Vec<String>`

  Holds the lines of text the visible signature shows.
- `HasPicture bool`

  Tells whether Picture holds a picture for the visible signature.
- `Picture Raster`

  Holds a picture shown on the left of the visible signature.
- `CertifyPermissions i32`

  Holds the DocMDP permission level of a certification, or 0.

#### `TagNode`

Holds one element of a document's structure tree.

```foundation
struct TagNode
```

Implements: `Cloner<TagNode>`.

Fields:

- `Reference i32`

  Holds the reference to the element.
- `Dictionary i32`

  Holds the element dictionary.
- `Role String`

  Holds the structure type, such as P, H1 or Figure.
- `Page i32`

  Holds the page it sits on, or -1.
- `Text String`

  Holds the text it marks.
- `Alt String`

  Holds its alternate text.
- `Depth i32`

  Holds how deep it sits in the tree.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) TagNode
```

#### `Target`

Holds where a destination or action leads.

```foundation
struct Target
```

Fields:

- `Page i32`

  Holds the page index, or -1.
- `Top f64`

  Holds the height on the page, or -1.
- `Uri String`

  Holds a link or file, or nothing.

#### `TextBlock`

Holds lines of text that read as one paragraph.

```foundation
struct TextBlock
```

Implements: `Cloner<TextBlock>`.

Fields:

- `Page i32`

  Holds the page index.
- `Box Rect`

  Holds the area the lines cover.
- `Lines Vec<TextLine>`

  Holds the lines from top to bottom.
- `Size f64`

  Holds the font size on the page.
- `LineHeight f64`

  Holds the distance between baselines.
- `Font i32`

  Holds the font of the first item in the interpreter, or -1.
- `Red f64`

  Holds the red part of the fill colour, from 0 to 1.
- `Green f64`

  Holds the green part of the fill colour, from 0 to 1.
- `Blue f64`

  Holds the blue part of the fill colour, from 0 to 1.
- `InForm bool`

  Tells whether some of the text is drawn by a form.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) TextBlock
```

###### `Items`

Returns copies of every item of every line.

```foundation
fn Items(self) Vec<Item>
```

###### `Text`

Returns the lines joined by line breaks.

```foundation
fn Text(self) String
```

#### `TextLine`

Holds the text items that sit on one baseline next to each other.

```foundation
struct TextLine
```

Implements: `Cloner<TextLine>`.

Fields:

- `Items Vec<Item>`

  Holds the items in drawing order.
- `Box Rect`

  Holds the area the items cover.
- `Baseline f64`

  Holds the height of the baseline.
- `Size f64`

  Holds the largest text height on the line.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) TextLine
```

###### `Text`

Returns the text, with a space where glyphs leave a wide gap.

```foundation
fn Text(self) String
```

#### `Watermark`

Describes a text or picture laid across pages.

```foundation
struct Watermark
```

Fields:

- `Text String`

  Holds the text, used when no picture is set.
- `ImagePath String`

  Holds the path of a JPEG or PNG picture, or nothing.
- `Family String`

  Holds the font pattern.
- `Size f64`

  Holds the font size.
- `Red f64`

  Holds the red part of the colour.
- `Green f64`

  Holds the green part of the colour.
- `Blue f64`

  Holds the blue part of the colour.
- `Opacity f64`

  Holds the opacity, from 0 to 1.
- `Rotation f64`

  Holds the angle in degrees.
- `Scale f64`

  Holds the picture width as a share of the page width.
- `Behind bool`

  Tells whether it goes under the page content.
- `FirstPage i32`

  Holds the first page index.
- `LastPage i32`

  Holds the last page index, or -1 for the last page.

#### `Word`

Holds a word of a page and where it is.

```foundation
struct Word
```

Implements: `Cloner<Word>`.

Fields:

- `Text String`

  Holds the text.
- `Box Rect`

  Holds the box it covers on the page.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) Word
```

### Enums

#### `ChangeKind`

Tells what changed between two documents.

```foundation
enum ChangeKind
```

Variants:

- `Inserted`

  Means words were added.
- `Deleted`

  Means words were removed.
- `Replaced`

  Means words were replaced by others.
- `PageAdded`

  Means a page was added.
- `PageRemoved`

  Means a page was removed.

#### `CryptMethod`

Says how a security handler encrypts strings or streams.

```foundation
enum CryptMethod
```

Variants:

- `Plain`

  Leaves data as it is.
- `Rc4`

  Uses RC4.
- `AesV2`

  Uses AES with a 128 bit key.
- `AesV3`

  Uses AES with a 256 bit key.

#### `Failure`

Says why reading a PDF failed.

```foundation
enum Failure
```

Variants:

- `Malformed`

  Means the file breaks the PDF syntax.
- `Unsupported`

  Means the file uses something not handled.
- `Password`

  Means the file needs a password.
- `Failed`

  Means an operation could not be done.

#### `FieldType`

Tells what kind of form field a field is.

```foundation
enum FieldType
```

Variants:

- `Text`

  Takes typed text.
- `Checkbox`

  Is ticked or not.
- `Radio`

  Picks one choice out of a group.
- `Pushbutton`

  Runs an action and holds no value.
- `Combo`

  Picks one choice from a drop-down.
- `List`

  Picks one or more choices from a list.
- `Signature`

  Holds a digital signature.
- `Unknown`

  Is of a kind this module does not know.

#### `ItemKind`

Lists what a content item draws.

```foundation
enum ItemKind
```

Variants:

- `Text`

  Is a run of text one operator shows.
- `Image`

  Is a picture.
- `Path`

  Is a filled or stroked path.
- `Shading`

  Is a shading painted over an area.

#### `Kind`

Says what a PDF value is.

```foundation
enum Kind
```

Variants:

- `Null`

  Is the null object.
- `Boolean`

  Is true or false.
- `Integer`

  Is a whole number.
- `Real`

  Is a number with decimals.
- `Text`

  Is a string.
- `Name`

  Is a name, such as /Type.
- `Array`

  Is an array.
- `Dictionary`

  Is a dictionary.
- `Stream`

  Is a dictionary with data.
- `Reference`

  Is a reference to a numbered object.
- `Keyword`

  Is a bare keyword, such as a content operator.

#### `SaveMode`

Says how a document is written.

```foundation
enum SaveMode
```

Variants:

- `Full`

  Writes every object again with a new cross-reference table.
- `Incremental`

  Appends the changed objects after the original bytes.
- `Compact`

  Writes again with small objects packed into object streams.

#### `Severity`

Tells how much a compliance issue matters.

```foundation
enum Severity
```

Variants:

- `Error`

  Breaks conformance.
- `Warning`

  May cause trouble in some workflows.
- `Information`

  Is only worth knowing.

#### `ShapeKind`

Lists the kinds of shape an annotation can draw.

```foundation
enum ShapeKind
```

Variants:

- `Rectangle`

  Draws a rectangle.
- `Ellipse`

  Draws an ellipse.
- `Line`

  Draws a straight line.
- `Arrow`

  Draws a line with an arrow head at its end.
- `Polygon`

  Draws a closed shape through points.
- `Polyline`

  Draws an open line through points.
- `Cloud`

  Draws a closed shape with a cloudy border.

### Functions

#### `AcroForm`

Returns the form dictionary, or -1 when the document has no form.

```foundation
fn AcroForm(&document Document) i32
```

#### `AddAnnotation`

Adds an annotation to a page and returns a reference to it.

```foundation
fn AddAnnotation(&document Document, page i32, annotation i32) i32
```

#### `AddAttachment`

Adds a file to the attachment list, numbering the name when it is
taken.

```foundation
fn AddAttachment(&document Document, filename String, data Octets, description String) void
```

#### `AddFileAttachment`

Attaches a file to a page behind a pushpin icon.

```foundation
fn AddFileAttachment(&document Document, page i32, x f64, y f64, filename String, data Octets, author String, description String) i32
```

#### `AddFreeText`

Places text in a box on the page.

```foundation
fn AddFreeText(&document Document, page i32, box Rect, value String, size f64, color Numbers, author String) i32
```

#### `AddImage`

Draws an image object in a box on a page and returns its resource name.

```foundation
fn AddImage(&document Document, page i32, image i32, box Rect) String
```

#### `AddImageStamp`

Places an image, such as a drawn signature, as a stamp.

```foundation
fn AddImageStamp(&document Document, page i32, box Rect, image i32, author String, contents String) i32
```

#### `AddInk`

Draws freehand strokes. Points hold every stroke one after the other;
lengths hold how many numbers each stroke takes.

```foundation
fn AddInk(&document Document, page i32, points Numbers, lengths Numbers, color Numbers, width f64, opacity f64, author String) i32
```

#### `AddLink`

Adds a link over a box to a web address, a file, or a page.

```foundation
fn AddLink(&document Document, page i32, box Rect, uri String, targetPage i32, targetTop f64, file String) i32
```

#### `AddMarkup`

Marks text lines with a highlight, underline, strike out or squiggle.
Lines hold left, bottom, right and top for each line.

```foundation
fn AddMarkup(&document Document, page i32, subtype String, lines Numbers, color Numbers, opacity f64, author String, contents String) i32
```

#### `AddNote`

Adds a sticky note with its top left corner at a point.

```foundation
fn AddNote(&document Document, page i32, x f64, y f64, value String, color Numbers, author String) i32
```

#### `AddReply`

Adds a reply to an annotation.

```foundation
fn AddReply(&document Document, page i32, parent i32, value String, author String) i32
```

#### `AddShape`

Draws a shape annotation through the given points: two corners for
rectangles and ellipses, two ends for lines, vertices otherwise. An
empty fill leaves the shape open.

```foundation
fn AddShape(&document Document, page i32, kind ShapeKind, points Numbers, color Numbers, fill Numbers, width f64, opacity f64, author String, contents String) i32
```

#### `AddSrgbIntent`

Adds an sRGB output intent of a subtype, such as GTS_PDFA1.

```foundation
fn AddSrgbIntent(&document Document, subtype String) void
```

#### `AddStamp`

Adds a rubber stamp with a label in a rounded frame.

```foundation
fn AddStamp(&document Document, page i32, box Rect, label String, color Numbers, author String) i32
```

#### `AddText`

Draws new text on a page with an embedded installed font.

```foundation
fn AddText(&document Document, page i32, added NewText) EditResult
```

#### `AddTextLayer`

Lays invisible text over a scanned page so it can be searched and
copied, each word stretched over its box. Returns how many words were
added.

```foundation
fn AddTextLayer(&document Document, page i32, words Vec<OcrWord>) i32
```

#### `AesDecrypt`

Decrypts with AES in CBC mode; unpad removes valid PKCS#7 padding.

```foundation
fn AesDecrypt(key Octets, iv Octets, data Octets, unpad bool) Octets
```

#### `AesEncrypt`

Encrypts with AES in CBC mode; pad adds PKCS#7 padding.

```foundation
fn AesEncrypt(key Octets, iv Octets, data Octets, pad bool) Octets
```

#### `AllHiddenInfo`

Selects every kind of hidden information except bookmarks.

```foundation
fn AllHiddenInfo() HiddenInfo
```

#### `Appearance`

Makes an appearance dictionary whose normal look is a form drawing the
given content in a box.

```foundation
fn Appearance(&document Document, box Rect, content String, resources i32) i32
```

#### `ApplyHeaderFooter`

Prints headers and footers on a range of pages and returns how many
pages got one.

```foundation
fn ApplyHeaderFooter(&document Document, settings HeaderFooter) i32
```

#### `ApplyMarkedRedactions`

Applies every Redact annotation in a document and returns one report
per page that had any.

```foundation
fn ApplyMarkedRedactions(&document Document) Vec<RedactionReport>
```

#### `ApplyWatermark`

Lays a watermark across a range of pages and returns how many pages
got one.

```foundation
fn ApplyWatermark(&document Document, mark Watermark) Result<i32, PdfError>
```

#### `ApplyXfaToAcroForm`

Copies the XFA values into the matching AcroForm fields and returns
how many were filled.

```foundation
fn ApplyXfaToAcroForm(&document Document) i32
```

#### `Ascii85`

Decodes ASCII85Decode data.

```foundation
fn Ascii85(data Octets) Octets
```

#### `AsciiHex`

Decodes ASCIIHexDecode data.

```foundation
fn AsciiHex(data Octets) Octets
```

#### `AttachmentData`

Returns the bytes of an attached file.

```foundation
fn AttachmentData(&document Document, info AttachmentInfo) Octets
```

#### `AutoTag`

Tags a document for accessibility: builds a structure tree with
headings, paragraphs and figures from the page layout, marks headers
and footers repeated across pages as artifacts, and sets the language
and title. Returns how many structure elements it made.

```foundation
fn AutoTag(&document Document, language String, title String) i32
```

#### `BlankFont`

Makes a font that knows no codes, widths or program yet.

```foundation
fn BlankFont(name String) FontInfo
```

#### `BlocksFrom`

Groups the text a page draws into paragraphs.

```foundation
fn BlocksFrom(interpreter Interpreter, page i32) Vec<TextBlock>
```

#### `CheckPdfa`

Lists how a document breaks a PDF/A level such as 1b, 2b, 2u or 3b.

```foundation
fn CheckPdfa(&document Document, level String) Vec<ComplianceIssue>
```

#### `CheckPdfua`

Lists how a document breaks PDF/UA-1.

```foundation
fn CheckPdfua(&document Document) Vec<ComplianceIssue>
```

#### `CheckPdfx`

Lists how a document breaks a PDF/X version such as 1a, 3 or 4.

```foundation
fn CheckPdfx(&document Document, version String) Vec<ComplianceIssue>
```

#### `CleanScannedPage`

Straightens, cleans and whitens the scan on a page and stores it again
as JPEG. Returns the angle the page was turned by.

```foundation
fn CleanScannedPage(&document Document, page i32, options ScanOptions) Result<f64, PdfError>
```

#### `CmykProfilePath`

Returns the path of a CMYK output profile installed on the system,
preferring a FOGRA39 or coated one, or nothing when there is none.

```foundation
fn CmykProfilePath() String
```

#### `CollectNumberTree`

Collects the keys and values of a number tree.

```foundation
fn CollectNumberTree(&document Document, node i32, &out Numbers, depth i32) void
```

#### `ColorFromHex`

Reads a #rrggbb colour, falling back to red.

```foundation
fn ColorFromHex(hex String) Numbers
```

#### `CommitEdits`

Writes the page content and every changed form back to the document.

```foundation
fn CommitEdits(&document Document, &interpreter Interpreter) void
```

#### `CompareDocuments`

Compares the text of two documents page by page: pages are paired by
how many words they share, then the words of each pair are compared.

```foundation
fn CompareDocuments(&a Document, &b Document) CompareResult
```

#### `ConvertPdfa`

Converts a document to a PDF/A level: embeds missing fonts, removes
scripts and forbidden content, adds an output intent and metadata.
Returns what still breaks the level and how to save the result.

```foundation
fn ConvertPdfa(&document Document, level String) Conversion
```

#### `ConvertPdfx`

Converts a document to a PDF/X version: embeds fonts, sets trim boxes,
turns RGB into CMYK for PDF/X-1a and declares the output intent.
Returns what still breaks the version and how to save the result.

```foundation
fn ConvertPdfx(&document Document, version String) Conversion
```

#### `CreateField`

Adds a field with one widget on a page and draws it.

```foundation
fn CreateField(&document Document, request NewField) FieldInfo
```

#### `CropPages`

Trims the margins off the crop box of pages.

```foundation
fn CropPages(&document Document, indices Numbers, left f64, bottom f64, right f64, top f64) void
```

#### `CurrentState`

Returns the latest review state set on an annotation.

```foundation
fn CurrentState(all Vec<AnnotationInfo>, target AnnotationInfo) String
```

#### `DateNow`

Returns the current local time as a PDF date.

```foundation
fn DateNow() String
```

#### `Decode`

Applies the filters of a stream to its data; with stopAtImage an image
codec ends decoding and returns the data it would take.

```foundation
fn Decode(&objects Objects, data Octets, filter i32, parameters i32, stopAtImage bool) Result<Octets, PdfError>
```

#### `DecodeImage`

Decodes an image object to RGB pixels, or nothing when its format is
not handled.

```foundation
fn DecodeImage(&document Document, value i32) Option<Raster>
```

#### `DecodeText`

Decodes PDF string bytes into a text: UTF-16BE or UTF-8 with a byte
order mark, otherwise PDFDocEncoding.

```foundation
fn DecodeText(data Octets) String
```

#### `Deduplicate`

Stores identical streams once and points every reference at the copy
kept. Returns how many streams were merged.

```foundation
fn Deduplicate(&document Document) i32
```

#### `Deflate`

Compresses data as a zlib stream at a level from 0 to 9.

```foundation
fn Deflate(data Octets, level i32) Result<Octets, PdfError>
```

#### `DeleteBlock`

Removes the text of a paragraph.

```foundation
fn DeleteBlock(&document Document, page i32, block TextBlock) void
```

#### `DeleteImage`

Removes an image from a page.

```foundation
fn DeleteImage(&document Document, page i32, info ImageInfo) bool
```

#### `DeletePages`

Removes pages, and the bookmarks that led to them.

```foundation
fn DeletePages(&document Document, indices Numbers) void
```

#### `DestinationTarget`

Returns the page and height a destination leads to.

```foundation
fn DestinationTarget(&document Document, destination i32) Target
```

#### `DetectFields`

Finds lines, boxes and squares on a page that look like empty form
fields and names each one after the label next to it.

```foundation
fn DetectFields(&document Document, page i32) Vec<DetectedField>
```

#### `DiffWords`

Finds the words that differ between two pages with a longest common
subsequence and adds them to result.

```foundation
fn DiffWords(a Vec<Word>, b Vec<Word>, pageA i32, pageB i32, &result CompareResult) void
```

#### `Digest`

Returns the digest of some bytes.

```foundation
fn Digest(kind ChecksumType, data Octets) Octets
```

#### `DigestText`

Returns the MD5 digest of some bytes as hex, to tell contents apart.

```foundation
fn DigestText(data Octets) String
```

#### `DisplayValue`

Returns the value as the field shows it: run through its format
script, or the label of the chosen option.

```foundation
fn DisplayValue(info FieldInfo, raw String) String
```

#### `DocumentFromImages`

Makes a document with one page per picture. With no page size each
page takes the picture size at 150 dpi, at most A4; with one, pictures
are centred and the page is turned to match each picture.

```foundation
fn DocumentFromImages(paths Vec<String>, width f64, height f64) Result<Document, PdfError>
```

#### `Downsample`

Brings images drawn above the chosen resolution down to it. Returns how
many images were replaced.

```foundation
fn Downsample(&document Document, options OptimizeOptions) i32
```

#### `DropDestinations`

Removes the destinations of bookmarks that lead to removed pages.

```foundation
fn DropDestinations(&document Document, removed Numbers) void
```

#### `DuplicatePage`

Puts a copy of a page, without its annotations, right after it.

```foundation
fn DuplicatePage(&document Document, index i32) void
```

#### `EllipsePath`

Returns a path of four curves tracing the ellipse inside a box.

```foundation
fn EllipsePath(box Rect) String
```

#### `EmbedSubstitute`

Embeds a system font in place of a simple font the document does not
carry, keeping its widths so the text does not move. Returns false
when no usable font was found.

```foundation
fn EmbedSubstitute(&document Document, reference i32) bool
```

#### `EmptyRect`

Returns a rectangle that holds nothing yet.

```foundation
fn EmptyRect() Rect
```

#### `EncodeName`

Writes a name with its slash, escaping bytes PDF does not allow bare.

```foundation
fn EncodeName(name String) String
```

#### `EncodePdfDoc`

Writes a text in PDFDocEncoding; Complete tells whether nothing had to
be replaced by a question mark.

```foundation
fn EncodePdfDoc(value String) EncodedText
```

#### `EncodeText`

Turns a text into PDF string bytes: plain when it is ASCII, else
UTF-16BE with a byte order mark.

```foundation
fn EncodeText(value String) Octets
```

#### `EnsureAcroForm`

Returns the form dictionary, making it when the document has none.

```foundation
fn EnsureAcroForm(&document Document) i32
```

#### `ExpandStamp`

Fills in the fields of a header or footer text for one page.

```foundation
fn ExpandStamp(template String, page i32, total i32, number i32, settings HeaderFooter) String
```

#### `ExportCsv`

Writes the field names and values as two CSV rows.

```foundation
fn ExportCsv(&document Document) String
```

#### `ExtractImage`

Returns an image as a file: JPEG and JPEG 2000 data as stored, other
images as PNG with their soft mask as alpha.

```foundation
fn ExtractImage(&document Document, info ImageInfo) Result<ExtractedImage, PdfError>
```

#### `ExtractPages`

Makes a new document out of some pages of another, with its plain
information entries.

```foundation
fn ExtractPages(&source Document, pages Numbers) Document
```

#### `FdfFields`

Writes the field values as the Fields array of an FDF file.

```foundation
fn FdfFields(&document Document) i32
```

#### `FileSpec`

Makes a file specification that embeds a file and returns a reference
to it.

```foundation
fn FileSpec(&document Document, filename String, data Octets, description String) i32
```

#### `Find`

Finds a run of text in bytes from a position, before a limit when it is
not -1; returns -1 when it is not there.

```foundation
fn Find(data Octets, needle String, from i32, limit i32) i32
```

#### `FindField`

Finds a field by its full name.

```foundation
fn FindField(&document Document, name String) Option<FieldInfo>
```

#### `FindFontFamily`

Returns the installed family whose squashed name is the longest prefix
of a compact name such as "MinionPro", or empty.

```foundation
fn FindFontFamily(compact String) String
```

#### `FindLast`

Finds the last run of text in bytes at or before a position.

```foundation
fn FindLast(data Octets, needle String, from i32) i32
```

#### `FindName`

Finds a name in a name tree.

```foundation
fn FindName(&document Document, node i32, name String, depth i32) i32
```

#### `FindRedactionAreas`

Finds where a regular expression matches the text of a page and
returns one rectangle per line of each match, ready for Redact.

```foundation
fn FindRedactionAreas(&document Document, page i32, pattern Regex) Vec<Rect>
```

#### `FinishFonts`

Writes out every embedded font that text was written with, as a subset
Type0 font with a ToUnicode map.

```foundation
fn FinishFonts(&document Document) void
```

#### `FlattenForm`

Draws every field into its page and removes the form.

```foundation
fn FlattenForm(&document Document) void
```

#### `FlattenPages`

Makes the page tree one level deep, copying inherited attributes into
each page, and returns the root node.

```foundation
fn FlattenPages(&document Document) i32
```

#### `FontEmbedded`

Tells whether a font carries its program in the document.

```foundation
fn FontEmbedded(&document Document, reference i32) bool
```

#### `FontFileFromData`

Reads a font program held in memory.

```foundation
fn FontFileFromData(data Octets, index i32) FontFile
```

#### `FontForPattern`

Embeds the installed font fontconfig picks for a pattern, reusing one
the document already embeds from the same file.

```foundation
fn FontForPattern(&document Document, pattern String) EmbeddedFont
```

#### `FontName`

Returns the PostScript name a font declares.

```foundation
fn FontName(&document Document, reference i32) String
```

#### `FormatNumber`

Writes a number the way PDF expects: whole numbers bare, others with
at most six decimals and no trailing zeros.

```foundation
fn FormatNumber(value f64) String
```

#### `FormatScriptDate`

Writes a date with an Acrobat pattern such as "dd-mmm-yyyy"; letters
other than y, m and d are kept as written.

```foundation
fn FormatScriptDate(date ScriptDate, pattern String) String
```

#### `GenerateAppearance`

Draws the appearance of every widget of a field from its value.

```foundation
fn GenerateAppearance(&document Document, &info FieldInfo) void
```

#### `GlyphToUnicode`

Returns the character an Adobe glyph name stands for, such as
"eacute" or "uni00E9", or 0.

```foundation
fn GlyphToUnicode(glyph String) i32
```

#### `Greyscale`

Returns the brightness of each pixel of a three channel raster.

```foundation
fn Greyscale(source Raster) Octets
```

#### `HasTextLayer`

Tells whether a page has any text, visible or not.

```foundation
fn HasTextLayer(&document Document, page i32) bool
```

#### `HasXfa`

Tells whether the form also carries an XFA description.

```foundation
fn HasXfa(&document Document) bool
```

#### `HashModern`

Hashes a password the way revisions 5 and 6 do.

```foundation
fn HashModern(password Octets, salt Octets, userKey Octets, revision i32) Octets
```

#### `HexValue`

Returns the value of a hex digit, or -1.

```foundation
fn HexValue(code i32) i32
```

#### `HiddenGroups`

Returns the object numbers of the optional content groups that are
switched off when the document opens.

```foundation
fn HiddenGroups(&document Document) Numbers
```

#### `Identity`

Returns the matrix that changes nothing.

```foundation
fn Identity() Matrix
```

#### `ImageFromFile`

Adds a JPEG or PNG file as an image object. JPEG files are stored as
they are; other files are decoded and turned upright first.

```foundation
fn ImageFromFile(&document Document, path String) Result<AddedImage, PdfError>
```

#### `ImportCsv`

Fills fields from a CSV whose first row holds field names; row picks
the data row, counted from 0.

```foundation
fn ImportCsv(&document Document, source String, row i32) i32
```

#### `ImportObject`

Copies a value from another document into this one, with every object
it refers to; map remembers which source objects were already copied.
A page loses its Parent so that it can be put into this page tree.

```foundation
fn ImportObject(&target Document, &source Document, value i32, &map Numbers) i32
```

#### `ImportPage`

Copies a page of another document into this one and returns a
reference to it; links into the source, form fields and popups stay
behind.

```foundation
fn ImportPage(&target Document, &source Document, index i32, &map Numbers) i32
```

#### `ImportValues`

Fills fields by full name, recalculates, and returns how many were
filled.

```foundation
fn ImportValues(&document Document, values Map<String>) i32
```

#### `Inflate`

Inflates zlib data, falling back to a bare deflate stream; a damaged
tail keeps what was decoded before it.

```foundation
fn Inflate(data Octets) Result<Octets, PdfError>
```

#### `InsertBlankPage`

Inserts an empty page and returns where it went.

```foundation
fn InsertBlankPage(&document Document, at i32, width f64, height f64) i32
```

#### `InsertPagesFrom`

Inserts pages of another document at a position and returns their new
indices.

```foundation
fn InsertPagesFrom(&document Document, &source Document, pages Numbers, at i32) Numbers
```

#### `InspectHidden`

Counts the hidden information in a document without changing it.

```foundation
fn InspectHidden(&document Document) SanitizeReport
```

#### `IsDelimiter`

Tells whether a byte ends a PDF token.

```foundation
fn IsDelimiter(code i32) bool
```

#### `IsImageCodec`

Tells whether a filter is an image codec that the image code decodes.

```foundation
fn IsImageCodec(filter String) bool
```

#### `IsMarkupType`

Tells whether an annotation subtype is a markup annotation, the kind
readers list as comments.

```foundation
fn IsMarkupType(subtype String) bool
```

#### `IsPortfolio`

Tells whether a document is a portfolio of files.

```foundation
fn IsPortfolio(&document Document) bool
```

#### `IsScanned`

Tells whether a page is a scan: one large picture and almost no
visible text.

```foundation
fn IsScanned(&document Document, page i32) bool
```

#### `IsSpace`

Tells whether a byte is PDF white space.

```foundation
fn IsSpace(code i32) bool
```

#### `JpegImage`

Adds a JPEG file as an image object and returns a reference to it.

```foundation
fn JpegImage(&document Document, data Octets) Result<i32, PdfError>
```

#### `Letters`

Writes a number as letters: a to z, then aa to zz, and so on.

```foundation
fn Letters(value i32) String
```

#### `Linearize`

Writes a document for fast web view: the first page and everything it
needs come first, with hint tables, so a viewer can show it before the
whole file has arrived.

```foundation
fn Linearize(&source Document) Result<Octets, PdfError>
```

#### `ListAnnotations`

Lists the annotations of one page, or of every page when page is -1.

```foundation
fn ListAnnotations(&document Document, page i32) Vec<AnnotationInfo>
```

#### `ListAttachments`

Lists the files a document carries, the attachment list first.

```foundation
fn ListAttachments(&document Document) Vec<AttachmentInfo>
```

#### `ListFields`

Lists every field of the form, in the order the form lists them.

```foundation
fn ListFields(&document Document) Vec<FieldInfo>
```

#### `ListImages`

Lists the images a page draws with their resolution on the page.

```foundation
fn ListImages(&document Document, page i32) Vec<ImageInfo>
```

#### `ListSignatures`

Lists the signatures in a document, in field order.

```foundation
fn ListSignatures(&document Document) Vec<SignatureInfo>
```

#### `LoadFont`

Reads a font a page refers to; a damaged font still gives defaults.

```foundation
fn LoadFont(&document Document, reference i32, name String) FontInfo
```

#### `Lzw`

Decodes LZWDecode data; early is the EarlyChange parameter.

```foundation
fn Lzw(data Octets, early i32) Octets
```

#### `MacToUnicode`

Returns the character a MacRomanEncoding code stands for.

```foundation
fn MacToUnicode(code i32) i32
```

#### `MainImage`

Returns the image that covers most of a page when it covers at least
six tenths of it, as a scan does.

```foundation
fn MainImage(&document Document, page i32) Option<ImageInfo>
```

#### `MakeDestination`

Makes a destination array for a page and height.

```foundation
fn MakeDestination(&document Document, page i32, top f64) i32
```

#### `MarkRedaction`

Marks an area of a page for redaction with a Redact annotation, to be
applied later by ApplyMarkedRedactions.

```foundation
fn MarkRedaction(&document Document, page i32, area Rect, label String, author String) i32
```

#### `MatchFont`

Asks fontconfig for the best file for a pattern such as
"sans-serif:bold"; the path is empty when nothing matched.

```foundation
fn MatchFont(pattern String) FontMatch
```

#### `MatrixOf`

Makes a matrix from its six numbers.

```foundation
fn MatrixOf(a f64, b f64, c f64, d f64, e f64, f f64) Matrix
```

#### `MeasureOriginal`

Returns the width of a text drawn with a font the document already
uses.

```foundation
fn MeasureOriginal(font FontInfo, value String, size f64) f64
```

#### `MergedDocument`

Finishes a merge and returns the document it built.

```foundation
fn MergedDocument($merger Merger) Document
```

#### `MoveImage`

Moves and resizes an image so it fills a new box.

```foundation
fn MoveImage(&document Document, page i32, info ImageInfo, target Rect) bool
```

#### `MovePage`

Moves one page to another position.

```foundation
fn MovePage(&document Document, from i32, to i32) void
```

#### `NewCMap`

Makes an empty CMap.

```foundation
fn NewCMap() CMap
```

#### `NewCertificateSecurity`

Makes an AES-256 certificate security handler from a seed and the
envelopes that carry it to each recipient.

```foundation
fn NewCertificateSecurity(seed Octets, envelopes Recipients, permissions i32) Security
```

#### `NewCodeTable`

Makes an empty table.

```foundation
fn NewCodeTable() CodeTable
```

#### `NewDocument`

Makes a document with one empty page tree.

```foundation
fn NewDocument() Document
```

#### `NewFontRegistry`

Makes an empty registry.

```foundation
fn NewFontRegistry() FontRegistry
```

#### `NewHeaderFooter`

Makes a header and footer description with nothing to print.

```foundation
fn NewHeaderFooter() HeaderFooter
```

#### `NewInterpreter`

Makes an interpreter with nothing read yet.

```foundation
fn NewInterpreter() Interpreter
```

#### `NewLexer`

Makes a lexer over a part of a byte run; end -1 means to the end.

```foundation
fn NewLexer(data Octets, from i32, end i32) Lexer
```

#### `NewMerger`

Starts a merge into a new document.

```foundation
fn NewMerger() Merger
```

#### `NewObjects`

Makes an empty set of values.

```foundation
fn NewObjects() Objects
```

#### `NewOperations`

Makes an empty operator list.

```foundation
fn NewOperations() Operations
```

#### `NewOptimizeOptions`

Makes the usual choices: 150 dpi images at quality 75, everything
compressed and packed, thumbnails removed, metadata kept.

```foundation
fn NewOptimizeOptions() OptimizeOptions
```

#### `NewOutlineItem`

Makes a bookmark to a page.

```foundation
fn NewOutlineItem(title String, page i32, depth i32) OutlineItem
```

#### `NewPasswordSecurity`

Makes an AES-256 Standard security handler for new passwords.

```foundation
fn NewPasswordSecurity(userPassword String, ownerPassword String, permissions i32) Security
```

#### `NewRecipients`

Makes an empty list of envelopes.

```foundation
fn NewRecipients() Recipients
```

#### `NewSaveOptions`

Makes the options of a plain full save.

```foundation
fn NewSaveOptions() SaveOptions
```

#### `NewScanOptions`

Makes the usual scan options: every step on, quality 85.

```foundation
fn NewScanOptions() ScanOptions
```

#### `NewSignatureRequest`

Makes a request for an invisible CAdES signature in Signature1.

```foundation
fn NewSignatureRequest() SignatureRequest
```

#### `NewWatermark`

Makes a watermark description with the usual look and no text.

```foundation
fn NewWatermark() Watermark
```

#### `NoFieldChanges`

Makes a change set that changes nothing.

```foundation
fn NoFieldChanges() FieldChanges
```

#### `NoHiddenInfo`

Selects nothing.

```foundation
fn NoHiddenInfo() HiddenInfo
```

#### `NoSecurity`

Returns a handler that encrypts nothing, for documents without one.

```foundation
fn NoSecurity() Security
```

#### `OpenBytes`

Reads a document from bytes; password opens an encrypted one.

```foundation
fn OpenBytes(data Octets, password String) Result<Document, PdfError>
```

#### `OpenCertifiedBytes`

Reads a document from bytes; unlock receives the recipient envelopes of
one encrypted for certificates and returns the decrypted seed.

```foundation
fn OpenCertifiedBytes(data Octets, password String, unlock fn(Recipients) Result<Octets, String>) Result<Document, PdfError>
```

#### `OpenFile`

Reads a document from a file.

```foundation
fn OpenFile(path String, password String) Result<Document, PdfError>
```

#### `OpenFontFile`

Reads a font file from disk.

```foundation
fn OpenFontFile(path String, index i32) FontFile
```

#### `OpenPublicSecurity`

Reads a certificate security handler; unlock gets the recipient
envelopes and returns the decrypted seed, with the permissions after
its first 20 bytes.

```foundation
fn OpenPublicSecurity(&objects Objects, encrypt i32, unlock fn(Recipients) Result<Octets, String>) Result<Security, PdfError>
```

#### `OpenStandardSecurity`

Reads a Standard security handler and checks the password against it.

```foundation
fn OpenStandardSecurity(&objects Objects, encrypt i32, firstId Octets, password String) Result<Security, PdfError>
```

#### `Optimize`

Makes a document smaller and returns it saved.

```foundation
fn Optimize(&document Document, options OptimizeOptions) Result<Optimized, PdfError>
```

#### `PageLabel`

Returns the label a page shows, from the PageLabels tree.

```foundation
fn PageLabel(&document Document, index i32) String
```

#### `PageRange`

Returns the indices from start up to before end.

```foundation
fn PageRange(start i32, end i32) Numbers
```

#### `PageWordList`

Splits the text of a page into words with their boxes.

```foundation
fn PageWordList(&document Document, page i32) Vec<Word>
```

#### `ParseCMap`

Reads a CMap stream, skipping what it cannot read.

```foundation
fn ParseCMap(data Octets) CMap
```

#### `ParseContent`

Reads the operators of a content stream; damaged parts are skipped.

```foundation
fn ParseContent(data Octets) Operations
```

#### `ParseCsv`

Reads CSV text into rows of cells; commas and semicolons both
separate cells.

```foundation
fn ParseCsv(source String) Vec<CsvRow>
```

#### `ParseDate`

Returns the moment a PDF date names in Unix seconds, or -1 when the
text holds no date.

```foundation
fn ParseDate(value String) i64
```

#### `ParseInteger`

Reads a whole number written with an optional sign.

```foundation
fn ParseInteger(word String) Option<i64>
```

#### `ParseLook`

Reads the font, size and colour out of a default appearance string.

```foundation
fn ParseLook(source String) FieldLook
```

#### `ParseReal`

Reads a real number the lenient way PDF readers do: a lone dot is zero
and anything after a second minus sign is ignored.

```foundation
fn ParseReal(word String) Option<f64>
```

#### `ParseScriptDate`

Reads a date typed as three numbers: year first when the first number
is above 31, day first when it is above 12, month first otherwise. Two
digit years below 50 are taken as 20xx.

```foundation
fn ParseScriptDate(raw String) Option<ScriptDate>
```

#### `ParseScriptNumber`

Reads a number the way people type it in a form: currency signs and
spaces are ignored, either comma or dot may mark the decimals, and
brackets mean a negative amount.

```foundation
fn ParseScriptNumber(value String) Option<f64>
```

#### `PdfaPart`

Returns the PDF/A level the XMP metadata declares, such as 2b, or
nothing.

```foundation
fn PdfaPart(&document Document) String
```

#### `PermissionsValue`

Returns the P value for a set of permission bits.

```foundation
fn PermissionsValue(flags i32) i32
```

#### `PermitAccessibility`

Returns the permission bit for reading text out for accessibility.

```foundation
fn PermitAccessibility() i32
```

#### `PermitAll`

Returns every permission bit together.

```foundation
fn PermitAll() i32
```

#### `PermitAnnotate`

Returns the permission bit for adding comments and filling forms.

```foundation
fn PermitAnnotate() i32
```

#### `PermitAssemble`

Returns the permission bit for inserting, rotating and removing pages.

```foundation
fn PermitAssemble() i32
```

#### `PermitCopy`

Returns the permission bit for copying text and pictures.

```foundation
fn PermitCopy() i32
```

#### `PermitFillForms`

Returns the permission bit for filling forms.

```foundation
fn PermitFillForms() i32
```

#### `PermitModify`

Returns the permission bit for changing the document.

```foundation
fn PermitModify() i32
```

#### `PermitPrint`

The permission bits of the P entry.

```foundation
fn PermitPrint() i32
```

#### `PermitPrintHigh`

Returns the permission bit for printing at full quality.

```foundation
fn PermitPrintHigh() i32
```

#### `PrepareSignature`

Saves a document incrementally with an empty signature in place, ready
for SignedBytes to be signed and Finish to write the signature. A
document never saved before is saved and read back first.

```foundation
fn PrepareSignature(&document Document, request SignatureRequest) Result<PreparedSignature, PdfError>
```

#### `RandomBytes`

Returns random bytes from the system.

```foundation
fn RandomBytes(length i32) Octets
```

#### `RasterImage`

Adds pixels as an image object and returns a reference to it. With a
positive quality the colours are stored as JPEG, otherwise compressed
losslessly, in grey when every pixel is grey. Transparency becomes a
soft mask.

```foundation
fn RasterImage(&document Document, raster Raster, quality i32) Result<i32, PdfError>
```

#### `Rc4`

Encrypts or decrypts with RC4.

```foundation
fn Rc4(key Octets, data Octets) Octets
```

#### `ReadJpegHeader`

Reads the size and colour components of a JPEG file.

```foundation
fn ReadJpegHeader(data Octets) Option<JpegHeader>
```

#### `ReadOutline`

Reads every bookmark in reading order with its depth.

```foundation
fn ReadOutline(&document Document) Vec<OutlineItem>
```

#### `ReadTags`

Reads the structure tree of a tagged document in reading order.

```foundation
fn ReadTags(&document Document) Vec<TagNode>
```

#### `Recalculate`

Runs every calculate script in the form's order and returns how many
values changed.

```foundation
fn Recalculate(&document Document) i32
```

#### `RectFrom`

Makes a rectangle from a list of four numbers.

```foundation
fn RectFrom(box Numbers) Rect
```

#### `RectOf`

Makes a rectangle from two corners in any order.

```foundation
fn RectOf(x1 f64, y1 f64, x2 f64, y2 f64) Rect
```

#### `Redact`

Removes for good everything drawn inside the areas of a page: text,
shapes, parts of pictures and annotations, then paints the areas with a
fill colour and an optional label, and reads the page again to check.

```foundation
fn Redact(&document Document, page i32, areas Vec<Rect>, fill Numbers, label String) RedactionReport
```

#### `RegenerateAppearance`

Draws a fresh look for an annotation that arrived without one.

```foundation
fn RegenerateAppearance(&document Document, annotation i32) void
```

#### `RemoveAllAttachments`

Removes every attached file, the portfolio view and file annotations.

```foundation
fn RemoveAllAttachments(&document Document) void
```

#### `RemoveAnnotation`

Removes an annotation, its popup and the replies to it.

```foundation
fn RemoveAnnotation(&document Document, page i32, reference i32) void
```

#### `RemoveAttachment`

Removes one attached file.

```foundation
fn RemoveAttachment(&document Document, info AttachmentInfo) void
```

#### `RemoveField`

Removes a field and its widgets.

```foundation
fn RemoveField(&document Document, info FieldInfo) void
```

#### `RemoveItems`

Removes text items so the rest of the text keeps its place: each one is
turned into a move by its own width.

```foundation
fn RemoveItems(&interpreter Interpreter, items Vec<Item>) void
```

#### `RemovePagination`

Removes the headers and footers or watermarks this module added:
subtype is Header, Footer or Watermark. Returns how many were removed.

```foundation
fn RemovePagination(&document Document, subtype String) i32
```

#### `RemoveScanBorders`

Paints white the dark bands a scanner leaves along the edges of a
three channel raster, looking at most a quarter of the way in.

```foundation
fn RemoveScanBorders(&raster Raster) void
```

#### `RemoveXfa`

Drops the XFA description so viewers use the AcroForm fields.

```foundation
fn RemoveXfa(&document Document) void
```

#### `ReorderPages`

Puts pages in a new order given by their old indices.

```foundation
fn ReorderPages(&document Document, order Numbers) void
```

#### `ReorderTags`

Puts the top level elements in a new reading order.

```foundation
fn ReorderTags(&document Document, order Vec<TagNode>) void
```

#### `ReplaceBlock`

Replaces the text of a paragraph, keeping its place, size and colour.
The original font is kept when it can draw the new text and family is
empty; otherwise a matching installed font is embedded. A positive size
overrides the paragraph's own.

```foundation
fn ReplaceBlock(&document Document, page i32, block TextBlock, value String, family String, size f64) EditResult
```

#### `ReplaceImage`

Draws another image object in place of an image.

```foundation
fn ReplaceImage(&document Document, page i32, info ImageInfo, image i32) bool
```

#### `ResizePages`

Gives pages a new size, scaling the content to fit or centring it.

```foundation
fn ResizePages(&document Document, indices Numbers, width f64, height f64, scale bool) void
```

#### `ResolveDestination`

Resolves a named or direct destination to its array.

```foundation
fn ResolveDestination(&document Document, destination i32) i32
```

#### `RevisionBytes`

Returns the file as it was when a revision ended.

```foundation
fn RevisionBytes(data Octets, end i64) Octets
```

#### `RgbRaster`

Returns a three channel copy of a raster: grey is spread over the
three channels and alpha is dropped.

```foundation
fn RgbRaster(source Raster) Raster
```

#### `Roman`

Writes a number in lowercase Roman numerals.

```foundation
fn Roman(value i32) String
```

#### `RotatePages`

Turns pages by a multiple of 90 degrees.

```foundation
fn RotatePages(&document Document, indices Numbers, degrees i32) void
```

#### `RotateRaster`

Turns a three channel raster by an angle in degrees around its centre,
filling uncovered corners with white.

```foundation
fn RotateRaster(source Raster, degrees f64) Raster
```

#### `RunLength`

Decodes RunLengthDecode data.

```foundation
fn RunLength(data Octets) Octets
```

#### `Sanitize`

Removes the chosen kinds of hidden information and counts what went.

```foundation
fn Sanitize(&document Document, what HiddenInfo) SanitizeReport
```

#### `Save`

Writes a document; an incremental save keeps the original bytes.

```foundation
fn Save(&document Document, options SaveOptions) Result<Octets, PdfError>
```

#### `SaveToFile`

Writes a document to a file through a temporary file in the same
folder, so a failed save leaves the old file in place.

```foundation
fn SaveToFile(&document Document, path String, options SaveOptions) Result<void, PdfError>
```

#### `ScriptCalculate`

Runs the calculate script of a field against the values of the other
fields, named in values. Returns the new value, or nothing when the
script uses something the interpreter does not handle.

```foundation
fn ScriptCalculate(source String, values Map<String>) Option<String>
```

#### `ScriptCallArguments`

Returns the arguments of the first call to a function in a script, as
written.

```foundation
fn ScriptCallArguments(source String, name String) Vec<String>
```

#### `ScriptFormat`

Runs the format script of a field on a raw value. Returns nothing when
the script is not one of the Acrobat format functions or the value does
not fit it.

```foundation
fn ScriptFormat(source String, raw String) Option<String>
```

#### `ScriptNumber`

Makes a number value.

```foundation
fn ScriptNumber(value f64) ScriptValue
```

#### `ScriptNumberFormat`

Writes a number with a number of decimals and one of the five Acrobat
separator styles: 0 for 1,234.56, 1 for 1234.56, 2 for 1.234,56, 3 for
1234,56 and 4 for 1'234.56.

```foundation
fn ScriptNumberFormat(value f64, decimals i32, style i32) String
```

#### `ScriptText`

Makes a text value.

```foundation
fn ScriptText(value String) ScriptValue
```

#### `ScriptValidate`

Runs the validate script of a field on a value. Returns why the value
is refused, or nothing when it is accepted or the script cannot run.

```foundation
fn ScriptValidate(source String, value String) Option<String>
```

#### `SetFieldProperties`

Changes the name, tooltip, flags, length or choices of a field.

```foundation
fn SetFieldProperties(&document Document, info FieldInfo, $changes FieldChanges) void
```

#### `SetFieldScript`

Sets or, with an empty script, removes one of a field's scripts: F
format, C calculate, V validate or K keystroke.

```foundation
fn SetFieldScript(&document Document, info FieldInfo, trigger String, source String) void
```

#### `SetFieldValue`

Sets the value of a field and redraws it.

```foundation
fn SetFieldValue(&document Document, &info FieldInfo, value String) void
```

#### `SetLinkTarget`

Points a link at a web address, a file, or a page, in that order of
preference.

```foundation
fn SetLinkTarget(&document Document, annotation i32, uri String, targetPage i32, targetTop f64, file String) void
```

#### `SetPageBox`

Sets a page box.

```foundation
fn SetPageBox(&document Document, index i32, key String, box Rect) void
```

#### `SetReviewState`

Records a review state, such as Accepted, on an annotation.

```foundation
fn SetReviewState(&document Document, page i32, parent i32, state String, author String) i32
```

#### `SetTagAlt`

Sets the alternate text of an element; blank text removes it.

```foundation
fn SetTagAlt(&document Document, node TagNode, alt String) void
```

#### `SetTagRole`

Changes the structure type of an element; Artifact turns it into a
NonStruct element.

```foundation
fn SetTagRole(&document Document, node TagNode, role String) void
```

#### `SignedRange`

Returns the bytes a byte byteRange covers, or nothing when the byteRange is
not four numbers inside the data.

```foundation
fn SignedRange(data Octets, byteRange Numbers) Octets
```

#### `SkewAngle`

Finds how many degrees a scanned page is tilted by, between -6 and 6,
from the angle at which dark pixels line up in the fewest rows.

```foundation
fn SkewAngle(source Raster) f64
```

#### `Slice`

Returns part of a byte run as a text; bytes that are not UTF-8 are
replaced.

```foundation
fn Slice(data Octets, start i32, stop i32) String
```

#### `SoftMask`

Adds a grey raster as a soft mask and returns a reference to it.

```foundation
fn SoftMask(&document Document, mask Raster) i32
```

#### `SplitByOutline`

Splits at the pages that top-level and nested bookmarks lead to.

```foundation
fn SplitByOutline(&source Document) OutlineSplit
```

#### `SplitBySize`

Returns the page ranges of parts that stay under a size once saved.

```foundation
fn SplitBySize(&source Document, limit i32) Result<Numbers, PdfError>
```

#### `SplitEvery`

Returns the page ranges, as start and end pairs, of parts with at most
count pages each.

```foundation
fn SplitEvery(&source Document, count i32) Numbers
```

#### `StandardFamily`

Returns the fontconfig families that stand in for one of the fourteen
standard PDF fonts, or empty.

```foundation
fn StandardFamily(baseName String) String
```

#### `StandardToUnicode`

Returns the character a StandardEncoding code stands for, or 0.

```foundation
fn StandardToUnicode(code i32) i32
```

#### `TargetOf`

Returns where a bookmark or link leads, through Dest or its action.

```foundation
fn TargetOf(&document Document, item i32) Target
```

#### `TextBlocks`

Reads a page and groups its text into paragraphs.

```foundation
fn TextBlocks(&document Document, page i32) Vec<TextBlock>
```

#### `TransformPageAnnotations`

Moves the annotations of a page by a matrix, after its content moved.

```foundation
fn TransformPageAnnotations(&document Document, page i32, matrix Matrix) void
```

#### `UnicodeToWin`

Returns the WinAnsiEncoding code for a character, or -1.

```foundation
fn UnicodeToWin(character i32) i32
```

#### `UniqueResource`

Returns a resource name made of a prefix and the smallest number the
dictionary does not use yet.

```foundation
fn UniqueResource(objects Objects, dictionary i32, prefix String) String
```

#### `Unpredict`

Undoes a TIFF or PNG predictor named in decode parameters.

```foundation
fn Unpredict(data Octets, objects Objects, parameters i32) Octets
```

#### `UntaggedContent`

Counts what a page draws that is neither tagged nor marked as an
artifact.

```foundation
fn UntaggedContent(&document Document, page i32) i32
```

#### `ValidateField`

Checks a value against a field's rules and scripts. Returns why it is
refused, or nothing when it is accepted.

```foundation
fn ValidateField(info FieldInfo, value String) Option<String>
```

#### `VerifyRedaction`

Reads a redacted page again and lists anything still drawn inside the
areas; Verified is true when nothing is.

```foundation
fn VerifyRedaction(&document Document, page i32, areas Vec<Rect>, &report RedactionReport) void
```

#### `WhitenRaster`

Makes the paper of a three channel raster white by stretching its
brightness so the most common light level becomes full white.

```foundation
fn WhitenRaster(&raster Raster) void
```

#### `WinGlyphName`

Returns the glyph name of a WinAnsiEncoding code, or empty.

```foundation
fn WinGlyphName(code i32) String
```

#### `WinToUnicode`

Returns the character a WinAnsiEncoding code stands for, or 0.

```foundation
fn WinToUnicode(code i32) i32
```

#### `WordInteger`

Reads a whole number that is not negative and fits 32 bits, or -1.

```foundation
fn WordInteger(word String) i32
```

#### `WrapContent`

Puts content before and after what a page draws.

```foundation
fn WrapContent(&document Document, index i32, before String, after String) void
```

#### `WrapLines`

Breaks text into lines that fit a width, keeping paragraph breaks.

```foundation
fn WrapLines(&font EmbeddedFont, value String, size f64, width f64) Vec<String>
```

#### `WriteOutline`

Replaces the bookmarks of a document; an empty list removes them.

```foundation
fn WriteOutline(&document Document, items Vec<OutlineItem>) void
```

#### `WriteXmp`

Writes fresh XMP metadata from the document information, declaring a
PDF/A level, a PDF/X version and PDF/UA when given.

```foundation
fn WriteXmp(&document Document, pdfaLevel String, pdfxVersion String, pdfua bool) void
```

#### `XfaValues`

Reads the field values out of the XFA data of a form, keyed by element
name.

```foundation
fn XfaValues(&document Document) Map<String>
```

#### `XfdfFields`

Writes the field values as the fields element of an XFDF file, or
nothing when the form has no fields.

```foundation
fn XfdfFields(&document Document) String
```
