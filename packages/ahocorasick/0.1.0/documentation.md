# Foundation API Reference

## Package `ahocorasick`

### Types

#### `Finder`

Finds many words in one pass. The time does not depend on how many words
there are. Give each task a copy of it.

```foundation
struct Finder
```

##### Methods

###### `Copy`

Returns the same words again.

```foundation
fn Copy(self) Finder
```

###### `Each`

Gives what is found one by one, until the visitor returns false.

```foundation
fn Each(self, data Octets, visit fn(Match) bool) void
```

###### `Find`

Returns all that is found in some bytes.

```foundation
fn Find(self, data Octets) Vec<Match>
```

###### `FindText`

Returns all that is found in a text.

```foundation
fn FindText(self, value String) Vec<Match>
```

###### `IsIn`

Tells whether some word is there. It stops at the first one.

```foundation
fn IsIn(self, value String) bool
```

###### `Replace`

Puts other texts in place of the words found, the one at the same place
of their list. A finder in the mode `All` changes nothing.

```foundation
fn Replace(self, value String, others Vec<String>) String
```

#### `Match`

A word that was found.

```foundation
struct Match
```

Fields:

- `Word usize`

  Holds the place of the word in the list.
- `Start usize`

  Holds the byte where it starts.
- `End usize`

  Holds the byte after its end.

##### Methods

###### `Copy`

Returns another one with the same contents.

```foundation
fn Copy(self) Match
```

### Enums

#### `Mode`

Tells which words count when several overlap.

```foundation
enum Mode
```

Variants:

- `First`

  Takes the word that starts first, and of those that start together the
  one that comes first in the list, as in a regular expression with bars
  between the words.
- `Longest`

  Takes the word that starts first, and of those that start together the
  longest one.
- `All`

  Takes all words, also those that overlap. They come in the order of
  their ends, and of those that end together the longest comes first.

### Functions

#### `New`

Prepares to find words. An empty one is never found. Letters from A to Z
are the same as small ones when capitals do not count.

```foundation
fn New(words Vec<String>, mode Mode, isLoose bool) Finder
```

#### `NewBytes`

Prepares to find words that need not be text.

```foundation
fn NewBytes(words Vec<Octets>, mode Mode, isLoose bool) Finder
```
