# Foundation API Reference

## Package `sealedlog`

### Types

#### `Component`

A component of the system, as the dictionary knows it.

```foundation
struct Component
```

Fields:

- `Number u64`

  Holds the number records carry for the component; 0 when the
  dictionary does not know it.
- `Family String`

  Names the family its own events come from.

#### `Writer`

Writes the events of one component into the sealed log of the
machine. A machine without a sealed log takes them and drops them.

```foundation
struct Writer
```

##### Methods

###### `Known`

Reports whether the dictionary knows the component.

```foundation
fn Known(self) bool
```

###### `Log`

Logs an event, such as `start` or `ready`. It reports whether the
record left; nothing else can be done when it did not.

```foundation
fn Log(self, event String) bool
```

###### `LogValue`

Logs an event with one number that tells more about it.

```foundation
fn LogValue(self, event String, value u64) bool
```

###### `LogValues`

Logs an event with up to three numbers, written in decimal; any
after the third are dropped.

```foundation
fn LogValues(self, event String, values List) bool
```

### Functions

#### `CodeOf`

Returns the code of an event of a component, or 0 when it has no
such event.

```foundation
fn CodeOf(component Component, event String) u64
```

#### `DefaultDictionary`

Returns where the dictionary of components is installed.

```foundation
fn DefaultDictionary() String
```

#### `DefaultSocket`

Returns the socket the collector of the sealed log listens on.

```foundation
fn DefaultSocket() String
```

#### `Encode`

Writes one record: the component, the code, how many values follow,
the time since the record before (always 0 from a writer), and the
values.

```foundation
fn Encode(component u64, code u64, values List) Option<own Bytes>
```

#### `Find`

Finds a component by name in the text of a dictionary, whose lines
read `NUMBER NAME FAMILY [user]`. The components every system has are
known without one. A dictionary is read up to its first line that is
not well formed.

```foundation
fn Find(dictionary String, name String) Component
```

#### `Open`

Opens the writer of a component with the dictionary and the socket of
the system.

```foundation
fn Open(component String) Writer
```

#### `OpenAt`

Opens the writer of a component with a dictionary file and a socket.

```foundation
fn OpenAt(component String, dictionary String, socket String) Writer
```
