# Foundation API Reference

## Package `sinty.scan`

### Types

#### `Text`

/ A text that parsers read by position. Clones reach the same text, and reading it never copies the whole.

```foundation
struct Text
```

Implements: `Handle<Text>`.

##### Methods

###### `ByteAt`

/ Returns the byte at a position, or 0 past the end.

```foundation
fn ByteAt(self, at i32) u8
```

###### `CharAt`

/ Returns the character that starts at a byte, or 0 past the end.

```foundation
fn CharAt(self, at i32) u32
```

###### `Clone`

/ Returns another owner of the same text.

```foundation
fn Clone(self) Text
```

###### `Id`

/ Returns a number no other text has, or 0 for no text.

```foundation
fn Id(self) u64
```

###### `IndexOfChar`

/ Returns where a character comes next, or -1.

```foundation
fn IndexOfChar(self, wanted u32, from i32) i32
```

###### `IsNull`

/ Tells whether this reaches no text.

```foundation
fn IsNull(self) bool
```

###### `Len`

/ Returns the length in bytes.

```foundation
fn Len(self) i32
```

###### `NextChar`

/ Reads the character at a byte and moves past it. Returns false at the end.

```foundation
fn NextChar(self, &at i32, &found u32) bool
```

###### `Same`

/ Tells whether both reach the same text.

```foundation
fn Same(self, other Text) bool
```

###### `Substring`

/ Returns a part, with the offset and the length of `cells.Substring`.

```foundation
fn Substring(self, offset i32, length i32) String
```

### Functions

#### `NewText`

/ Takes a text to read by position.

```foundation
fn NewText($value String) Text
```

#### `NoText`

/ Returns the handle that reaches no text.

```foundation
fn NoText() Text
```
