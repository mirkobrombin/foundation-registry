# Foundation API Reference

## Package `sit.atspi`

### Types

#### `Accessible`

An accessible node in the desktop tree.

```foundation
struct Accessible
```

##### Methods

###### `Activate`

Invokes the default action if the node supports one.

```foundation
fn Activate(self) bool
```

###### `Child`

Returns a child if it still exists.

```foundation
fn Child(self, index i32) Option<Accessible>
```

###### `Count`

Returns the number of children advertised by this node.

```foundation
fn Count(self) i32
```

###### `Name`

Returns the node name.

```foundation
fn Name(self) String
```

###### `Retain`

Retains the node for another traversal.

```foundation
fn Retain(self) Accessible
```

###### `Role`

Returns the role supplied by the accessibility provider.

```foundation
fn Role(self) String
```

### Functions

#### `Desktop`

Initializes the accessibility client with bounded request times.

```foundation
fn Desktop(call i32, startup i32) Option<Accessible>
```
