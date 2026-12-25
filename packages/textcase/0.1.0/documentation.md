# Foundation API Reference

## Package `textcase`

### Functions

#### `Camel`

Writes a name as `myLongName`.

```foundation
fn Camel(value String) String
```

#### `Kebab`

Writes a name as `my-long-name`.

```foundation
fn Kebab(value String) String
```

#### `Pascal`

Writes a name as `MyLongName`.

```foundation
fn Pascal(value String) String
```

#### `Sentence`

Writes a name as `My long name`.

```foundation
fn Sentence(value String) String
```

#### `Shout`

Writes a name as `MY_LONG_NAME`.

```foundation
fn Shout(value String) String
```

#### `Snake`

Writes a name as `my_long_name`.

```foundation
fn Snake(value String) String
```

#### `Title`

Writes a name as `My Long Name`.

```foundation
fn Title(value String) String
```

#### `Train`

Writes a name as `My-Long-Name`, as heads of HTTP are.

```foundation
fn Train(value String) String
```

#### `Words`

Cuts a name into its words: at everything that is no letter and no digit, at
a capital after a small letter, and before the last capital of a row that a
small letter follows, so that `HTTPServer` is `HTTP` and `Server`. Digits
stay with the word before them.

```foundation
fn Words(value String) Vec<String>
```
