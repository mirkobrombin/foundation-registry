# Foundation API Reference

## Package `publicsuffix`

### Types

#### `List`

The rules by which names end. It takes a moment to make one: keep it.

```foundation
struct List
```

##### Methods

###### `Copy`

Returns the same rules again.

```foundation
fn Copy(self) List
```

###### `IsSameSite`

Tells whether two names belong to the same site.

```foundation
fn IsSameSite(self, left String, right String) bool
```

###### `IsSuffix`

Tells whether a name is only an end, for which no cookie may be set.

```foundation
fn IsSuffix(self, name String) bool
```

###### `Site`

Returns the part of a name that somebody has registered, such as
`example.co.uk` for `www.example.co.uk`. It gives nothing when there is
only an end. Cookies may be set for it and for what is below.

```foundation
fn Site(self, name String) Option<String>
```

###### `Suffix`

Returns the end of a name. It gives nothing for addresses of numbers and
for what is no name.

```foundation
fn Suffix(self, name String) Option<Suffix>
```

#### `Suffix`

The end of a name under which others register theirs.

```foundation
struct Suffix
```

Fields:

- `Name String`

  Holds the end itself, such as `co.uk`.
- `IsListed bool`

  Tells whether a rule names it. Without one the last part of a name
  counts as its end.
- `IsPrivate bool`

  Tells whether it belongs to a company that gives names below its own,
  such as `github.io`, and not to a registry.

### Functions

#### `Known`

Returns the list of the package with all its rules.

```foundation
fn Known() List
```

#### `Official`

Returns only the rules of registries. With them `me.github.io` belongs to
the site `github.io`.

```foundation
fn Official() List
```

#### `Parse`

Reads a newer list, as https://publicsuffix.org serves it.

```foundation
fn Parse(source String) List
```

#### `Version`

Returns the day of the list that the package holds.

```foundation
fn Version() String
```
