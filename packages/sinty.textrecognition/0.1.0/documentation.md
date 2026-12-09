# Foundation API Reference

## Package `sinty.textrecognition`

### Types

#### `Config`

Chooses and sets up the text recognition engine.

```foundation
struct Config
```

Fields:

- `Engine String`

  Which engine to use: auto, tesseract, command or none.
- `Tesseract String`

  The Tesseract program, by name or absolute path.
- `DataDir String`

  Where Tesseract finds its language data; empty for its own default.
- `Command String`

  A command line that prints Tesseract TSV for %f in languages %l.
- `LanguagesCommand String`

  A command line that lists the languages, one per line.
- `InstallHint String`

  What to tell people when no engine is installed.

##### Methods

###### `CreateEngine`

Returns the configured engine: none for "none" or a "command" engine
without a command; "auto" prefers an installed command over
Tesseract.

```foundation
fn CreateEngine(self) Option<Engine>
```

###### `Merge`

Takes the settings of one configuration file over the current ones;
a missing or unreadable file changes nothing.

```foundation
fn Merge(&self, path String) void
```

#### `DetectedData`

A piece of data found in recognized text, with the words it spans.

```foundation
struct DetectedData
```

Implements: `Cloner<DetectedData>`.

Fields:

- `Kind DataKind`

  What kind of data it is.
- `Text String`

  The data as written.
- `Uri String`

  The address that opens it; empty for dates.
- `FirstWord i32`

  Index of the first word it spans.
- `LastWord i32`

  Index of the last word it spans.
- `When i64`

  For dates, the moment in Unix seconds.
- `Timed bool`

  For dates, whether a time of day was written.

##### Methods

###### `Clone`

Returns a copy.

```foundation
fn Clone(self) DetectedData
```

###### `Is`

Reports whether the data is of kind.

```foundation
fn Is(self, kind DataKind) bool
```

#### `Engine`

A text recognition engine. Running it from a lowered background task
runs the engine at background priority too, since the child process
inherits the scheduling of the thread that starts it.

```foundation
struct Engine
```

Fields:

- `Kind EngineKind`

  Which program the engine runs.
- `Program String`

  The Tesseract program, by name or absolute path.
- `DataDir String`

  Where Tesseract finds its language data; empty for its default.
- `CommandLine String`

  The command line of a command engine.
- `LanguagesCommand String`

  The command line that lists the languages of a command engine.

##### Methods

###### `Available`

Reports whether the engine's program is installed.

```foundation
fn Available(self) bool
```

###### `ListLanguages`

Lists the languages the engine can recognize.

```foundation
fn ListLanguages(self) Result<List, RecognitionError>
```

###### `Name`

Names the engine for people.

```foundation
fn Name(self) String
```

###### `RecognizeTsv`

Recognizes the image at imagePath and returns Tesseract TSV.

```foundation
fn RecognizeTsv(self, imagePath String, languages List) Result<String, RecognitionError>
```

#### `RecognitionError`

A text recognition failure, with a message for people.

```foundation
struct RecognitionError
```

Fields:

- `Kind RecognitionErrorKind`

  Why it failed.
- `Message String`

  What to tell people.

#### `RecognizedText`

The text recognized on an image: its lines and words with their
positions in image pixels.

```foundation
struct RecognizedText
```

Fields:

- `Lines Vec<TextLine>`

  The recognized lines, top to bottom.
- `Words Vec<TextWord>`

  Every recognized word, in reading order.
- `ImageWidth i32`

  Width of the recognized image, in pixels.
- `ImageHeight i32`

  Height of the recognized image, in pixels.
- `Languages String`

  The languages used, joined with +.

##### Methods

###### `DetectData`

Finds links, email addresses, dates and phone numbers, ordered by
the word they start on.

```foundation
fn DetectData(self) Vec<DetectedData>
```

###### `Find`

Finds a phrase in every line, ignoring case.

```foundation
fn Find(self, query String) Vec<TextRange>
```

###### `IsEmpty`

Reports whether no word was recognized.

```foundation
fn IsEmpty(self) bool
```

###### `LineWord`

Returns word number index of line.

```foundation
fn LineWord(self, line i32, index i32) TextWord
```

###### `NearestWord`

Returns the index of the word closest to a point, preferring the
lines at its height, or -1 when there are no words.

```foundation
fn NearestWord(self, x f64, y f64) i32
```

###### `Text`

Returns all the text, lines separated by line feeds.

```foundation
fn Text(self) String
```

###### `TextBetween`

Returns the words from first to last, in either order, joined with
spaces inside a line and line feeds between lines.

```foundation
fn TextBetween(self, first i32, last i32) String
```

###### `WordAt`

Returns the index of the word under a point, or -1.

```foundation
fn WordAt(self, x f64, y f64, slack f64) i32
```

#### `TextLine`

One recognized line: its words are the WordCount words of the text
starting at FirstWord.

```foundation
struct TextLine
```

Implements: `Cloner<TextLine>`.

Fields:

- `FirstWord i32`

  Index of the first word of the line.
- `WordCount i32`

  How many words the line has.
- `Text String`

  The words of the line joined with spaces.
- `Block i32`

  The block the line belongs to.
- `Paragraph i32`

  The paragraph the line belongs to, within its block.
- `X f64`

  Left edge of the line, in image pixels.
- `Y f64`

  Top edge of the line, in image pixels.
- `Width f64`

  Width of the line, in image pixels.
- `Height f64`

  Height of the line, in image pixels.

##### Methods

###### `Clone`

Returns a copy.

```foundation
fn Clone(self) TextLine
```

#### `TextRange`

A run of words, from First to Last.

```foundation
struct TextRange
```

Implements: `Cloner<TextRange>`.

Fields:

- `First i32`

  Index of the first word.
- `Last i32`

  Index of the last word.

##### Methods

###### `Clone`

Returns a copy.

```foundation
fn Clone(self) TextRange
```

#### `TextWord`

One recognized word and where it sits on the image.

```foundation
struct TextWord
```

Implements: `Cloner<TextWord>`.

Fields:

- `Text String`

  The word as recognized.
- `X f64`

  Left edge, in image pixels.
- `Y f64`

  Top edge, in image pixels.
- `Width f64`

  Width, in image pixels.
- `Height f64`

  Height, in image pixels.
- `Confidence f64`

  How sure the engine is, from 0 to 100.
- `Index i32`

  Position among all the words of the text.
- `Line i32`

  Index of the line the word is on.
- `Offset i32`

  Byte offset of the word in the text of its line.

##### Methods

###### `Clone`

Returns a copy.

```foundation
fn Clone(self) TextWord
```

###### `Contains`

Reports whether a point falls on the word, within slack pixels.

```foundation
fn Contains(self, px f64, py f64, slack f64) bool
```

###### `DistanceTo`

Returns how far a point is from the word, 0 on it.

```foundation
fn DistanceTo(self, px f64, py f64) f64
```

### Enums

#### `DataKind`

What kind of data was found in recognized text.

```foundation
enum DataKind
```

Variants:

- `Link`

  A web address.
- `Email`

  An email address.
- `Phone`

  A phone number.
- `Date`

  A date, with or without a time.

#### `EngineKind`

Which program an engine runs.

```foundation
enum EngineKind
```

Variants:

- `Tesseract`

  Tesseract, run directly.
- `Command`

  A configured command line that prints Tesseract TSV.

#### `RecognitionErrorKind`

Why text recognition did not run.

```foundation
enum RecognitionErrorKind
```

Variants:

- `Unavailable`

  No engine is installed.
- `Failed`

  The engine ran and failed.

### Functions

#### `AutomaticLanguages`

Chooses the languages to recognize from the languages the person reads,
among the installed ones when any are known, with English added.

```foundation
fn AutomaticLanguages(installed List) List
```

#### `ConfigFileName`

Returns the name of the text recognition configuration file.

```foundation
fn ConfigFileName() String
```

#### `ConfigGroup`

Returns the key file group of the text recognition configuration.

```foundation
fn ConfigGroup() String
```

#### `DataKindIconName`

Returns the icon of a kind of data.

```foundation
fn DataKindIconName(kind DataKind) String
```

#### `DataKindLabel`

Names a kind of data for people.

```foundation
fn DataKindLabel(kind DataKind) String
```

#### `LanguageCodeForLocale`

Returns the Tesseract language of a locale such as it_IT.UTF-8, or
nothing when there is none.

```foundation
fn LanguageCodeForLocale(locale String) Option<String>
```

#### `LanguageDisplayName`

Names a Tesseract language code for people, or returns the code when
it is not known.

```foundation
fn LanguageDisplayName(code String) String
```

#### `LoadConfig`

Loads singularity/text-recognition.conf from the system configuration
directories, the least important first, then from the user's.

```foundation
fn LoadConfig() Config
```

#### `NewCommandEngine`

Returns an engine that runs a command line printing Tesseract TSV, with
%f standing for the image and %l for the languages joined with +.

```foundation
fn NewCommandEngine(command String, languagesCommand String) Engine
```

#### `NewConfig`

Returns the configuration with every default.

```foundation
fn NewConfig() Config
```

#### `NewRecognizedText`

Returns empty recognized text.

```foundation
fn NewRecognizedText() RecognizedText
```

#### `NewTesseractEngine`

Returns a Tesseract engine for program, a name or an absolute path,
with language data in dataDir or, when empty, Tesseract's own.

```foundation
fn NewTesseractEngine(program String, dataDir String) Engine
```

#### `RecognizedTextFromTsv`

Reads the TSV output of Tesseract for an image scaled by scale,
skipping words below minConfidence.

```foundation
fn RecognizedTextFromTsv(tsv String, scale f64, minConfidence f64) RecognizedText
```

#### `TesseractLanguages`

Reads the output of tesseract --list-langs, leaving out the header and
the orientation and equation models.

```foundation
fn TesseractLanguages(output String) List
```

#### `UriFor`

Returns the address that opens a piece of data: a mailto:, tel: or web
link.

```foundation
fn UriFor(kind DataKind, value String) String
```
