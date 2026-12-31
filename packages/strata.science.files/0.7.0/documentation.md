# Foundation API Reference

## Package `strata.science.files`

### Functions

#### `Load`

Reads all bytes of a file. It is empty when the file is missing or has more bytes than `most`.

```foundation
fn Load(path String, most u64) Option<Bytes>
```

#### `LoadText`

Reads a UTF-8 file. It is empty when the file is missing or has more bytes than `most`.

```foundation
fn LoadText(path String, most u64) Option<String>
```

#### `Save`

Writes bytes to a file and replaces what was there. Returns false when it cannot.

```foundation
fn Save(path String, values Bytes) bool
```

#### `SaveText`

Writes a text to a file: the whole text, or nothing when it returns false.

```foundation
fn SaveText(path String, words String) bool
```
