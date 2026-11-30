# Foundation API Reference

## Package `flags`

### Types

#### `Outcome`

What parsing the arguments of a program came to.

```foundation
struct Outcome
```

Fields:

- `Help bool`

  Tells that `-h` or `-help` asked for the usage and no flag of that
  name was defined: the program prints `Usage` and ends with 0.
- `Failure String`

  Holds why the arguments were refused, in the words of Go's flag
  package, or nothing. The program prints it, then `Usage`, and
  ends with 2.

#### `Set`

The flags a program takes, read the way Go's flag package reads them:
`-name value`, `-name=value` and `--name`, a flag of kind bool taking a
value only after `=`, stopping at the first argument that is not a
flag and after `--`.

```foundation
struct Set
```

##### Methods

###### `Args`

Returns the arguments left after the flags.

```foundation
fn Args(self) List
```

###### `Bool`

Defines a flag that is on or off; `-name` alone turns it on.

```foundation
fn Bool(&self, name String, value bool, usage String) void
```

###### `Defaults`

Writes each flag, its kind, what it is for and its default, in the
order of their names, as Go's `PrintDefaults` does.

```foundation
fn Defaults(self) String
```

###### `Int`

Defines a flag that holds a whole number of 64 bits, written in
decimal or with a `0x`, `0o`, `0b` or `0` prefix.

```foundation
fn Int(&self, name String, value i64, usage String) void
```

###### `Number`

Returns the number a flag of kind int holds.

```foundation
fn Number(self, name String) i64
```

###### `On`

Returns whether a flag of kind bool is on.

```foundation
fn On(self, name String) bool
```

###### `Parse`

Reads the arguments of a program, not counting its own name.

```foundation
fn Parse(&self, arguments List) Outcome
```

###### `String`

Defines a flag that holds a text.

```foundation
fn String(&self, name String, value String, usage String) void
```

###### `Text`

Returns the text a flag holds.

```foundation
fn Text(self, name String) String
```

###### `Usage`

Writes the usage the way Go's flag package prints it: a first line
naming the program, then each flag in the order of its name.

```foundation
fn Usage(self) String
```

### Functions

#### `NewSet`

Starts the flags of a program; its name begins the usage.

```foundation
fn NewSet(program String) Set
```
