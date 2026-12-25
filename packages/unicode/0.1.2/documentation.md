# Foundation API Reference

## Package `unicode`

### Types

#### `Code`

A code point and the bytes it takes in UTF-8.

```foundation
struct Code
```

Fields:

- `Value u64`

  Holds the code point.
- `Size u64`

  Holds the count of its bytes, zero past the end of the text.

### Functions

#### `Category`

Returns the general category of a code point in two letters, such as `Lu`
for a capital letter. One that is not assigned is `Cn`.

```foundation
fn Category(code u64) String
```

#### `CodeAt`

Reads the code point that starts at a byte of a text.

```foundation
fn CodeAt(value String, at u64) Code
```

#### `Codes`

Lists the code points of a text.

```foundation
fn Codes(value String) Words
```

#### `EachFold`

Visits every code point that `FoldCode` changes, with what it becomes.

```foundation
fn EachFold(visit fn(u64, u64) void) void
```

#### `EqualFold`

Reports whether two texts differ at most in case.

```foundation
fn EqualFold(left String, right String) bool
```

#### `FindScript`

Returns the four letters of a script by its name, such as `Grek` for
`Greek`, or nothing when there is no such script.

```foundation
fn FindScript(name String) Option<String>
```

#### `Fit`

Returns the start of a text that fits a number of columns, cut between
graphemes.

```foundation
fn Fit(value String, columns u64) String
```

#### `Fold`

Returns the form that a text shares with every other that differs only in
case. It is for comparing, not for showing.

```foundation
fn Fold(value String) String
```

#### `FoldCode`

Returns the single code point that stands for one in any case. Where only
several can, such as for `ß`, it returns the code point itself.

```foundation
fn FoldCode(code u64) u64
```

#### `FromCodes`

Makes a text of code points. One that no text can hold becomes U+FFFD.

```foundation
fn FromCodes(codes Words) String
```

#### `Graphemes`

Cuts a text into its graphemes.

```foundation
fn Graphemes(value String) Vec<String>
```

#### `IsLetter`

Reports whether a code point is a letter of any script.

```foundation
fn IsLetter(code u64) bool
```

#### `IsMark`

Reports whether a code point is a mark that joins the letter before it.

```foundation
fn IsMark(code u64) bool
```

#### `IsNumber`

Reports whether a code point is a digit or stands for a number.

```foundation
fn IsNumber(code u64) bool
```

#### `IsPunctuation`

Reports whether a code point is a punctuation mark.

```foundation
fn IsPunctuation(code u64) bool
```

#### `IsSeparator`

Reports whether a code point parts words, lines or paragraphs.

```foundation
fn IsSeparator(code u64) bool
```

#### `IsSymbol`

Reports whether a code point is a symbol, emoji included.

```foundation
fn IsSymbol(code u64) bool
```

#### `Lower`

Returns a text in lower case. A sigma that ends a word becomes `ς`.

```foundation
fn Lower(value String) String
```

#### `NFC`

Returns a text with every letter and its marks joined as far as they can
be. This is the form to store and compare.

```foundation
fn NFC(value String) String
```

#### `NFD`

Returns a text with every letter and its marks apart.

```foundation
fn NFD(value String) String
```

#### `NFKC`

Returns a text joined as `NFC` does, with signs that only look different,
such as `ﬁ` or `①`, turned into plain ones. It loses the difference, so it
is for searching and for names that must not be mistaken.

```foundation
fn NFKC(value String) String
```

#### `NFKD`

Returns a text with letters and marks apart and signs turned into plain
ones.

```foundation
fn NFKD(value String) String
```

#### `NextGrapheme`

Returns where the grapheme that starts at a byte ends. A grapheme is what a
reader takes for one character: a letter with its marks, a flag, or an
emoji made of several.

```foundation
fn NextGrapheme(value String, at u64) u64
```

#### `NextWord`

Returns where the word that starts at a byte ends. The spaces and signs
between words count as words of their own.

```foundation
fn NextWord(value String, at u64) u64
```

#### `Script`

Returns the script of a code point, such as `Latin` or `Old_Italic`. Signs
in general use are `Common`, and one that is not assigned is `Unknown`.

```foundation
fn Script(code u64) String
```

#### `ScriptTag`

Returns the four letters ISO 15924 gives the script of a code point, such
as `Latn`.

```foundation
fn ScriptTag(code u64) String
```

#### `Title`

Returns a text with every word starting in upper case and going on in
lower case.

```foundation
fn Title(value String) String
```

#### `Upper`

Returns a text in upper case. `ß` becomes `SS`.

```foundation
fn Upper(value String) String
```

#### `Version`

Returns the release of the Unicode character database in use.

```foundation
fn Version() String
```

#### `Width`

Counts the columns a text takes in a terminal. Chinese, Japanese and Korean
letters and emoji take two, marks and control characters none.

```foundation
fn Width(value String) u64
```

#### `Words`

Cuts a text into its words, with the spaces and signs between them.

```foundation
fn Words(value String) Vec<String>
```
