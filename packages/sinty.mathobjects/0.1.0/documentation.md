# Foundation API Reference

## Package `sinty.mathobjects`

### Types

#### `AutoCorrect`

/ The automatic corrections that all the editors of the program share.

```foundation
struct AutoCorrect
```

Implements: `Handle<AutoCorrect>`.

##### Methods

###### `AddFunction`

```foundation
fn AddFunction(self, name String) void
```

###### `Clone`

```foundation
fn Clone(self) AutoCorrect
```

###### `Enabled`

```foundation
fn Enabled(self) bool
```

###### `ForgetChanged`

```foundation
fn ForgetChanged(self, id u64) void
```

###### `Functions`

```foundation
fn Functions(self) List<String>
```

###### `IsCustom`

```foundation
fn IsCustom(self, key String) bool
```

###### `IsDefault`

```foundation
fn IsDefault(self, key String) bool
```

###### `IsFunction`

```foundation
fn IsFunction(self, name String) bool
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Keys`

```foundation
fn Keys(self) List<String>
```

###### `Lookup`

```foundation
fn Lookup(self, key String) Option<String>
```

###### `OnChanged`

```foundation
fn OnChanged(self, $handler fn() void) u64
```

###### `OperatorKeys`

```foundation
fn OperatorKeys(self) List<String>
```

###### `RemoveEntry`

```foundation
fn RemoveEntry(self, key String) void
```

###### `RemoveFunction`

```foundation
fn RemoveFunction(self, name String) void
```

###### `ReplaceOutsideMath`

```foundation
fn ReplaceOutsideMath(self) bool
```

###### `Reset`

```foundation
fn Reset(self) void
```

###### `Same`

```foundation
fn Same(self, other AutoCorrect) bool
```

###### `Save`

```foundation
fn Save(self) Result<bool, Fault>
```

###### `SetEnabled`

```foundation
fn SetEnabled(self, value bool) void
```

###### `SetEntry`

```foundation
fn SetEntry(self, key String, replacement String) void
```

###### `SetReplaceOutsideMath`

```foundation
fn SetReplaceOutsideMath(self, value bool) void
```

#### `Equation`

/ An equation of a document: its MathML, how it stands in the text and the picture the Formula program made of it.

```foundation
struct Equation
```

Implements: `Handle<Equation>`.

##### Methods

###### `AscentPt`

```foundation
fn AscentPt(self) f64
```

###### `Clone`

```foundation
fn Clone(self) Equation
```

###### `ContentProvider`

/ Returns the equation in every form other programs take from the clipboard.

```foundation
fn ContentProvider(self) ContentProvider
```

###### `DescentPt`

```foundation
fn DescentPt(self) f64
```

###### `Display`

```foundation
fn Display(self) bool
```

###### `Edit`

/ Opens the equation in the Formula program and takes what the person inserts; the fiber waits until it closes.

```foundation
fn Edit(self, parent Option<Window>) bool
```

###### `EmitChanged`

```foundation
fn EmitChanged(self) void
```

###### `ForgetChanged`

```foundation
fn ForgetChanged(self, id u64) void
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Justification`

```foundation
fn Justification(self) Justification
```

###### `Label`

```foundation
fn Label(self) Option<String>
```

###### `Latex`

```foundation
fn Latex(self) String
```

###### `Mathml`

```foundation
fn Mathml(self) String
```

###### `MathmlForDisplay`

```foundation
fn MathmlForDisplay(self) String
```

###### `MaxWidthPt`

```foundation
fn MaxWidthPt(self) f64
```

###### `Numbered`

```foundation
fn Numbered(self) bool
```

###### `OnChanged`

```foundation
fn OnChanged(self, $handler fn() void) u64
```

###### `Paint`

```foundation
fn Paint(self, cr Canvas, x f64, baseline f64, zoom f64) void
```

###### `Picture`

```foundation
fn Picture(self) Picture
```

###### `Render`

/ Asks the Formula program for the picture and the size of the equation; the fiber waits, the interface does not.

```foundation
fn Render(self, fontSizePt f64, scale f64, cancellable Cancellable) bool
```

###### `Rendered`

```foundation
fn Rendered(self) bool
```

###### `Same`

```foundation
fn Same(self, other Equation) bool
```

###### `SetDisplay`

```foundation
fn SetDisplay(self, value bool) void
```

###### `SetJustification`

```foundation
fn SetJustification(self, value Justification) void
```

###### `SetLabel`

```foundation
fn SetLabel(self, value Option<String>) void
```

###### `SetMathml`

```foundation
fn SetMathml(self, value String) void
```

###### `SetMaxWidthPt`

```foundation
fn SetMaxWidthPt(self, value f64) void
```

###### `SetNumbered`

```foundation
fn SetNumbered(self, value bool) void
```

###### `Speech`

```foundation
fn Speech(self) String
```

###### `Texture`

```foundation
fn Texture(self) Option<Texture>
```

###### `ToOdfObject`

```foundation
fn ToOdfObject(self) String
```

###### `ToOmml`

```foundation
fn ToOmml(self) String
```

###### `ToOmmlHtml`

```foundation
fn ToOmmlHtml(self) String
```

###### `ToWordHtml`

```foundation
fn ToWordHtml(self) String
```

###### `WidthPt`

```foundation
fn WidthPt(self) f64
```

#### `UserGallery`

/ The equations the user kept, shared by the whole program.

```foundation
struct UserGallery
```

Implements: `Handle<UserGallery>`.

##### Methods

###### `Add`

```foundation
fn Add(self, name String, category String, mathml String, latex String) GalleryEntry
```

###### `Categories`

```foundation
fn Categories(self) List<String>
```

###### `Clone`

```foundation
fn Clone(self) UserGallery
```

###### `Find`

```foundation
fn Find(self, id String) Option<GalleryEntry>
```

###### `ForgetChanged`

```foundation
fn ForgetChanged(self, id u64) void
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Items`

```foundation
fn Items(self) List<GalleryEntry>
```

###### `OnChanged`

```foundation
fn OnChanged(self, $handler fn() void) u64
```

###### `Remove`

```foundation
fn Remove(self, id String) void
```

###### `Rename`

```foundation
fn Rename(self, id String, name String, category String) void
```

###### `Same`

```foundation
fn Same(self, other UserGallery) bool
```

###### `Save`

```foundation
fn Save(self) Result<bool, Fault>
```

### Functions

#### `AutoCorrectGetDefault`

/ Returns the corrections of the user, the same for the whole program.

```foundation
fn AutoCorrectGetDefault() AutoCorrect
```

#### `EquationFromClipboard`

/ Reads an equation from the clipboard, null when the data holds none.

```foundation
fn EquationFromClipboard(mime String, data Octets) Equation
```

#### `EquationFromOdfObject`

/ Reads the content of an OpenDocument formula object, null when it holds no equation.

```foundation
fn EquationFromOdfObject(content String) Equation
```

#### `EquationFromOmml`

/ Reads Office Math markup, null when there is none in it.

```foundation
fn EquationFromOmml(markup String) Equation
```

#### `NewAutoCorrect`

/ Opens the corrections kept in a file and follows it.

```foundation
fn NewAutoCorrect(path String) AutoCorrect
```

#### `NewEquation`

```foundation
fn NewEquation() Equation
```

#### `NewEquationFromLatex`

```foundation
fn NewEquationFromLatex(latex String) Equation
```

#### `NewEquationFromMathml`

```foundation
fn NewEquationFromMathml(mathml String) Equation
```

#### `NewGalleryEntries`

/ Makes an empty list of gallery entries.

```foundation
fn NewGalleryEntries() List<GalleryEntry>
```

#### `NewUserGallery`

/ Opens the gallery kept in a file and follows it.

```foundation
fn NewUserGallery(path String) UserGallery
```

#### `NoAutoCorrect`

```foundation
fn NoAutoCorrect() AutoCorrect
```

#### `NoEquation`

```foundation
fn NoEquation() Equation
```

#### `NoUserGallery`

```foundation
fn NoUserGallery() UserGallery
```

#### `UserGalleryGetDefault`

/ Returns the gallery of the user, the same for the whole program.

```foundation
fn UserGalleryGetDefault() UserGallery
```
