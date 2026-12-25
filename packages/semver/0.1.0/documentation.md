# Foundation API Reference

## Package `semver`

### Types

#### `Range`

The versions a requirement accepts, written as npm writes ranges:
`^1.2.3`, `~1.2`, `>=1.2.0 <2.0.0`, `1.x`, `1.2 - 1.4` and
`^1.0.0 || ^2.0.0`.

```foundation
struct Range
```

##### Methods

###### `Accepts`

Reports whether the range accepts a version. A pre-release is accepted
only where a bound names a pre-release of the same three numbers.

```foundation
fn Accepts(&self, version Version) bool
```

###### `Text`

Returns the range as it was given.

```foundation
fn Text(self) String
```

#### `Version`

A version as Semantic Versioning 2.0.0 defines it.

```foundation
struct Version
```

Fields:

- `Major u64`

  Holds the number that grows with incompatible changes.
- `Minor u64`

  Holds the number that grows with compatible additions.
- `Patch u64`

  Holds the number that grows with compatible fixes.
- `Pre String`

  Holds the identifiers after the hyphen, empty for a release.
- `Build String`

  Holds the identifiers after the plus sign.

##### Methods

###### `Compare`

Orders two versions by precedence: -1, 0 or 1. Build metadata does
not count.

```foundation
fn Compare(self, other Version) i32
```

###### `Copy`

Returns a copy of the version.

```foundation
fn Copy(self) Version
```

###### `IsPre`

Reports whether the version is a pre-release.

```foundation
fn IsPre(self) bool
```

###### `NextMajor`

Returns the next release with incompatible changes. The release after
a pre-release of a major version is that major version.

```foundation
fn NextMajor(self) Version
```

###### `NextMinor`

Returns the next release with compatible additions.

```foundation
fn NextMinor(self) Version
```

###### `NextPatch`

Returns the next release with compatible fixes.

```foundation
fn NextPatch(self) Version
```

###### `Text`

Returns the version as it is written.

```foundation
fn Text(self) String
```

### Functions

#### `New`

Makes the version of a release.

```foundation
fn New(major u64, minor u64, patch u64) Version
```

#### `Parse`

Reads a version. The error says which part is wrong.

```foundation
fn Parse(value String) Result<Version, String>
```

#### `ParseRange`

Reads a range. An empty one accepts every release.

```foundation
fn ParseRange(value String) Result<own Range, String>
```
