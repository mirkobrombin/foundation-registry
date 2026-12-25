# Foundation API Reference

## Package `regex`

### Types

#### `Match`

A match, with what each group of the expression took. Group 0 is the
whole.

```foundation
struct Match
```

Fields:

- `Start u64`

  Holds the byte the match starts at.
- `End u64`

  Holds the byte after its last one.

##### Methods

###### `Group`

Returns what a group took, or nothing when it took no part.

```foundation
fn Group(self, index usize) Option<String>
```

###### `Span`

Returns where a group starts and ends. Both are zero when it took no
part.

```foundation
fn Span(self, index usize) Span
```

###### `Text`

Returns what the whole expression matched.

```foundation
fn Text(self) String
```

#### `Regex`

An expression ready to be matched. The time a search takes grows with the
length of the text and of the expression, never faster, so expressions and
texts of strangers are safe.

```foundation
struct Regex
```

##### Methods

###### `Each`

Visits the matches one after the other, none inside another. An empty
match right after another one does not count.

```foundation
fn Each(self, value String, visit fn(Match) void) void
```

###### `Find`

Finds the first match in a text.

```foundation
fn Find(self, value String) Option<Match>
```

###### `FindAll`

Lists the matches that `Each` visits.

```foundation
fn FindAll(self, value String) Vec<Match>
```

###### `FindFrom`

Finds the first match that starts at a byte or after it. The text
before still counts for `^` and `\b`.

```foundation
fn FindFrom(self, value String, from u64) Option<Match>
```

###### `GroupNamed`

Returns the number of a named group.

```foundation
fn GroupNamed(self, name String) Option<usize>
```

###### `Groups`

Counts the groups, without the whole match.

```foundation
fn Groups(self) usize
```

###### `IsMatch`

Reports whether the expression matches anywhere in a text.

```foundation
fn IsMatch(self, value String) bool
```

###### `Named`

Returns what a named group took in a match, or nothing when it took no
part.

```foundation
fn Named(self, found Match, name String) Option<String>
```

###### `Replace`

Puts another text in place of every match. In it `$1` or `${1}` stands
for what a group took, `$name` or `${name}` for a named one and `$$`
for a dollar sign. A name goes on as long as letters, digits and
underscores do.

```foundation
fn Replace(self, value String, by String) String
```

###### `ReplaceWith`

Puts what a function returns in place of every match.

```foundation
fn ReplaceWith(self, value String, make fn(Match) String) String
```

###### `Source`

Returns the expression as it was written.

```foundation
fn Source(self) String
```

###### `Split`

Cuts a text at every match, and leaves the matches out.

```foundation
fn Split(self, value String) Vec<String>
```

#### `Span`

The bytes from a start up to an end.

```foundation
struct Span
```

Fields:

- `Start u64`

  Holds the first byte.
- `End u64`

  Holds the byte after the last one.

### Functions

#### `Compile`

Reads an expression in the syntax of RE2, which Go and many others share.
The error tells the byte at which it goes wrong.

```foundation
fn Compile(expression String) Result<Regex, String>
```

#### `Escape`

Returns an expression that matches a text as it is written.

```foundation
fn Escape(value String) String
```
