# Foundation API Reference

## Package `netkind`

### Enums

#### `Kind`

The kind of network the device is on.

```foundation
enum Kind
```

Variants:

- `None`

  No network.
- `Public`

  A network of strangers, as a café's.
- `Home`

  The network at home.
- `Work`

  The network at work.

### Functions

#### `AdmitLocal`

Decides on a connection by the local address it reached, with or
without a port: refused when it came through a public network, unless
over a cable.

```foundation
fn AdmitLocal(dir String, local String) bool
```

#### `AdmitPeer`

Decides on a datagram by its sender, with or without a port: the link
is the one whose network holds the sender.

```foundation
fn AdmitPeer(dir String, remote String) bool
```

#### `Admitted`

Decides on a peer reached over an interface: every peer is let in
until the manager has said anything, on a network that is not public,
and over a cable.

```foundation
fn Admitted(dir String, link String) bool
```

#### `Cable`

Tells whether an interface is a cable to another device: USB
networking in any of its forms.

```foundation
fn Cable(link String) bool
```

#### `Dir`

Holds the directory the network manager writes the kind of network
into.

```foundation
fn Dir() String
```

#### `Metered`

Tells whether the manager marked the network as metered.

```foundation
fn Metered(dir String) bool
```

#### `Name`

Writes a kind the way the network manager stores it.

```foundation
fn Name(kind Kind) String
```

#### `Parse`

Reads a stored kind. Anything it does not know counts as public, the
careful choice.

```foundation
fn Parse(value String) Kind
```

#### `Private`

Tells whether the people on a network of this kind are trusted.

```foundation
fn Private(kind Kind) bool
```

#### `Read`

Reads the kind of network the manager wrote into a directory; nothing
when it has not written one.

```foundation
fn Read(dir String) Option<Kind>
```

#### `Write`

Stores the kind of network and whether it is metered, replacing the
kind at once so a reader never sees half of it.

```foundation
fn Write(dir String, kind Kind, metered bool) Result<void, Error>
```
