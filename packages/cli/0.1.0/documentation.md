# Foundation API Reference

## Package `cli`

### Types

#### `Argument`

A value of a command that has no name before it, such as a file.

```foundation
struct Argument
```

Fields:

- `Name String`

  Holds the name of the value, which the help shows.
- `Help String = ""`

  Tells what the value means, for the help.
- `Kind Kind = .Text`

  Tells what the argument takes.
- `Default String = ""`

  Holds the value of an argument that is not given.
- `Choices String = ""`

  Holds the values that are allowed, with commas between them.
- `Optional bool = false`

  Tells that the command can run without the argument.
- `Repeated bool = false`

  Tells that the argument takes all values that are left.

#### `Command`

A program or one of its commands.

```foundation
struct Command
```

##### Methods

###### `Argument`

Adds an argument. Arguments are filled in the order they are added.

```foundation
fn Argument(&self, $argument Argument) void
```

###### `Command`

Adds a command inside this one.

```foundation
fn Command(&self, $command Command) void
```

###### `Completion`

Writes the script that completes the words of this program in a shell:
commands, options, allowed values and files. Programs print it from a
command of their own, such as `tool completion bash`.

```foundation
fn Completion(self, shell Shell) String
```

###### `Flag`

Adds an option. The commands inside this one take it too.

```foundation
fn Flag(&self, $flag Flag) void
```

###### `Parse`

Reads the arguments of the program, and the environment where an option
names a variable.

```foundation
fn Parse(self, words [String]) Outcome
```

###### `ParseWith`

Reads the arguments, and asks a function for the variables of the
environment.

```foundation
fn ParseWith(self, words [String], look fn(String) Option<String>) Outcome
```

###### `Version`

Sets the version, which `--version` shows.

```foundation
fn Version(&self, version String) void
```

#### `Flag`

An option of a command, such as `-o FILE` or `--verbose`. Only its name is
needed.

```foundation
struct Flag
```

Fields:

- `Name String`

  Holds the long name, without its dashes.
- `Short String = ""`

  Holds the letter of the short name, if it has one.
- `Help String = ""`

  Tells what the option means, for the help.
- `Kind Kind = .Text`

  Tells what the option takes.
- `Value String = ""`

  Names the value in the help, `VALUE` when it is empty.
- `Default String = ""`

  Holds the value of an option that is not given.
- `Env String = ""`

  Names the variable of the environment that counts when the option is
  not given.
- `Choices String = ""`

  Holds the values that are allowed, with commas between them.
- `Required bool = false`

  Tells that the command cannot run without the option.
- `Repeated bool = false`

  Tells that the option may come more than once.

#### `Given`

The values that a program was given.

```foundation
struct Given
```

##### Methods

###### `All`

Returns all values of an option or argument, in order.

```foundation
fn All(self, name String) Vec<String>
```

###### `Command`

Returns the names of the commands that were given, with spaces between
them, such as `remote add`. It is empty when there was none.

```foundation
fn Command(self) String
```

###### `Count`

Counts how often an option was given, for switches such as `-vv`.

```foundation
fn Count(self, name String) i32
```

###### `Has`

Tells whether an option or argument was given, and not filled from the
environment or a default.

```foundation
fn Has(self, name String) bool
```

###### `Integer`

Returns the value of an integer, or nothing when there is none.

```foundation
fn Integer(self, name String) Option<i64>
```

###### `Number`

Returns the value of a number, or nothing when there is none.

```foundation
fn Number(self, name String) Option<f64>
```

###### `On`

Tells whether a switch is on.

```foundation
fn On(self, name String) bool
```

###### `Text`

Returns the value of an option or argument, the last one when there are
several. It is empty when there is none.

```foundation
fn Text(self, name String) String
```

### Enums

#### `Kind`

Tells what an option or argument takes.

```foundation
enum Kind
```

Variants:

- `Text`

  Any text.
- `Integer`

  A whole number.
- `Number`

  A number, with or without a fraction.
- `Switch`

  Nothing: the option is there or not. An argument cannot be a switch.

#### `Outcome`

What the arguments of a program ask for.

```foundation
enum Outcome
```

Variants:

- `Run(Given)`

  A command is to run, with these values.
- `Show(String)`

  The help or the version is to be shown.
- `Wrong(String)`

  The arguments are wrong. The text tells why, for the standard error.

#### `Shell`

Names a shell.

```foundation
enum Shell
```

Variants:

- `Bash`

  The Bourne-again shell.
- `Zsh`

  The Z shell.
- `Fish`

  The friendly interactive shell.

### Functions

#### `New`

Makes a program or a command, with one line on what it does.

```foundation
fn New(name String, about String) Command
```
