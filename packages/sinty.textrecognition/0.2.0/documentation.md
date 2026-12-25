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

###### `Clone`

Copies every setting into an independent configuration.

```foundation
fn Clone(self) Config
```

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

###### `Clone`

Copies the engine into an independent value.

```foundation
fn Clone(self) Engine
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

#### `LivePlace`

/ Tells where the image sits in the view, or false when it is not shown.

```foundation
struct LivePlace
```

Fields:

- `X f64`
- `Y f64`
- `Scale f64`

#### `LiveTextBar`

Holds the Live Text button and the bar shown under an image while Live
Text is on: what is happening, a search field, Copy All and the first
pieces of data found.

The app runs the recognition and reports it with ShowBusy, ShowResult,
ShowUnavailable and ShowFailed.

```foundation
struct LiveTextBar
```

Fields:

- `Toggle ToggleButton`

  The button that turns Live Text on and off.
- `Root Box`

  The bar to place under the image.

##### Methods

###### `Active`

Tells whether Live Text is on.

```foundation
fn Active(self) bool
```

###### `Copy`

Refers to the same button and bar from another handler.

```foundation
fn Copy(self) LiveTextBar
```

###### `OnToggled`

Calls a handler whenever Live Text is turned on or off.

```foundation
fn OnToggled(self, $handler fn(bool) void) void
```

###### `SetActive`

Turns Live Text on or off.

```foundation
fn SetActive(self, active bool) void
```

###### `ShowBusy`

Says that text is being recognized.

```foundation
fn ShowBusy(self) void
```

###### `ShowEmpty`

Says that there is no text.

```foundation
fn ShowEmpty(self) void
```

###### `ShowFailed`

Says that recognition failed and why.

```foundation
fn ShowFailed(self, problem String) void
```

###### `ShowResult`

Shows what the view found: the word count, the actions and the
first pieces of data.

```foundation
fn ShowResult(self, shown LiveTextView) void
```

###### `ShowUnavailable`

Says that no recognition engine is installed, and how to get one.

```foundation
fn ShowUnavailable(self, hint String) void
```

#### `LiveTextSession`

Holds a live text view with its button and bar, and recognizes the text of
the shown image in the background while Live Text is on.

```foundation
struct LiveTextSession
```

Fields:

- `View CustomWidget`

  The view to lay over the image.
- `Bar LiveTextBar`

  The button and the bar.

##### Methods

###### `Active`

Tells whether Live Text is on.

```foundation
fn Active(self) bool
```

###### `OnCopied`

Calls a handler with the text whenever text is copied.

```foundation
fn OnCopied(self, $handler fn(String) void) void
```

###### `SetActive`

Turns Live Text on or off.

```foundation
fn SetActive(self, active bool) void
```

###### `SetGeometry`

Says where the image sits in the view.

```foundation
fn SetGeometry(self, x f64, y f64, scale f64) void
```

###### `SetTexture`

Changes the image, or takes it away.

```foundation
fn SetTexture(self, texture Option<Texture>) void
```

#### `LiveTextView`

Shows recognized text over an image, so people can select it, copy it
and open the links, addresses, numbers and dates found in it.

Put the widget over the image, give it the recognized text and, when
the image is not shown centred and fitted, where the image sits.

```foundation
struct LiveTextView
```

Fields:

- `Widget CustomWidget`

  The widget to put over the image.
- `Recognized Option<RecognizedText>`

  The recognized text shown, if any.
- `Detected Vec<DetectedData>`

  The data found in the text that can be opened.

##### Methods

###### `ClearSelection`

Clears the selection.

```foundation
fn ClearSelection(self) void
```

###### `CopyAll`

Copies all the recognized text.

```foundation
fn CopyAll(self) void
```

###### `CopySelection`

Copies the selected words; returns whether there were any.

```foundation
fn CopySelection(self) bool
```

###### `FitGeometry`

Goes back to an image centred and fitted in the widget.

```foundation
fn FitGeometry(self) void
```

###### `HasSelection`

Tells whether some words are selected.

```foundation
fn HasSelection(self) bool
```

###### `OnCopied`

Calls a handler with the text whenever text is copied.

```foundation
fn OnCopied(self, $handler fn(String) void) void
```

###### `OnSelectionChanged`

Calls a handler whenever the selection changes.

```foundation
fn OnSelectionChanged(self, $handler fn() void) void
```

###### `Search`

Highlights the words matching a query, selects the first match and
returns how many matched.

```foundation
fn Search(self, query String) i32
```

###### `SelectAll`

Selects every word.

```foundation
fn SelectAll(self) void
```

###### `SelectRange`

Selects words from first to last.

```foundation
fn SelectRange(self, first i32, last i32) void
```

###### `SelectedText`

Returns the selected words, or an empty text.

```foundation
fn SelectedText(self) String
```

###### `SetGeometry`

Says where the image sits in the widget: its top left corner and the
scale from image pixels to widget pixels.

```foundation
fn SetGeometry(self, x f64, y f64, scale f64) void
```

###### `SetResult`

Shows recognized text, or nothing; the selection is cleared.

```foundation
fn SetResult(&self, $result Option<RecognizedText>) void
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

###### `Clone`

Returns a copy.

```foundation
fn Clone(self) RecognizedText
```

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

#### `Recognizer`

Recognizes text in images with the configured engine.

```foundation
struct Recognizer
```

Fields:

- `Config Config`

  The configuration the engine came from.
- `Engine Option<Engine>`

  The engine, or nothing when recognition is turned off.
- `Settings Option<Settings>`

  The desktop settings holding the chosen languages, when installed.
- `Installed Option<List>`

  The installed languages, once they have been asked for.

##### Methods

###### `ActiveLanguages`

The languages to recognize: the chosen ones that are installed, or
the ones that fit the user's locale.

```foundation
fn ActiveLanguages(&self) List
```

###### `Available`

Tells whether an engine is configured and installed.

```foundation
fn Available(self) bool
```

###### `CanChooseLanguages`

Tells whether the chosen languages can be changed.

```foundation
fn CanChooseLanguages(self) bool
```

###### `ChosenLanguages`

The languages chosen in the desktop settings.

```foundation
fn ChosenLanguages(self) List
```

###### `Clone`

Copies the recognizer into an independent value.

```foundation
fn Clone(self) Recognizer
```

###### `EngineName`

Names the configured engine, or the empty text when recognition is off.

```foundation
fn EngineName(self) String
```

###### `InstallHint`

What to tell people when no engine is installed.

```foundation
fn InstallHint(self) String
```

###### `InstalledLanguages`

The languages the engine knows, asked once and then remembered.

```foundation
fn InstalledLanguages(&self) List
```

###### `RecognizeFile`

Recognizes the text of an image file.

```foundation
fn RecognizeFile(&self, path String) Result<RecognizedText, RecognitionError>
```

###### `RecognizeFileAsync`

/ Recognizes the text of an image file on a worker thread, at idle priority for work nobody waits for, and hands the result to the UI loop. Returns false when no worker could start.

```foundation
fn RecognizeFileAsync(self, path String, background bool, $done fn(Result<RecognizedText, RecognitionError>) void) bool
```

###### `RecognizeTexture`

Recognizes the text of a texture.

```foundation
fn RecognizeTexture(&self, texture Texture) Result<RecognizedText, RecognitionError>
```

###### `RecognizeTextureAsync`

Recognizes the text of a texture on a worker thread and hands the
result to the UI loop. Returns false when no worker could start.

```foundation
fn RecognizeTextureAsync(self, texture Texture, $done fn(Result<RecognizedText, RecognitionError>) void) bool
```

###### `SetChosenLanguages`

Stores the chosen languages in the desktop settings.

```foundation
fn SetChosenLanguages(self, languages List) void
```

###### `WatchLanguages`

Calls a handler whenever the chosen languages change.

```foundation
fn WatchLanguages(self, $changed fn() void) u64
```

#### `SharedLiveText`

/ A live text session for several owners.

```foundation
struct SharedLiveText
```

Implements: `Handle<SharedLiveText>`.

##### Methods

###### `Active`

/ Tells whether Live Text is on.

```foundation
fn Active(self) bool
```

###### `Bar`

/ Returns the bar to place under the image.

```foundation
fn Bar(self) Box
```

###### `Clone`

```foundation
fn Clone(self) SharedLiveText
```

###### `CopySelection`

/ Copies the selected words; returns whether there were any.

```foundation
fn CopySelection(self) bool
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other SharedLiveText) bool
```

###### `SetActive`

/ Turns Live Text on or off.

```foundation
fn SetActive(self, active bool) void
```

###### `SetPlace`

/ Asks a function where the image sits every time the view needs it.

```foundation
fn SetPlace(self, $find fn() Option<LivePlace>) void
```

###### `SetTexture`

/ Changes the image, or takes it away.

```foundation
fn SetTexture(self, texture Option<Texture>) void
```

###### `Shown`

/ Returns the view to lay over the image.

```foundation
fn Shown(self) CustomWidget
```

###### `Toggle`

/ Returns the button that turns Live Text on and off.

```foundation
fn Toggle(self) ToggleButton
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

#### `CopyAllLiveText`

Copies all the text a live text view shows.

```foundation
fn CopyAllLiveText(shown Widget) void
```

#### `CopyLiveSelection`

/ Copies the selected words of a live text view; returns whether there were any.

```foundation
fn CopyLiveSelection(shown Widget) bool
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

#### `DefaultRecognizer`

Makes a recognizer from the system and user configuration files.

```foundation
fn DefaultRecognizer() Recognizer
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

#### `LanguagesKey`

The desktop settings key that holds the chosen recognition languages.

```foundation
fn LanguagesKey() String
```

#### `LiveTextWords`

Returns how many words a live text view shows.

```foundation
fn LiveTextWords(shown Widget) i32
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

#### `NewLiveTextBar`

Makes the Live Text button and bar for a view.

```foundation
fn NewLiveTextBar(shown LiveTextView) LiveTextBar
```

#### `NewLiveTextSession`

Makes a session with no image.

```foundation
fn NewLiveTextSession() LiveTextSession
```

#### `NewLiveTextView`

Makes an empty live text view.

```foundation
fn NewLiveTextView() LiveTextView
```

#### `NewRecognizedText`

Returns empty recognized text.

```foundation
fn NewRecognizedText() RecognizedText
```

#### `NewRecognizer`

Makes a recognizer for a configuration, with the desktop settings when
their schema has the languages key.

```foundation
fn NewRecognizer($config Config) Recognizer
```

#### `NewRecognizerWithEngine`

Makes a recognizer that always uses one engine.

```foundation
fn NewRecognizerWithEngine($engine Option<Engine>) Recognizer
```

#### `NewSharedLiveText`

/ Makes a session with no image.

```foundation
fn NewSharedLiveText() SharedLiveText
```

#### `NewTesseractEngine`

Returns a Tesseract engine for program, a name or an absolute path,
with language data in dataDir or, when empty, Tesseract's own.

```foundation
fn NewTesseractEngine(program String, dataDir String) Engine
```

#### `NoSharedLiveText`

/ Returns a missing session.

```foundation
fn NoSharedLiveText() SharedLiveText
```

#### `RecognizedTextFromTsv`

Reads the TSV output of Tesseract for an image scaled by scale,
skipping words below minConfidence.

```foundation
fn RecognizedTextFromTsv(tsv String, scale f64, minConfidence f64) RecognizedText
```

#### `SearchLiveText`

Highlights the words matching a query in the text a live text view
shows, selects the first match and returns how many matched.

```foundation
fn SearchLiveText(shown Widget, query String) i32
```

#### `SetLivePlace`

/ Asks the app where the image sits every time the view needs it.

```foundation
fn SetLivePlace(shown Widget, $find fn() Option<LivePlace>) void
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
