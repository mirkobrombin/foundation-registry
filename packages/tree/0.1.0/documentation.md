# Foundation API Reference

## Package `tree`

### Types

#### `Tree`

The links between the nodes of a tree. Each node is a number, from 1 on, and
0 means that there is none. What a node holds is kept elsewhere, by its
number. Nodes may also stand apart, with a tree of their own below them.

```foundation
struct Tree
```

##### Methods

###### `Add`

Makes a node that stands apart and returns its number.

```foundation
fn Add(&self) u64
```

###### `Append`

Puts a node after all others within a parent. It leaves the place where
it was. A node cannot go below itself: that panics.

```foundation
fn Append(&self, parent u64, node u64) void
```

###### `Depth`

Counts the nodes above one.

```foundation
fn Depth(self, node u64) usize
```

###### `Each`

Visits a node and all below it. Each is visited twice: with true before
the nodes within it and with false after them.

```foundation
fn Each(self, root u64, visit fn(u64, bool) void) void
```

###### `First`

Returns the first node within one, or 0.

```foundation
fn First(self, node u64) u64
```

###### `Follow`

Returns the node that follows one in the order of a text: the first
within it, or else the next one after it or after those that it is in.
It stays below `root` and returns 0 at the end.

```foundation
fn Follow(self, node u64, root u64) u64
```

###### `Holds`

Tells whether a node is another one or below it.

```foundation
fn Holds(self, node u64, inner u64) bool
```

###### `InsertAfter`

Puts a node right after another one, which has to be within a parent.

```foundation
fn InsertAfter(&self, node u64, previous u64) void
```

###### `InsertBefore`

Puts a node right before another one, which has to be within a parent.

```foundation
fn InsertBefore(&self, node u64, next u64) void
```

###### `Last`

Returns the last node within one, or 0.

```foundation
fn Last(self, node u64) u64
```

###### `Leap`

Does the same, but without the nodes below this one.

```foundation
fn Leap(self, node u64, root u64) u64
```

###### `Len`

Counts the nodes ever made.

```foundation
fn Len(self) usize
```

###### `MoveAll`

Moves all nodes within one to the end of another one.

```foundation
fn MoveAll(&self, from u64, into u64) void
```

###### `Next`

Returns the node after one within the same parent, or 0.

```foundation
fn Next(self, node u64) u64
```

###### `Parent`

Returns the node that one is within, or 0.

```foundation
fn Parent(self, node u64) u64
```

###### `Prepend`

Puts a node before all others within a parent.

```foundation
fn Prepend(&self, parent u64, node u64) void
```

###### `Previous`

Returns the node before one within the same parent, or 0.

```foundation
fn Previous(self, node u64) u64
```

###### `Unlink`

Takes a node out of its parent, with all below it.

```foundation
fn Unlink(&self, node u64) void
```

### Functions

#### `New`

Makes a tree without nodes.

```foundation
fn New() Tree
```
