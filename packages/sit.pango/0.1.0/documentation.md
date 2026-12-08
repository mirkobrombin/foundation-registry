# Foundation API Reference

## Package `sit.pango`

### Enums

#### `EllipsizeMode`

`PangoEllipsizeMode` describes what sort of ellipsization should be applied
to text.

```foundation
enum EllipsizeMode
```

Variants:

- `None`

  The None value.
- `Start`

  The Start value.
- `Middle`

  The Middle value.
- `End`

  The End value.

#### `WrapMode`

`PangoWrapMode` describes how to wrap the lines of a `PangoLayout` to the
desired width.

```foundation
enum WrapMode
```

Variants:

- `Word`

  The Word value.
- `Char`

  The Char value.
- `WordChar`

  The WordChar value.
- `None`

  The None value.

### Functions

#### `EllipsizeModeFrom`

Returns the EllipsizeMode for a native value.

```foundation
fn EllipsizeModeFrom(value i32) EllipsizeMode
```

#### `EllipsizeModeValue`

Returns the native value of a EllipsizeMode.

```foundation
fn EllipsizeModeValue(value EllipsizeMode) i32
```

#### `WrapModeFrom`

Returns the WrapMode for a native value.

```foundation
fn WrapModeFrom(value i32) WrapMode
```

#### `WrapModeValue`

Returns the native value of a WrapMode.

```foundation
fn WrapModeValue(value WrapMode) i32
```
