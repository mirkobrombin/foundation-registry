# Foundation API Reference

## Package `heap`

### Types

#### `Heap`

Values that leave in the order of their priority, the lowest first. Values
of the same priority leave in the order they came.

```foundation
struct Heap<T>
```

##### Methods

###### `Change`

Gives the value of a ticket another priority, and tells whether it is
still here.

```foundation
fn Change<T>(&self, ticket Ticket, priority i64) bool
```

###### `Clear`

Drops every value.

```foundation
fn Clear<T>(&self) void
```

###### `Has`

Reports whether the value of a ticket is still here.

```foundation
fn Has<T>(self, ticket Ticket) bool
```

###### `IsEmpty`

Reports whether there are no values.

```foundation
fn IsEmpty<T>(self) bool
```

###### `Len`

Counts the values.

```foundation
fn Len<T>(self) usize
```

###### `Peek`

Shows the first value with its priority, and tells whether there is
one.

```foundation
fn Peek<T>(self, visit fn(T, i64) void) bool
```

###### `Pop`

Takes the first value out.

```foundation
fn Pop<T>(&self) Option<T>
```

###### `Push`

Adds a value and returns the ticket that finds it again.

```foundation
fn Push<T>(&self, $value T, priority i64) Ticket
```

###### `Remove`

Takes the value of a ticket out, wherever it is.

```foundation
fn Remove<T>(&self, ticket Ticket) Option<T>
```

#### `Ticket`

Names a value that was pushed, so that it can be found again.

```foundation
struct Ticket
```

### Functions

#### `New`

Makes an empty heap.

```foundation
fn New<T>() Heap<T>
```
