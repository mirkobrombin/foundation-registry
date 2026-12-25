# Foundation API Reference

## Package `jsonschema`

### Types

#### `Problem`

What is wrong with a value.

```foundation
struct Problem
```

Fields:

- `Place String`

  Holds the place of the value as a JSON pointer, such as `/users/0/age`.
  The whole document is the empty text.
- `Rule String`

  Holds the keyword of the schema that the value breaks.
- `Reason String`

  Tells what is wrong, for people.

#### `Schema`

A schema that was read once and can check many documents.

```foundation
struct Schema
```

##### Methods

###### `Check`

Lists what is wrong with a document. The list is empty for one that is
right.

```foundation
fn Check(self, document Document) Vec<Problem>
```

###### `IsValid`

Tells whether a document is as the schema wants it. This is faster than
to list what is wrong.

```foundation
fn IsValid(self, document Document) bool
```

#### `Set`

Schemas that refer to each other by their addresses.

```foundation
struct Set
```

##### Methods

###### `Add`

Adds a schema under the address that others know it by. The error tells
the line and the column when it is not JSON.

```foundation
fn Add(&self, address String, schema String) Result<void, String>
```

###### `CheckFormats`

Makes `format` count, which only describes values otherwise. The formats
are `date-time`, `date`, `time`, `duration`, `email`, `hostname`, `ipv4`,
`ipv6`, `uri`, `uri-reference`, `iri`, `iri-reference`, `uuid`,
`json-pointer`, `relative-json-pointer` and `regex`. Others are ignored.

```foundation
fn CheckFormats(&self) void
```

###### `Compile`

Reads the schema that documents are checked with. It must be right
itself, and everything that it refers to must be in the set.

```foundation
fn Compile(self, schema String) Result<Schema, String>
```

### Functions

#### `Compile`

Reads a schema that refers to no others.

```foundation
fn Compile(schema String) Result<Schema, String>
```

#### `NewSet`

Makes a set without schemas.

```foundation
fn NewSet() Set
```
